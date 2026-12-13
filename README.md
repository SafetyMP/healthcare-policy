# healthcare-policy

**What can the privacy officer tell Anna?** At 09:00 Anna withdraws research
permission. You operate the gateway that controls access to her record.
Before the next roster review, the privacy officer asks whether the gateway
returned any fields to the study team after 09:00. A premature
assurance could mislead Anna. A blanket hold could delay unrelated work.

[Compare four fictional shift files](https://safetymp.github.io/Healthcare-Data-Exchange/#operator)
and decide whether to confirm a particular denial, request verification or
flag a permitted read. The rule and Anna’s consent reach the gateway through
separate channels.

## What this mirror publishes

This repository publishes the Open Policy Agent (OPA) rule bundle that OPAL
tracks for the synthetic [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange).
**Do not edit Rego here.** The exchange owns the
[canonical rules and tests](https://github.com/SafetyMP/Healthcare-Data-Exchange/tree/main/policy).

[Verify a checkout](#verify-the-publication-fingerprint-with-lean) ·
[Inspect the publication record](.harness/canonical-pointer) ·
[Documentation](docs/README.md)

[![Mirror checks](https://github.com/SafetyMP/healthcare-policy/actions/workflows/portfolio-verify.yml/badge.svg)](https://github.com/SafetyMP/healthcare-policy/actions/workflows/portfolio-verify.yml)

## OPAL bundle

| File | What to inspect |
| --- | --- |
| [`authz.rego`](authz.rego) | Published `chex.authz` rule. It reads consent separately from `data.consent`. |
| [`.manifest`](.manifest) | The single bundle root, `chex` |
| [`.harness/canonical-pointer`](.harness/canonical-pointer) | Source URL, canonical commit and SHA-256 fingerprint of the published Rego files |

## Verify the publication fingerprint with Lean

With Git, Bash, Python 3 and [Elan](https://github.com/leanprover/elan) available,
run the following from the repository root. Elan uses the [pinned Lean version](lean-toolchain).

```bash
./scripts/verify.sh
```

Expect `verify: ok`. The local check compares the bundle with its recorded
fingerprint and checks the manifest. To compare file names and contents against
the canonical commit too, follow the [publication verification guide](docs/verification.md).
A matching bundle alone cannot show which rule or consent update a gateway used.

<a name="follow-a-research-access-request"></a>

## How the mirror fits

The published rule is the same in all four files. In
[File D](https://safetymp.github.io/Healthcare-Data-Exchange/#operator/d)
the 09:08 response shows a denial. Check the earlier response before
briefing the privacy officer. Which part of the answer can you establish
from each of these records?

1. **Rule publication.** The [mirror check](scripts/check-mirror-governance.sh)
   identifies the bundle under review.
2. **Consent update.** The [consent service](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/services/consent-service/chex_consent/opal_publish.py)
   asks OPAL to refresh a separate data input.
3. **Receiver observation.** Check the endpoint, time, requester, patient,
   purpose and denial reason. The [technical guide](https://safetymp.github.io/Healthcare-Data-Exchange/#operator-guide)
   explains which conclusions the available record supports.

![Separate rule and consent paths to OPA](docs/assets/policy-opal-flow.png)

See the [operations guide](docs/exchange-operations.md) for the gateway probe,
the companion disclosure case and the cost of maintaining independent publication.

## Canonical workflow

Propose policy changes in [Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange).
That project owns the [sync script](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/scripts/sync-policy-repo.sh).
Its default mode can push to this mirror. No publication step is needed to inspect
or verify a checkout. See [ADR 0007](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/adr/0007-opal-policy-mirror.md)
for the distribution design.

## License and security

[Contributing](CONTRIBUTING.md) · [Private security reporting](SECURITY.md) ·
[Code of conduct](CODE_OF_CONDUCT.md) · [Apache License 2.0](LICENSE)
