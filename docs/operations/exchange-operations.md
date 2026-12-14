# One shared rule and one person’s choice

[Read the business case](https://github.com/SafetyMP/SafetyMP/blob/main/docs/lessons/policy.md) · [Verify the published files](verification.md)\n\n## When can the director announce the change?

[Try both ways of updating the offices](https://safetymp.github.io/Healthcare-Data-Exchange/#operator). In this example, East can update on Monday. West has a Friday slot for changing its software. A shared rule can reach both on Monday if West retries successfully. In either case, an office must confirm which rule it actually uses.

| Evidence in the rehearsal | What the director can say | Who acts next |
| --- | --- | --- |
| The central team published a revision. | A new version is available. | Each office checks the version in use. |
| East confirms the revision. West reports the old version. | Only East has confirmed. | West investigates and checks again. |
| Both offices confirm the revision. | Both had the intended rule at the time of the check. | The privacy lead still needs the request history for a personal inquiry. |

The comparison concerns the work of distributing a rule. A patient’s individual decision reaches the local systems separately. Neither rehearsal identifies the cause of an event in Anna’s history.

<a id="after-consent-changes"></a>

## After consent changes

[Replay the withdrawal](https://safetymp.github.io/Healthcare-Data-Exchange/#operator) as the privacy lead. Decide whether the inquiry can close. Start with the latest response, choose a report, then reveal the full shift. A later denial cannot retract fields returned earlier. The example does not establish how the recipient handled them.

![Separate rule and consent paths to OPA](../assets/policy-opal-flow.png)

## Test one response

In the [access review](https://safetymp.github.io/Healthcare-Data-Exchange/#operator), select File A and decide what to tell the privacy officer. Open the technical section. The original column preserves the evidence for the report. The trial adds a fictional 09:09 response. Change one fact at a time.

| Change in the trial | What the reviewer should see |
| --- | --- |
| Add a consent refusal for the Registry team | The visiting team’s result remains unknown. |
| Switch to the team in the inquiry | A refusal with no returned fields supports a statement about this one request. |
| Change the reason to a regional restriction | This result cannot show how the service applied Anna’s consent. |
| Return one field despite the refusal | Investigate what was shared, even though the response says access was refused. |

Reset the response. File A still lacks the evidence needed to close the inquiry. Try File D. A later refusal cannot erase the earlier release. A technical comparison changes the example being tested and leaves the actual report for the privacy lead to decide.

## Check the entire shift

Look for a research read by the EU visiting team for Anna at the European gateway, after 09:00 and through 09:10 UTC. Compare files A through D in the same access review before opening the worked answers.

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

The [exchange director](https://safetymp.github.io/Healthcare-Data-Exchange/) compares three requests and checks which teams have what they need. Open **Would a pilot pay for itself?** to estimate how much time a pilot would need to free up.

## Verify a policy release

The operator guide links the rule to the mirror revision and hash. A release engineer can compare the published bytes against the canonical revision that supplied them. [Compare responses](#test-one-response) · [Mirror publication pointer](../../.harness/canonical-pointer)

To check the mirror alone, follow the [verification guide](verification.md). For the cross-repository checks, run these commands from a full Healthcare-Data-Exchange checkout with the mirror beside it. They check the working stamp and compare the published commit’s rule content against the mirror files and pointer.

```sh
export CHEX_PORTFOLIO_MIRROR_PATH="../healthcare-policy"
./scripts/check-policy-sync.sh
./scripts/check-portfolio-cross-repo.sh
```

Policy rules in Git and consent data follow separate OPAL update paths. A content hash establishes a publication comparison. OPA status can report a specific instance’s activated bundle revision. The separate [Compose observation](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/operations/exchange-operations.md#observe-a-consent-mutation-at-one-running-receiver) samples the active rule, consent revision and consent value at one receiver and checks the gateway’s response. Its synthetic setup uses the working branch’s rule, which may differ from this publication. A denial status alone cannot establish which consent update reached the receiver. [Policy distribution design](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/adr/0007-opal-policy-mirror.md) · [Consent design](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/docs/adr/0008-opal-consent-sync.md) · [Gateway probe](https://github.com/SafetyMP/Healthcare-Data-Exchange/blob/main/scripts/demo.sh) · [OPA status evidence](https://www.openpolicyagent.org/docs/management-status)
