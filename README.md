# healthcare-policy

**Did Anna’s change reach every team?** Updating the consent form is one
step. The privacy lead also needs to know what the records service released
and how each office handled earlier copies.

[**Replay the incident**](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) · [Verify the published files](docs/operations/verification.md) · [Documentation](docs/README.md)

The [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange)
hosts this synthetic exercise. Anna withdrew permission at 09:00. At 09:08 the
service refused access. Before answering Anna, reveal what the service
returned four minutes earlier. Find out who still owes her an explanation.

**Try the technical check inside the case.** Start with File A, which has
no matching response. Add a refusal for another team, then switch it to
the team in Anna’s inquiry. Compare the recommendation each time. Reset
the trial and check that your original report is intact. All of this
happens in the browser.

[SafetyMP · Eight minutes after withdrawal](https://github.com/SafetyMP/SafetyMP/blob/main/docs/lessons/policy.md)
asks what the organization gains by publishing a rule faster. Compare
the time until each office can account for its copy and the number of
unanswered inquiries. Keep coordinated updates if they give the same
answers with less work.

## How the mirror fits

This repository publishes the exchange’s Open Policy Agent rule bundle.
[OPAL](https://github.com/permitio/opal) tracks the files so a rule can
ship independently of a gateway release. Patient consent travels separately.
A matching fingerprint identifies the publication. Only evidence from
the receiving gateway can show how it answered a request.

<a name="follow-a-research-access-request"></a>

[Test a response](docs/operations/exchange-operations.md#test-one-response) ·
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
