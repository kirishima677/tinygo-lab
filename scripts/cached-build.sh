#!/bin/bash
source "$(dirname "$0")/common.sh"
[ "$#" -eq 1 ] || { echo 'Usage: cached-build.sh OUTPUT'; exit 2; }
output=$1
mkdir -p "$(dirname "$output")"
signature="$output.signature"
tmp=$(mktemp "${TMPDIR:-/tmp}/tinygo-signature.XXXXXX")
trap 'rm -f "$tmp"' EXIT
{
    printf '%s\n' "${TINYGO:-tinygo}" "${PKG:-}" "${TARGET:-}" "${OPT:-}" "${GC:-}" "${SCHEDULER:-}" "${PANIC:-}"
    "${TINYGO:-tinygo}" version
    "${GO:-go}" version
    "${TINYGO:-tinygo}" info ${TARGET:+"$TARGET"}
    find examples experiments devices benchmarks scripts targets -type f \( -name '*.go' -o -name '*.c' -o -name '*.s' -o -name '*.h' -o -name '*.sh' -o -name '*.json' \) -exec shasum {} \;
    shasum go.mod Makefile
} > "$tmp"
if [ -f "$output" ] && [ -f "$signature" ] && cmp -s "$tmp" "$signature"; then exit 0; fi
./scripts/build.sh "$output"
mv "$tmp" "$signature"
