#!/bin/bash
# Bash 3.2 compatible helpers. Sourced by entry points.
set -euo pipefail
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$ROOT"
find_tool() {
    local name="$1" prefix
    if command -v "$name" >/dev/null 2>&1; then command -v "$name"; return; fi
    if command -v brew >/dev/null 2>&1; then
        prefix=$(brew --prefix llvm)
        if [ -x "$prefix/bin/$name" ]; then printf '%s\n' "$prefix/bin/$name"; return; fi
    fi
    printf 'Missing tool: %s (install manually or override tool variable)\n' "$name" >&2
    return 127
}
need() { command -v "$1" >/dev/null 2>&1 || { echo "Missing tool: $1" >&2; return 127; }; }
