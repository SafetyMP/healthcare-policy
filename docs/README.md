# Policy mirror documentation

The [mirror](../README.md) contains the published rule and a record of its
source. All rule changes and OPA tests belong in
[Healthcare Data Exchange](https://github.com/SafetyMP/Healthcare-Data-Exchange/tree/main/policy).

| Task | Start here |
| --- | --- |
| Review what was published | [Bundle files](../README.md#opal-bundle) and [verification commands](operations/verification.md) |
| Decide whether one publication helps the network | [Director’s exercise](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) and [receiver checks](operations/exchange-operations.md#when-can-the-director-announce-the-change) |
| Investigate one gateway after a withdrawal | [Operator exercise](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) and [operations guide](operations/exchange-operations.md) |
| Compare joint and independent releases | [Release effort and receiver coverage](operations/exchange-operations.md#measure-the-cost-of-independent-rule-publication) |
| Understand the mirror’s scope | [Design history](maintainers/DESIGN-PIVOT.md) and [canonical distribution decision](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/adr/0007-opal-policy-mirror.md) |
| Update the diagram or social preview | [Asset sources and renderer](assets/README.md) |

## Repository layout

| Path | Responsibility |
| --- | --- |
| [`scripts/formal/`](../scripts/formal/) | Lean publication checks and proofs |
| [`scripts/`](../scripts/) | Verification, governance, regression cases and asset rendering |
| [`.harness/canonical-pointer`](../.harness/canonical-pointer) | Published source revision and bundle digest |
| [`specs/portfolio.yaml`](../specs/portfolio.yaml) | Cross-repository roles and constraints |
| [Harness snapshots](archive/) | Historical records outside the bundle |

See the [contributor guide](../.github/CONTRIBUTING.md), [security policy](../.github/SECURITY.md)
and [code of conduct](../.github/CODE_OF_CONDUCT.md). For automated changes, read the
[repository instructions](../AGENTS.md) and [factory overlay](maintainers/factory-overlay.md).
