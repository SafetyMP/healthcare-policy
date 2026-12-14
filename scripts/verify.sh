#!/usr/bin/env bash
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
usage() {
  cat <<'HELP'
Usage
  ./scripts/verify.sh
  ./scripts/verify.sh --compare EXCHANGE_CHECKOUT
  ./scripts/verify.sh --test-publication EXCHANGE_CHECKOUT

Default   Check the bundle layout, manifest root, pointer format, digest and
          repository hygiene. CHEX_CANONICAL_CHECKOUT also enables comparison.
Compare   Also match the published rule filenames and blobs with the named
          upstream revision. Supply a trusted Healthcare-Data-Exchange checkout
          with full main history. Relative paths start in your working directory.
Test      Run the comparison and rejection tests against temporary fixtures.

These checks do not publish policy, contact a gateway or evaluate consent.
The separate adversarial script is a placeholder. For rule behavior, use
the upstream policy tests. See docs/operations/verification.md.
HELP
}
case "${1-}" in
  -h|--help) [[ $# == 1 ]] || { usage >&2; exit 2; }; usage; exit 0 ;;
  --compare|--test-publication)
    if [[ $# != 2 || -z "${2-}" || ! -d "${2-}" ]]; then
      echo "Supply the path to a trusted exchange checkout." >&2
      usage >&2
      exit 2
    fi
    CHEX_CANONICAL_CHECKOUT="$(CDPATH='' cd -- "$2" && pwd -P)"
    export CHEX_CANONICAL_CHECKOUT
    ;;
  *) if [[ $# != 0 ]]; then usage >&2; exit 2; fi ;;
esac

"$here/harness/verify.sh"
if [[ "${1-}" == --test-publication ]]; then
  exec "$here/test-canonical-publication.sh"
fi
