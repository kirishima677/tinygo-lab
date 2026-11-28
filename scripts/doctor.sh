#!/bin/bash
source "$(dirname "$0")/common.sh"
case "${1:-}" in --help) echo 'Usage: scripts/doctor.sh'; exit;; '') ;; *) exit 2;; esac
printf '# Environment\n\n```text\n'
date '+%Y-%m-%dT%H:%M:%S%z'; uname -a
if command -v sw_vers >/dev/null; then sw_vers; fi
failed=0
for t in go tinygo; do
    if command -v "$t"; then "$t" version; else echo "REQUIRED missing: $t"; failed=1; fi
done
for t in clang llvm-objdump llvm-nm llvm-size llvm-readelf llc opt llvm-dis llvm-as llvm-dwarfdump wasm2wat wasm-objdump wasm-validate openocd gdb lldb xtensa-esp32s3-elf-objdump xtensa-esp-elf-objdump; do
    if p=$(find_tool "$t" 2>/dev/null); then
        echo "OPTIONAL $t: $p"
        "$p" --version || echo "Version query unsupported: $t"
    else echo "OPTIONAL missing: $t"; fi
done
if command -v tinygo >/dev/null; then tinygo env; tinygo targets; fi
printf '```\n'
exit "$failed"
