#!/usr/bin/env bash
# Mirror-repo governance: deployment artifacts only.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"

errors=0

echo "== mirror: forbidden patterns =="
while IFS= read -r -d '' f; do
  echo "FORBIDDEN test file in mirror: $f" >&2
  errors=$((errors + 1))
done < <(find "$ROOT" -maxdepth 1 -name '*_test.rego' -print0 2>/dev/null)

if [[ -e "$ROOT/.git" ]]; then
  if ! git -C "$ROOT" ls-files -z -- '*.rego' | (
    while IFS= read -r -d '' f; do
      case "$f" in
        *_test.rego)
          echo "FORBIDDEN tracked test file: $f" >&2
          exit 1
          ;;
        */*.rego)
          echo "FORBIDDEN nested policy outside the canonical publication inventory: $f" >&2
          exit 1
          ;;
      esac
    done
  ); then
    errors=$((errors + 1))
  fi
fi

echo "== mirror: bundle roots, canonical pointer and fingerprint =="
# shellcheck source=lib/portfolio.sh
source "$ROOT/scripts/lib/portfolio.sh"
if [[ ! -s "$ROOT/authz.rego" ]]; then
  echo "MISSING or empty authz.rego" >&2
  errors=$((errors + 1))
else
  actual="$(portfolio_rego_bundle_hash "$ROOT")"
  if ! lean -DwarningAsError=true --run scripts/formal/Publication.lean .harness/canonical-pointer "$actual"; then
    errors=$((errors + 1))
  fi
fi

echo "== mirror: portfolio link =="
if [[ ! -f "$ROOT/specs/portfolio.yaml" ]]; then
  echo "MISSING: specs/portfolio.yaml" >&2
  errors=$((errors + 1))
fi

if [[ "$errors" -gt 0 ]]; then
  echo "check-mirror-governance: FAILED ($errors errors)" >&2
  exit 1
fi
echo "check-mirror-governance: ok"
