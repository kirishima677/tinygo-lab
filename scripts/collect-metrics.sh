#!/bin/bash
source "$(dirname "$0")/common.sh"
if [ "$#" -ne 1 ] || [ "${1:-}" = --help ]; then echo 'Usage: collect-metrics.sh BINARY'; exit 0; fi
binary=$1
[ -f "$binary" ] || { echo "Missing binary: $binary" >&2; exit 1; }
date '+%Y-%m-%dT%H:%M:%S%z'; uname -a
"${TINYGO:-tinygo}" version; "${GO:-go}" version
file "$binary"
printf 'file_bytes='; wc -c < "$binary"
echo 'File bytes are NOT Flash or RAM usage.'
cat "$binary.metadata.txt"
case "$(file -b "$binary")" in
 *WebAssembly*) tool=$(find_tool "${WASM_OBJDUMP:-wasm-objdump}"); "$tool" --version; "$tool" -x "$binary";;
 *) tool=$(find_tool "${SIZE:-llvm-size}"); "$tool" --version; "$tool" -A "$binary"
    tool=$(find_tool "${NM:-llvm-nm}"); "$tool" --version; "$tool" --print-size --size-sort "$binary";;
esac
echo 'exit=0'
