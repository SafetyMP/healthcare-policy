# healthcare-policy

**Repository scope.** This Git repository distributes the Open Policy Agent (OPA) bundle for [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange). [OPAL](https://github.com/permitio/opal) tracks the published rule independently of gateway releases. The gateway receives patient consent separately.

> **[Business case · Did both offices adopt the new rule?](https://safetymp.github.io/Healthcare-Data-Exchange/#operator)**
>
> The exchange hosts a fictional rehearsal for a privacy director. Compare the staff time saved by publishing once with the work of checking each office. The exercise cannot confirm a real update or resolve a patient inquiry.

[Bundle](#opal-bundle) · [Decision contract](#decision-contract) · [Exercise a rule](#exercise-a-rule) · [Check a receiver](#check-a-receiver) · [Local checks](#verify-the-publication-fingerprint-with-lean) · [Upstream changes](#canonical-workflow)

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

## Decision contract

Read [`package chex.authz`](authz.rego) alongside the [upstream policy tests](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/policy/authz_test.rego). The mirror contains the rule. A running exchange supplies request attributes and external consent data, evaluates the rule and constructs the actual response.

| Decision | Inputs and behavior |
| --- | --- |
| Consent | `data.consent[input.subject_id][input.purpose]` must be true, including for derivatives. A missing entry cannot grant access. |
| Exchange purpose | A missing or empty `tefca_xp` passes. Nonempty codes must be one of `T-TREAT`, `T-IAS` or `T-HCO`. This is a prototype allowlist. |
| Residency | A matching jurisdiction passes. Different jurisdictions with a shared `eu-` or `us-` prefix can pass when `cross_bloc` is false. |
| Derivative exception | An ordinary `derivative` request can pass the residency rule above. To use the cross-bloc exception, the purpose must be `derivative` and both `cross_bloc` and `cross_bloc_permitted` must be true. Consent and purpose checks still apply. The exception sets `exception_label` to `cross_bloc_derivative`. |
| Output | Read `allow` first. It defaults to false. For a refusal, inspect `deny_reason` for consent, purpose or residency. The rule returns an empty field list on denial, only `id` and `resourceType` under the exception, and additionally `name`, `birthDate` and `gender` for ordinary allows. |

For example, set research consent to false for a synthetic subject. Even with matching jurisdictions and an empty purpose code, expect `allow = false`, `deny_reason = "consent_required"` and `min_necessary_fields = []`. Run behavior tests in the exchange. The checks below validate publication.

## Exercise a rule

There are three separate things to test. OPA evaluates the rule on supplied inputs. The publication verifier compares deployment files. The exchange observes a running receiver. A successful result at one step cannot replace the other two.

From this directory with OPA 1.x, run an isolated decision on synthetic data. The query supplies consent for this evaluation only. It leaves the published rule and the exchange untouched.

```sh
opa eval --format pretty --data authz.rego '
  data.chex.authz
  with input as {
    "subject_id": "example", "purpose": "derivative", "tefca_xp": "T-TREAT",
    "requester_jurisdiction": "us-mo", "home_jurisdiction": "eu-de",
    "cross_bloc": true, "cross_bloc_permitted": true
  }
  with data.consent as {"example": {"derivative": true}}'
```

Read `allow` first. In this example the exception permits two fields even though the ordinary residency rule fails. The raw object can include `deny_reason = "residency_denied"` on that successful result. **Display a reason only when `allow` is false.** Change one input at a time, starting from the example each time.

| Change | Expected result | What it demonstrates |
| --- | --- | --- |
| None | Allow, `cross_bloc_derivative`, two fields | The exception narrows the returned fields. |
| Set `cross_bloc_permitted` to false | Deny, `residency_denied`, no fields | The ordinary residency rule cannot authorize this pair. |
| Set `tefca_xp` to `OTHER` | Deny, `xp_denied`, no fields | The exception still checks the exchange purpose. |
| Set the consent value to false | Deny, `consent_required`, no fields | Consent arrives separately from the published files. |
| Change the requester to `eu-de` and clear both flags to false | Allow, empty exception label, five fields | The same purpose can qualify through ordinary residency. |

With the exchange source in the adjacent directory, run `opa test --v0-compatible ../Healthcare-Data-Exchange/policy`. The upstream tests use older rule syntax. This command tests that checkout, which can be ahead of the published revision. Use the comparison below to identify the publication.

## Verify the publication fingerprint with Lean

From this checkout with Git, Bash, Python 3 and [Elan](https://github.com/leanprover/elan), inspect the available checks and run the local verification.

```bash
./scripts/verify.sh --help
./scripts/verify.sh
```

Expect `verify: ok`. [Compare against the canonical commit](docs/operations/verification.md#compare-with-the-canonical-commit)
to check file names and contents as well. With a trusted full history of the exchange in the adjacent directory, run the comparison. Use the second command for the comparison plus the same rejection tests used in CI.

```bash
./scripts/verify.sh --compare ../Healthcare-Data-Exchange
./scripts/verify.sh --test-publication ../Healthcare-Data-Exchange
```

The [command](scripts/verify.sh) accepts checkout paths relative to your working directory. The [argument checks](scripts/test-verify-cli.sh) reject unknown options or missing paths. Existing callers can keep using `CHEX_CANONICAL_CHECKOUT`.

| Task | Implementation | What to check |
| --- | --- | --- |
| Inspect the local bundle | [Governance gate](scripts/check-mirror-governance.sh) and [hash function](scripts/lib/portfolio.sh) | Checks top-level rule layout and the computed digest against the pointer. Tracked nested rules and policy tests are rejected. |
| Compare with a revision | [Lean checker](scripts/formal/Publication.lean) and [CI checkout](.github/workflows/portfolio-verify.yml) | Verify pointer format, the single manifest root and, with a trusted checkout, the named revision and each filename and blob ID. |
| Exercise failure paths | [Mutation tests](scripts/test-canonical-publication.sh) | Reject an additional file with an unchanged local digest, invalid bundle roots and nested policies in temporary fixtures. |
| Check repository hygiene | [Verification sequence](scripts/harness/verify.sh), [scaffold](scripts/check-harness.sh), [placeholder check](scripts/check-stub-canary.sh) and [tracked text checks](scripts/check-public-pii.sh) | Validate the repository contract, selected hook syntax and specified patterns in published text. The separate [adversarial wrapper](scripts/harness/adversarial.sh) has no active probes. |

Neither verification mode establishes which rule or consent value a gateway loaded. For that question, use the exchange’s [running receiver check](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/operations/exchange-operations.md#observe-a-consent-mutation-at-one-running-receiver).

## Check a receiver

In the hosted case, open **Technical** to compare synthetic requests and publication evidence. For a local integration, use the [exchange observer](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/scripts/observe_receiver.py) and [its tests](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/scripts/test_receiver_observation.py). The mirror has no running gateway or consent store.

1. Compare the receiver’s policy bytes with the expected publication and identify the requested grant or withdrawal.
2. Check the consent revision as well as the value. An older value of false is insufficient evidence that the newest withdrawal arrived.
3. Look for the matching read after a grant or a consent-specific refusal after a withdrawal. A different requester, an earlier response or a residency denial does not demonstrate the effect of that withdrawal.

The [receiver checks](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/scripts/formal/Receiver.lean) address one observed endpoint. Repeat per receiver. None of these checks can recall earlier copies.

## Canonical workflow

**Do not edit Rego here.** Propose changes to the exchange’s [rules and tests](https://github.com/SafetyMP/Healthcare-Data-Exchange/tree/main/policy).
Its [sync script](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/scripts/sync-policy-repo.sh)
can push a release to this mirror. Verification requires no publication.

[Repository roles](specs/portfolio.yaml) · [Maintain diagrams](docs/assets/README.md) · [Documentation](docs/README.md) · [Contribute](.github/CONTRIBUTING.md) · [Report privately](.github/SECURITY.md) · [Code of conduct](.github/CODE_OF_CONDUCT.md) · [Apache 2.0](LICENSE)
