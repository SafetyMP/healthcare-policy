# healthcare-policy

**Can the privacy officer close a withdrawal inquiry?** A gateway denied
the latest request for Anna’s record. Check the rest of the shift before
telling her when access stopped.

[**Replay the incident**](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) · [Verify the published files](docs/operations/verification.md) · [Documentation](docs/README.md)

The [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange)
hosts this synthetic exercise. Choose **Report the denial**, reveal earlier
responses and decide whether the privacy team should investigate. The rule
stays fixed while the evidence changes.

## How the mirror fits

This repository publishes the exchange’s Open Policy Agent rule bundle.
[OPAL](https://github.com/permitio/opal) tracks the files so a rule can
ship independently of a gateway release. Patient consent travels separately.
A matching fingerprint identifies the publication. Only evidence from
the receiving gateway can show how it answered a request.

<a name="follow-a-research-access-request"></a>

[Compare four gateway histories](https://safetymp.github.io/Healthcare-Data-Exchange/#operator/a) ·
[Evaluate independent releases](docs/operations/exchange-operations.md#measure-the-cost-of-independent-rule-publication)

## OPAL bundle

| File | Inspect |
| --- | --- |
| [`authz.rego`](authz.rego) | Published rule and its separate `data.consent` input |
| [`.manifest`](.manifest) | The single bundle root, `chex` |
| [Publication record](.harness/canonical-pointer) | Canonical revision and SHA-256 fingerprint |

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

[Contribute](.github/CONTRIBUTING.md) · [Report privately](SECURITY.md) · [Code of conduct](.github/CODE_OF_CONDUCT.md) · [Apache 2.0](LICENSE)
