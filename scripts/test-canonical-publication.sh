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
cp -R "$root/scripts/formal" "$fixture/scripts/"
cp "$root/lean-toolchain" "$root/.manifest" "$root"/*.rego "$fixture/"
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


rm "$extra"
for changed in '{"roots":["chex","consent"]}' '{"roots":[""]}' '{}' '{"roots":"chex"}' '{"roots":[""],"roots":["chex"]}'; do
  printf '%s\n' "$changed" > .manifest
  if ./scripts/check-mirror-governance.sh >check.log 2>&1; then
    echo "invalid or broadened bundle roots passed verification" >&2
    exit 1
  fi
  grep -Eq 'manifest root' check.log || { cat check.log >&2; exit 1; }
done
cp "$root/.manifest" .manifest
git init -q
mkdir -p nested
touch nested/unaccounted.rego
git add nested/unaccounted.rego
if ./scripts/check-mirror-governance.sh >check.log 2>&1; then
  echo "nested published policy passed the top-level inventory gate" >&2
  exit 1
fi
grep -Fq 'nested policy outside the canonical publication inventory' check.log
echo "Verified bundle-root and nested-policy rejection through the publication gate."
