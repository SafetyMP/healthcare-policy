# healthcare-policy

**Can the director tell both offices the new rule is in force?**

A research network changes the conditions for sharing records. Today the
director coordinates separate software updates. The alternative is to publish
one rule that each local system can adopt. That could save staff time. It also
leaves the director responsible for finding any office that missed the change.

[**Take the director’s seat**](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) · [Compare the work](docs/operations/exchange-operations.md#measure-the-cost-of-independent-rule-publication) · [Technical verification](docs/operations/verification.md)

Compare **Update separately** with **Publish once**. Check both offices.
In this rehearsal, West can wait for Friday’s scheduled update or retry
the shared version on Monday. Try announcing completion early. Compare
the work at two systems and at six. Would you keep the way the offices
coordinate today?

### Anna asks a different question

At 09:00 Anna withdrew permission for research. At 09:08 a request was
refused. What happened at 09:04? Open the full history before calling her.
Even if both offices have the current rule, you still need to know which
permission each consulted, what it released and what happened to copies
already sent.

[Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange)
hosts this fictional exercise. The rule update and the withdrawal are separate
examples. East and West are the offices in the rehearsal. North and South hold
earlier copies in the investigation. The records cannot tell us what caused
the 09:04 disclosure.

**Try the technical check inside the case.** Start with File A, which has
no matching response. Add a refusal for another team, then switch it to
the team in Anna’s inquiry. Compare the recommendation each time. Reset
the trial and check that your original report is intact. All of this
happens in the browser.

[SafetyMP · Eight minutes after withdrawal](https://github.com/SafetyMP/SafetyMP/blob/main/docs/lessons/policy.md)
follows the people who owe Anna an answer. In a trial, measure the effort
to confirm the rule at every office separately from the time to resolve
her inquiry.

## How the mirror fits

This repository publishes the exchange’s Open Policy Agent rule bundle.
[OPAL](https://github.com/permitio/opal) tracks the files so a rule can
ship independently of a gateway release. Patient consent travels separately.
A matching fingerprint identifies the publication. Only evidence from
the receiving gateway can show how it answered a request.

<a name="follow-a-research-access-request"></a>

[Test a response](docs/operations/exchange-operations.md#test-one-response) ·
[Evaluate independent releases](docs/operations/exchange-operations.md#measure-the-cost-of-independent-rule-publication)

[Documentation index](docs/README.md)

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
