#!/bin/bash
source "$(dirname "$0")/common.sh"
if [ "${1:-}" = --help ] || [ "$#" -lt 1 ]; then
    echo 'Usage: build.sh OUTPUT [extra TinyGo flags...]; env: TINYGO PKG TARGET OPT GC SCHEDULER PANIC'; exit 0
fi
output=$1; shift
mkdir -p "$(dirname "$output")"
compiler=${TINYGO:-tinygo}; need "$compiler"
args=(build "-opt=${OPT:-2}" -o "$output")
[ -z "${TARGET:-}" ] || args+=("-target=$TARGET")
[ -z "${GC:-}" ] || args+=("-gc=$GC")
[ -z "${SCHEDULER:-}" ] || args+=("-scheduler=$SCHEDULER")
[ -z "${PANIC:-}" ] || args+=("-panic=$PANIC")
args+=("$@" "${PKG:-./examples/02-arithmetic}")
meta="$output.metadata.txt"
{
    date '+%Y-%m-%dT%H:%M:%S%z'; uname -a
    "$compiler" version; "${GO:-go}" version
    "$compiler" info ${TARGET:+"$TARGET"}
    printf 'TARGET=%s OPT=%s GC=%s SCHEDULER=%s PANIC=%s\n' "${TARGET:-host}" "${OPT:-2}" "${GC:-default}" "${SCHEDULER:-default}" "${PANIC:-default}"
    printf 'command: '; printf '%q ' "$compiler" "${args[@]}"; printf '\n'
} > "$meta"
start=$(date +%s)
# Compile to an adjacent temporary file with the original suffix, then publish atomically.
ext=${output##*.}; tmp="${output%.*}.tmp.$$.${ext}"
trap 'rm -f "$tmp"' EXIT
# -o is always the third argument; do not pattern-substitute user paths.
args[3]="$tmp"
set +e
"$compiler" "${args[@]}" > "$output.log" 2>&1
status=$?
set -e
cat "$output.log"
printf 'exit=%s\nelapsed_seconds=%s\n' "$status" "$(( $(date +%s)-start ))" >> "$meta"
[ "$status" -ne 0 ] || mv "$tmp" "$output"
exit "$status"
