SHELL := /bin/bash
.DEFAULT_GOAL := help
TARGET ?=
OPT ?= 2
PKG ?= ./examples/02-arithmetic
GC ?=
SCHEDULER ?=
PANIC ?=
TINYGO ?= tinygo
GO ?= go
CLANG ?= clang
OBJDUMP ?= llvm-objdump
NM ?= llvm-nm
SIZE ?= llvm-size
READELF ?= llvm-readelf
LLC ?= llc
OPT_TOOL ?= opt
LLVM_DIS ?= llvm-dis
LLVM_AS ?= llvm-as
DWARFDUMP ?= llvm-dwarfdump
LLVM_BIN ?=
OUT ?= build/$(patsubst ./%,%,$(PKG))/$(if $(TARGET),$(TARGET),host)/O$(OPT)/gc-$(if $(GC),$(GC),default)_scheduler-$(if $(SCHEDULER),$(SCHEDULER),default)_panic-$(if $(PANIC),$(PANIC),default)
EXT := $(if $(filter wasm wasip1 wasip2 wasi wasm-unknown,$(TARGET)),wasm,$(if $(TARGET),elf,macho))
BIN = $(OUT)/main.$(EXT)
export TARGET OPT PKG GC SCHEDULER PANIC TINYGO GO CLANG OBJDUMP NM SIZE READELF LLC OPT_TOOL LLVM_DIS LLVM_AS DWARFDUMP LLVM_BIN
.PHONY: help doctor targets info build run test ir bitcode asm disasm symbols size sections headers allocs compare-opt metrics all flash monitor clean output-path roundtrip verify-debug FORCE
help:
	@echo 'make doctor targets info build run test ir bitcode asm disasm symbols size sections headers allocs compare-opt metrics roundtrip verify-debug all clean'
	@echo 'Variables: TARGET (empty=host), OPT=2, PKG=./examples/02-arithmetic, GC, SCHEDULER, PANIC, OUT and tool overrides'
	@echo 'flash requires CONFIRM_FLASH=yes; monitor requires TARGET. all never flashes.'
doctor:
	@./scripts/doctor.sh
targets:
	@"$(TINYGO)" targets
info:
	@"$(TINYGO)" info $(if $(TARGET),"$(TARGET)",)
build: $(BIN)
ir: $(OUT)/main.ll
bitcode: $(OUT)/main.bc
# Content-based invalidation includes all repository Go/C/assembly/header/module/script files,
# resolved target info, compiler version, and runtime settings. No writes if unchanged.
$(BIN) $(OUT)/main.ll $(OUT)/main.bc: FORCE
	@./scripts/cached-build.sh "$@"
asm: $(OUT)/main.s
$(OUT)/main.s: $(OUT)/main.ll
	@source scripts/common.sh; tool=$$(find_tool "$(LLC)"); "$$tool" -filetype=asm "$<" -o "$@.tmp" && mv "$@.tmp" "$@"
disasm: build
	@./scripts/disassemble.sh "$(BIN)" > "$(OUT)/main.disasm.tmp" 2> "$(OUT)/disassembler.txt" && mv "$(OUT)/main.disasm.tmp" "$(OUT)/main.disasm"
symbols: build
	@source scripts/common.sh; case "$$(file -b "$(BIN)")" in *WebAssembly*) echo 'WASM symbols: use sections target' >&2; exit 2;; esac; tool=$$(find_tool "$(NM)"); "$$tool" --print-size --size-sort "$(BIN)" > "$(OUT)/symbols.txt"
size: build
	@source scripts/common.sh; case "$$(file -b "$(BIN)")" in *WebAssembly*) wc -c < "$(BIN)" > "$(OUT)/size.txt";; *) tool=$$(find_tool "$(SIZE)"); "$$tool" -A "$(BIN)" > "$(OUT)/size.txt";; esac; cat "$(OUT)/size.txt"
sections: build
	@source scripts/common.sh; case "$$(file -b "$(BIN)")" in *WebAssembly*) tool=$$(find_tool wasm-objdump); "$$tool" -x "$(BIN)";; *) tool=$$(find_tool "$(OBJDUMP)"); "$$tool" -h "$(BIN)";; esac > "$(OUT)/sections.txt"
