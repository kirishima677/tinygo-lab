#!/bin/bash
# Bash 3.2 compatible helpers. Sourced by entry points.
set -euo pipefail
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
cd "$ROOT"
find_tool() {
    local name="$1" prefix major version
    # Explicit executable paths and custom tool names retain precedence.
    case "$name" in
        */*) need "$name" || return; printf '%s\n' "$name"; return ;;
        llvm-*|llc|opt)
            if [ -n "${LLVM_BIN:-}" ]; then
                if [ -x "$LLVM_BIN/$name" ]; then printf '%s\n' "$LLVM_BIN/$name"; return; fi
                printf 'Missing tool in LLVM_BIN: %s/%s\n' "$LLVM_BIN" "$name" >&2
                return 127
            fi
            # Prefer an installed Homebrew LLVM with TinyGo's major version.
            # This is a selection policy, not a guarantee of patch compatibility.
            if command -v brew >/dev/null 2>&1 && command -v "${TINYGO:-tinygo}" >/dev/null 2>&1; then
                if version=$("${TINYGO:-tinygo}" version); then
                    major=$(printf '%s\n' "$version" | sed -n 's/.*LLVM version \([0-9][0-9]*\).*/\1/p')
                    if [ -n "$major" ]; then
                        if prefix=$(brew --prefix "llvm@$major" 2>/dev/null) && [ -x "$prefix/bin/$name" ]; then
                            printf '%s\n' "$prefix/bin/$name"; return
                        fi
                    fi
                fi
            fi
            ;;
    esac
    if command -v "$name" >/dev/null 2>&1; then command -v "$name"; return; fi
    if command -v brew >/dev/null 2>&1; then
        if prefix=$(brew --prefix llvm 2>/dev/null) && [ -x "$prefix/bin/$name" ]; then
            printf '%s\n' "$prefix/bin/$name"; return
        fi
    fi
    printf 'Missing tool: %s (install manually or override tool variable)\n' "$name" >&2
    return 127
}
need() { command -v "$1" >/dev/null 2>&1 || { echo "Missing tool: $1" >&2; return 127; }; }
