#!/usr/bin/env bash
# An extra empty deployment file preserves the concatenated SHA-256, but it
# changes the named manifest. Run the real mirror gate in an isolated copy.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
canonical="$(cd "${CHEX_CANONICAL_CHECKOUT:?set a trusted canonical checkout}" && pwd)"
fixture="$(mktemp -d)"
trap 'rm -rf "$fixture"' EXIT

mkdir -p "$fixture/scripts/lib" "$fixture/.harness" "$fixture/specs"
cp "$root/scripts/check-mirror-governance.sh" "$fixture/scripts/"
cp "$root/scripts/lib/portfolio.sh" "$fixture/scripts/lib/"
cp "$root/.harness/canonical-pointer" "$fixture/.harness/"
cp "$root/specs/portfolio.yaml" "$fixture/specs/"
cp -R "$root/formal" "$fixture/"
cp "$root/lean-toolchain" "$root"/*.rego "$fixture/"
cd "$fixture"
extra="manifest-regression.rego"
test ! -e "$extra"
touch "$extra"

# Establish that the local fingerprint still matches before asking the source.
env -u CHEX_CANONICAL_CHECKOUT ./scripts/check-mirror-governance.sh
if CHEX_CANONICAL_CHECKOUT="$canonical" ./scripts/check-mirror-governance.sh >check.log 2>&1; then
  echo "extra file with unchanged local fingerprint passed the source check" >&2
  exit 1
fi
grep -Fq "mirror files differ from the named canonical commit" check.log || { cat check.log >&2; exit 1; }
echo "Canonical comparison rejected the extra file with unchanged local fingerprint."