headers: build
	@source scripts/common.sh; case "$$(file -b "$(BIN)")" in *ELF*) tool=$$(find_tool "$(READELF)"); "$$tool" -h -l -r "$(BIN)";; *Mach-O*) tool=$$(find_tool "$(OBJDUMP)"); "$$tool" --macho --private-headers "$(BIN)";; *WebAssembly*) tool=$$(find_tool wasm-objdump); "$$tool" -h "$(BIN)";; *) exit 2;; esac > "$(OUT)/headers.txt"
allocs:
	@mkdir -p "$(OUT)"; ./scripts/build.sh "$(OUT)/allocations.$(EXT)" '-print-allocs=.' > "$(OUT)/allocations.log" 2>&1
metrics: build
	@./scripts/collect-metrics.sh "$(BIN)" > "$(OUT)/metrics.txt.tmp" && mv "$(OUT)/metrics.txt.tmp" "$(OUT)/metrics.txt"
all: build ir bitcode asm disasm size sections headers metrics
ifneq ($(filter wasm wasip1 wasip2 wasi wasm-unknown,$(TARGET)),)
else
all: symbols
endif
compare-opt:
	@./scripts/compare-opt.sh "TARGET=$(TARGET)" "PKG=$(PKG)" "GC=$(GC)" "SCHEDULER=$(SCHEDULER)" "PANIC=$(PANIC)"
run:
	@test -z "$(TARGET)" || { echo 'run is host-only; leave TARGET empty' >&2; exit 2; }
	@"$(TINYGO)" run "-opt=$(OPT)" $(if $(GC),-gc=$(GC),) $(if $(SCHEDULER),-scheduler=$(SCHEDULER),) $(if $(PANIC),-panic=$(PANIC),) "$(PKG)"
test:
	@"$(GO)" test ./examples/01-hello ./examples/02-arithmetic ./examples/03-bitwise ./examples/04-control-flow ./examples/05-arrays ./examples/06-structs ./examples/07-pointers ./examples/08-interfaces ./examples/09-generics ./examples/10-heap ./examples/11-goroutines ./experiments/... ./benchmarks/...
flash:
	@test "$(CONFIRM_FLASH)" = yes -a -n "$(TARGET)" || { echo 'Requires TARGET and CONFIRM_FLASH=yes; review device/pins first' >&2; exit 2; }
	@"$(TINYGO)" flash "-target=$(TARGET)" "-opt=$(OPT)" "$(PKG)"
monitor:
	@test -n "$(TARGET)" || { echo 'Requires TARGET' >&2; exit 2; }
	@"$(TINYGO)" monitor "-target=$(TARGET)"
clean:
	@rm -rf ./build
FORCE:

output-path:
	@printf '%s\n' "$(BIN)"

# Explicit diagnostics: failures remain failures and are not part of all.
roundtrip: bitcode
	@source scripts/common.sh; dis=$$(find_tool "$(LLVM_DIS)"); as=$$(find_tool "$(LLVM_AS)"); { echo "decoder: $$dis"; "$$dis" --version; echo "assembler: $$as"; "$$as" --version; } > "$(OUT)/roundtrip-tools.txt"; "$$dis" "$(OUT)/main.bc" -o "$(OUT)/roundtrip.ll.tmp" && mv "$(OUT)/roundtrip.ll.tmp" "$(OUT)/roundtrip.ll" && "$$as" "$(OUT)/roundtrip.ll" -o "$(OUT)/roundtrip.bc.tmp" && mv "$(OUT)/roundtrip.bc.tmp" "$(OUT)/roundtrip.bc"
verify-debug: build
	@source scripts/common.sh; tool=$$(find_tool "$(DWARFDUMP)"); { echo "tool: $$tool"; "$$tool" --version; } > "$(OUT)/dwarf-tools.txt"; "$$tool" --verify "$(BIN)" > "$(OUT)/dwarf-verify.log" 2>&1
