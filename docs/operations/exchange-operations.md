# After consent changes

[Replay the withdrawal](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) as the exchange operator. The privacy officer needs to know whether the inquiry can close. Start with the latest response, choose a report, then reveal the full shift. A later denial cannot retract fields returned earlier. The example does not establish how the recipient handled them.

![Separate rule and consent paths to OPA](../assets/policy-opal-flow.png)

For a second pass, compare four synthetic files with the same team, record, purpose, withdrawal and published rule. Only the attached observations change. [Open the files](https://safetymp.github.io/Healthcare-Data-Exchange/#operator/a) · [Inspect the technical evidence](https://safetymp.github.io/Healthcare-Data-Exchange/#operator-guide)

## Check the entire shift

Look for a research read by the EU visiting team for Anna at the European gateway, after 09:00 and through 09:10 UTC. Try a file before opening the worked answers.

[File A](https://safetymp.github.io/Healthcare-Data-Exchange/#operator/a) · [File B](https://safetymp.github.io/Healthcare-Data-Exchange/#operator/b) · [File C](https://safetymp.github.io/Healthcare-Data-Exchange/#operator/c) · [File D](https://safetymp.github.io/Healthcare-Data-Exchange/#operator/d)

<details>
<summary>Compare your handoff with the records</summary>

| File | What the operator can report | Next step |
| --- | --- | --- |
| A | There is no gateway response for this check. | Request a matching observation. |
| B | At 09:08 the gateway denied this request for lack of consent and returned zero fields. | Report the specific denial. Check again if the scope changes. |
| C | One denial came too early, one concerned another team and one cited a different reason. | Request verification. Counting three denials would overstate the evidence. |
| D | The gateway returned three fields at 09:04 and denied the 09:08 read. | Flag the earlier access and reconcile both responses with the privacy officer. The later denial cannot establish what happened to the earlier copy. |

</details>

## Read the two paths

| Record | What the operator can investigate |
| --- | --- |
| Published rule | The canonical source defines the condition for research access. The pointer in this mirror records a source revision and a hash of the published rule bundle. |
| Recorded withdrawal | The consent service records the patient’s decision. OPAL signals a data change and its client can refresh the consent input read by the policy engine. |
| Receiving gateway | A dated observation can identify the endpoint and the result for a particular request. Check its time, patient, purpose, requester and denial reason. A missing permission and a recorded withdrawal can both produce `consent_required`. |

An operator reporting a result should identify the gateway, request and observation time. The privacy officer decides what can be communicated to the patient and when wider checks are needed. The steward owns the consent record. The release and gateway teams own publication and endpoint checks. CRISP describes the roles of privacy officers and consumer representatives in exchange governance. [CRISP governance](https://www.crisphealth.org/governance/) · [OPA instance status](https://www.openpolicyagent.org/docs/management-status)

## Measure the cost of independent rule publication

The exchange operations director can compare two paths for the **same rule change**. In a joint release, record time spent coordinating deployments and confirming each endpoint’s rule version. With the mirror, record publication, monitoring, recovery and the same endpoint checks, plus the cost of maintaining OPAL. Use the same set of gateways in both trials.

For withdrawal handling, agree with the privacy officer and a patient representative on how quickly staff need a checked response from each gateway. Record the withdrawal time, the first matching denial observed after it and any gateways still awaiting a check. This measures time to an observation. To measure delivery of a particular consent update, the receiver would also need to identify that update and record when it applied it using a comparable clock. Use the measured release effort and verification coverage to judge whether to fund independent distribution. [OPA management architecture](https://www.openpolicyagent.org/docs/management-introduction) · [Project distribution design](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/adr/0007-opal-policy-mirror.md)

## Companion disclosure case

The disclosure steward has a separate handoff. A study coordinator needs information to check a roster entry. Inspect the synthetic request, choose what the steward should prepare, and trace which fields the receiving team can use. Its worksheet compares manual review, a checklist and a shadow pilot for the desk. [Open the disclosure steward’s case](https://safetymp.github.io/Healthcare-Data-Exchange/#research-request)

## Verify a policy release

The operator guide links the rule to the mirror revision and hash. A release engineer can compare the published bytes against the canonical revision that supplied them. [Trace the operator’s evidence](https://safetymp.github.io/Healthcare-Data-Exchange/#operator-guide) · [Mirror publication pointer](../../.harness/canonical-pointer)

To check the mirror alone, follow the [verification guide](verification.md). For the cross-repository checks, run these commands from a full Healthcare-Data-Exchange checkout with the mirror beside it. They check the working stamp and compare the published commit’s rule content against the mirror files and pointer.

```sh
export CHEX_PORTFOLIO_MIRROR_PATH="../healthcare-policy"
./scripts/check-policy-sync.sh
./scripts/check-portfolio-cross-repo.sh
```

Policy rules in Git and consent data follow separate OPAL update paths. A content hash establishes a publication comparison. OPA status can report a specific instance’s activated bundle revision. The separate [Compose observation](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/exchange-operations.md#observe-a-consent-mutation-at-one-running-receiver) samples the active rule, consent revision and consent value at one receiver and checks the gateway’s response. Its synthetic setup uses the working branch’s rule, which may differ from this publication. A denial status alone cannot establish which consent update reached the receiver. [Policy distribution design](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/adr/0007-opal-policy-mirror.md) · [Consent design](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/adr/0008-opal-consent-sync.md) · [Gateway probe](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/scripts/demo.sh) · [OPA status evidence](https://www.openpolicyagent.org/docs/management-status)
