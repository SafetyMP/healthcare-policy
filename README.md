# healthcare-policy

**Repository scope.** This Git repository distributes the Open Policy Agent (OPA) bundle for [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange). [OPAL](https://github.com/permitio/opal) tracks the published rule independently of gateway releases. The gateway receives patient consent separately.

> **[Business case · Did both offices adopt the new rule?](https://safetymp.github.io/Healthcare-Data-Exchange/#operator)**
>
> The exchange hosts a fictional rehearsal for a privacy director. Compare the staff time saved by publishing once with the work of checking each office. The exercise cannot confirm a real update or resolve a patient inquiry.

<a name="how-the-mirror-fits"></a>
<a name="follow-a-research-access-request"></a>
<a name="anna-asks-a-different-question"></a>

## OPAL bundle

| File | Inspect |
| --- | --- |
| [`authz.rego`](authz.rego) | Published rule and its separate `data.consent` input |
| [`.manifest`](.manifest) | The single bundle root, `chex` |
| [Publication record](.harness/canonical-pointer) | Canonical revision and SHA-256 fingerprint |

The local digest checks the concatenated rule contents. An extra empty file can leave that digest unchanged. Compare with the canonical commit to check each filename and its contents. To investigate a specific access decision, inspect the [receiver evidence](docs/operations/exchange-operations.md#test-one-response) for the rule in use, the consent record and the response.

## Verify the publication fingerprint with Lean

From this checkout with Git, Bash, Python 3 and [Elan](https://github.com/leanprover/elan), run the local verification.

```bash
./scripts/verify.sh
```

Expect `verify: ok`. [Compare against the canonical commit](docs/operations/verification.md#compare-with-the-canonical-commit)
to check file names and contents as well.

## Canonical workflow

**Do not edit Rego here.** Propose changes to the exchange’s [rules and tests](https://github.com/SafetyMP/Healthcare-Data-Exchange/tree/main/policy).
Its [sync script](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/scripts/sync-policy-repo.sh)
can push a release to this mirror. Verification requires no publication.

[Documentation](docs/README.md) · [Contribute](.github/CONTRIBUTING.md) · [Report privately](.github/SECURITY.md) · [Code of conduct](.github/CODE_OF_CONDUCT.md) · [Apache 2.0](LICENSE)
