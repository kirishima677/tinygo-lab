#!/bin/bash
source "$(dirname "$0")/common.sh"
if [ "${1:-}" = --help ]; then echo 'Usage: compare-opt.sh [make VARIABLE=value ...]'; exit; fi
mkdir -p build
report="build/compare-opt-$(date +%Y%m%d-%H%M%S)-$$.md"
printf '# Optimization comparison\n\nTiming includes build and analysis; not runtime speed.\n\n| OPT | Status | Elapsed seconds | File bytes | Log |\n|---|---|---|---|---|\n' > "$report"
failed=0
for level in 0 1 2 s z; do
    start=$(date +%s); log="${report%.md}-O$level.log"
    set +e
    make all "$@" "OPT=$level" > "$log" 2>&1
    status=$?
    set -e
    binary=$(make -s output-path "$@" "OPT=$level")
    bytes=NA
    if [ -f "$binary" ]; then bytes=$(wc -c < "$binary" | tr -d ' '); fi
    printf '| %s | %s | %s | %s | %s |\n' "$level" "$status" "$(( $(date +%s)-start ))" "$bytes" "$(basename "$log")" >> "$report"
    [ "$status" -eq 0 ] || failed=1
done
cat "$report"
exit "$failed"
