#!/bin/bash
source "$(dirname "$0")/common.sh"
if [ "$#" -ne 1 ] || [ "${1:-}" = --help ]; then echo 'Usage: disassemble.sh BINARY (stdout: disassembly; stderr: tool/version)'; exit 0; fi
need file
binary=$1; format=$(file -b "$binary")
case "$format" in
 *WebAssembly*) tool=$(find_tool "${WASM_OBJDUMP:-wasm-objdump}"); args=(-d);;
 *ELF*Xtensa*|*ELF*'Tensilica'*)
    if [ -n "${OBJDUMP:-}" ]; then tool=$(find_tool "$OBJDUMP");
    elif tool=$(find_tool xtensa-esp32s3-elf-objdump 2>/dev/null); then :;
    else tool=$(find_tool xtensa-esp-elf-objdump); fi
    args=(-d -S -l);;
 *ELF*|*Mach-O*) tool=$(find_tool "${OBJDUMP:-llvm-objdump}"); args=(-d -S -l);;
 *) echo "Unsupported input format: $format. Use ELF/Mach-O/WASM, not UF2/BIN/HEX." >&2; exit 2;;
esac
printf 'format: %s\ntool: %s\n' "$format" "$tool" >&2
"$tool" --version >&2
"$tool" "${args[@]}" "$binary"
