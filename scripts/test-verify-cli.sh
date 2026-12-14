#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
"$here/verify.sh" --help | grep -F -- '--test-publication' >/dev/null
reject() {
  local rc=0
  "$here/verify.sh" "$@" >/dev/null 2>&1 || rc=$?
  [[ "$rc" == 2 ]] || { echo "Expected a usage error, received $rc" >&2; exit 1; }
}
reject --compar
reject --compare
reject --compare ""
reject --compare "$here/verify.sh"
reject --test-publication "$here" extra
reject --help --compare
echo "verify CLI: ok"
