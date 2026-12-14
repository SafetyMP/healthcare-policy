# Verify a mirrored release

Run these checks at the root of the [mirror](../../README.md). They read the
published files without syncing policy or starting a gateway.

## Inspect this checkout

With Git, Bash, Python 3 and Elan available, run `./scripts/verify.sh`.
The [governance script](../../scripts/check-mirror-governance.sh) computes a SHA-256
digest of the deployable Rego files. The [Lean check](../../scripts/formal/Publication.lean)
requires one canonical URL, a 40-character commit ID, a 64-character digest and
a match with the computed digest. Both identifiers must be hexadecimal.
It also requires exactly the `chex` root in [the manifest](../../.manifest).
The script rejects tracked nested Rego files and policy tests in the mirror.

## Compare with the canonical commit

Use a trusted checkout of the exchange’s `main` branch with full history beside
this repository. From the mirror, choose the comparison alone or the comparison with failure fixtures.

```bash
./scripts/verify.sh --compare ../Healthcare-Data-Exchange
./scripts/verify.sh --test-publication ../Healthcare-Data-Exchange
```

Both forms accept a checkout path relative to the current directory. For existing scripts, `CHEX_CANONICAL_CHECKOUT` also enables comparison with the default command. Use `./scripts/verify.sh --help` for usage. Invalid arguments exit with status 2.

The [CI workflow](../../.github/workflows/portfolio-verify.yml) supplies this checkout
automatically. Git checks that the [recorded commit](../../.harness/canonical-pointer)
belongs to the checkout’s history. The comparison checks every top-level
deployable Rego file by name and Git blob ID. Lean proves that an accepted
comparison preserves membership of each name and blob pair. The
[regression tests](../../scripts/test-canonical-publication.sh) include an empty
extra file that changes the inventory while preserving the concatenated digest.

If a comparison fails, confirm that the checkout contains the named commit,
then investigate the publication with the canonical project. Never repair a
mismatch by hand-editing the mirror.

## Interpret the result

The source comparison ties the published files to a revision in the supplied
Git history. It cannot identify the publisher, prove that a receiver loaded
those files or establish which consent update it processed. For endpoint
evidence, follow [the operator’s guide](exchange-operations.md).
