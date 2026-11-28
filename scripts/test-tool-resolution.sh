#!/bin/bash
# Regression checks use isolated fake tools; no installation is required.
set -euo pipefail
case "${1:-}" in --help) echo 'Usage: scripts/test-tool-resolution.sh'; exit;; '') ;; *) exit 2;; esac
repo=$(cd "$(dirname "$0")/.." && pwd)
fixture=$(mktemp -d "${TMPDIR:-/tmp}/tinygo-tools.XXXXXX")
trap 'rm -rf "$fixture"' EXIT
mkdir -p "$fixture/path" "$fixture/llvm22/bin" "$fixture/llvm23/bin"
cat > "$fixture/path/tinygo" <<'TOOL'
#!/bin/bash
echo 'tinygo version test (using LLVM version 22.1.4)'
TOOL
cat > "$fixture/path/brew" <<'TOOL'
#!/bin/bash
case "$2" in
 llvm@22) [ "${TEST_MATCH:-yes}" = yes ] || exit 1; echo "$TEST_LLVM_ROOT/llvm22";;
 llvm) echo "$TEST_LLVM_ROOT/llvm23";;
 *) exit 1;;
esac
TOOL
for tool in "$fixture/llvm22/bin/llvm-dis" "$fixture/llvm23/bin/llvm-dis" "$fixture/path/llvm-dis" "$fixture/path/custom-dis"; do
    printf '#!/bin/bash\nexit 0\n' > "$tool"
done
chmod +x "$fixture/path/"* "$fixture/llvm22/bin/llvm-dis" "$fixture/llvm23/bin/llvm-dis"
resolve() {
    env PATH="$fixture/path:/usr/bin:/bin" TINYGO=tinygo TEST_LLVM_ROOT="$fixture" LLVM_BIN="${LLVM_BIN:-}" TEST_MATCH="${TEST_MATCH:-yes}" \
        /bin/bash -c 'source "$1"; find_tool "$2"' _ "$repo/scripts/common.sh" "$1"
}
[ "$(resolve llvm-dis)" = "$fixture/llvm22/bin/llvm-dis" ]
[ "$(LLVM_BIN="$fixture/llvm23/bin" resolve llvm-dis)" = "$fixture/llvm23/bin/llvm-dis" ]
[ "$(LLVM_BIN=/does-not-exist resolve "$fixture/llvm22/bin/llvm-dis")" = "$fixture/llvm22/bin/llvm-dis" ]
[ "$(TEST_MATCH=no resolve llvm-dis)" = "$fixture/path/llvm-dis" ]
[ "$(resolve custom-dis)" = "$fixture/path/custom-dis" ]
if LLVM_BIN=/does-not-exist resolve llvm-dis; then echo 'invalid LLVM_BIN was ignored' >&2; exit 1; fi
if resolve /does-not-exist/llvm-dis; then echo 'invalid explicit path succeeded' >&2; exit 1; fi
printf 'PASS: 7 tool-resolution checks\n'
