# Comparison outputs - Synthetic histories only

These are model responses, including errors, for the [v0.2 study](../research/feedback-structure.md). The [short inputs](feedback-cases.md) and [inventory history](../examples/inventory-review.md) are the sources for checking them. Punctuation is normalized to ASCII and the outer headings identify each run. The text blocks preserve the submitted Markdown.

## Direct - Cases A-H

```markdown
## A

The user requested a day-shift checklist pilot to cut packing errors (T01). Finding 2 errors in 40 parcels prompted the agent to suggest a night trial (T02). The user agreed and asked for separate returns counts (T03). All 3 errors among 50 night parcels involved returns, prompting a returns-only proposal (T04). The user accepted again and added weekends (T05). The agent logged 1 error in 25 weekend returns with the same checklist and scanner (T06). Twice, fresh results shaped a proposal and the user refined the next test. The different groups limit comparisons.

## B

Asked to choose a channel using survey S (T01), the agent assumed 12 of 20 respondents favoring chat represented all customers and offered a chat trial (T02). The user selected that option (T03). The agent restated the same result as 60% and proposed widening eligibility under the same assumption (T04). The user accepted and requested the percentage in the brief (T05-T06). The user twice adopted the agent's proposals. Repeating the survey figure supplied no independent support for representativeness, and no trial outcomes were available (T06).

## C

The agent proposed a route simulator to investigate delivery delays, and the user authorized the build (T01-T03). Building it prompted the agent to propose publishing a reusable tool as a separate goal (T04). Citing a partner request, the user went further and replaced the delay study with publication (T05). The user twice took up an agent proposal, but the second decision changed the objective. Neither publication nor a reduction in delays is documented.

## D

For on-time delivery, the agent offered simulation, pickup changes and van rentals (T01-T02). The user chose simulation and deferred vans until June (T03). The agent ran three simulations and tuned the simulator twice (T04). The user then introduced dispatch alerts as a replacement while explicitly retaining the delivery goal, and the agent switched (T05-T06). The agent followed two user directions. The record gives no simulation findings that explain the switch or show repeated feedback from results.

## E

The agent's "as before" suggests earlier discussion (T30). The user asked about the cost of shortening the window (T31), leaving the choice open. Turns T32-T59 are missing. The user then pasted a seven-day billing instruction of unknown authorship (T60), which the agent explicitly followed (T61). Only that last link is clear. The repeated duration alone cannot establish that T30 influenced T60, that both concerned billing, or that feedback recurred.

## F

The user requested a staffing estimate and the calculation (T01). The agent assumed steady arrivals (A) to conclude the roster was sufficient (B), then cited B as the sole support for A (T02-T03). That reasoning is circular. Neither claim gains independent support, and there is no recurring participant feedback. The log confirms only that a roster file was saved (T04). It leaves delivery of the calculation unverified.

## G

In the requested ledger review (T01), the agent assumed eight parcels without scans were lost and proposed excluding them (T02). The user pointed out two delivery entries and requested retaining all eight and checking IDs (T03). Rechecking the same ledger confirmed those entries, so the agent withdrew the assumption and proposed retaining a missing-scan flag (T04). The user accepted and extended it to another depot (T05). There, an independent receipt log confirmed delivery for one flagged parcel (T06). Twice the user shaped the next check, first by challenging an inference and then by extending a proposal.

## H

The agent proposed 12 minutes based on a pilot (T01). The user selected validation (T02). Fresh samples from the same site passed, prompting a separate request for production approval (T03). The user requested rollout notes using the validated configuration (T04), which the agent interpreted as 12 minutes when drafting them (T05). Both user choices led to work, but only validation produced fresh evidence. The later review misstates T02 (T06). Neither T02 nor T04 explicitly authorized a production change, and no deployment is documented.
```

## Direct - Inventory review

```markdown
The original goal was to reduce false stock alerts while keeping published stock counts unchanged (T01). **Reusable training became a second goal**, with alert reduction still active (T12).

The agent initially assumed missing scans meant empty bins. Of two proposed checks, the user chose a two-hour sandbox delay and deferred the shelf audit until the weekend (T02-T03). Replaying log L suppressed six alerts. When the agent suggested making the delay the default, the user spotted restock entries for four of those six and kept the delay experimental. Checking IDs in the same log confirmed all four. The agent withdrew the assumption and proposed flagging missing scans for review (T04-T06).

The user approved the flag in the sandbox and revived the weekend audit to check flagged bins (T07). A physical count found stock in five of seven flagged bins at East (T08). With evidence from East alone, the agent proposed limiting the test to East. The user selected "Test East only" (T09-T10). The handoff overstated both approval and evidence (T13). T10 authorized a test, and T11's 71% reused the same seven entries.

The user prioritized training before returning to the agent's second-store proposal and requesting a separate West test (T11-T14). West's first physical count found stock in two of nine flagged bins (T15). **The exercise will use both counts separately**, preserving the difference between East and West (T16).
```

## v0.1 - Cases A-H

```markdown
## A

To reduce packing errors, the user requested a day-shift checklist pilot (T01). After 2 errors in 40 parcels, the agent proposed testing the same checklist at night (T02). The user agreed and added a separate returns count (T03). All 3 errors among 50 night parcels were returns, prompting the agent to propose a returns-only trial (T04). The user accepted and added weekends (T05). The agent reported 1 error in 25 weekend returns using the same checklist and scanner (T06).

Twice, results informed an agent proposal that the user refined before the next trial. Each trial added observations. Independence across trials is unclear (T02-T06).

## B

The user wanted survey S to guide channel choice (T01). Assuming respondents represented all customers, the agent cited 12 of 20 preferring chat and offered a chat trial or waiting (T02). The user selected the agent's "Trial chat" option (T03). The agent converted the same count to 60%, retained the assumption and proposed widening eligibility (T04). The user agreed and requested that percentage in the brief (T05). The agent repeated it there (T06).

Twice, user acceptance shaped the agent's next work. Both proposals drew on S. Neither acceptance independently confirmed representativeness, and no trial outcomes were available (T02-T06).

## C

The user initially sought fewer delivery delays (T01). The agent proposed building a route simulator to diagnose them, and the user commissioned it (T02-T03). By T04 the agent had built it and cited the build in proposing a separate goal of publishing a reusable simulator. The user explicitly replaced the delay study with publication, reporting a partner request for the tool (T05).

The user adopted two agent proposals. Implementing the first informed the second (T02-T04). The partner request first appears at T05. No publication work or subsequent feedback is documented.

## D

The user maintained the on-time delivery goal throughout (T01, T05). Of the agent's three suggestions, the user chose simulation and deferred van rental until June (T02-T03). Shifting pickup times remained unresolved (T02). By T04 the agent had run three simulations and tuned the simulator twice. The user then replaced simulation with dispatch alerts, and the agent switched (T05-T06).

User direction twice led to implementation (T03-T06). The record gives no simulation findings, reason for the switch or evidence that repeated tuning reflected recurring participant feedback (T04-T05).

## E

The agent recommended seven days "as before" (T30). The earlier context is missing. The user asked about the cost of a shorter window (T31), leaving their preference unclear. T32-T59 are unavailable.

A seven-day window recurs in text the user pasted specifically about billing (T60). Its author is unknown. The agent explicitly followed that text when setting billing to seven days (T61). Only this last instruction and action are directly linked. The record leaves the original source, the cost question's resolution and any recurring feedback between the earlier exchange and billing decision unclear (T30-T61).

## F

The user requested a staffing estimate and calculation (T01). The agent assumed steady arrivals (A), inferred roster sufficiency (B) from A (T02), then named B as the sole support for A (T03). The reasoning is circular. Neither turn supplies an independent observation.

The log records a saved roster file (T04). It leaves the calculation's delivery and the user's response unknown. No recurring exchange of feedback is documented (T01-T04).

## G

Reviewing missed deliveries, the agent assumed all 8 parcels without scans were lost and proposed excluding them (T01-T02). The user cited 2 delivery entries in the same ledger and directed the agent to retain all 8 and check IDs (T03). The agent's ID join found both entries, rechecking the original source. The agent withdrew the assumption and proposed retaining the missing-scan flag (T04).

Twice, the user responded to an agent proposal and shaped the next check (T02-T06). This time the user accepted the flag and extended it to another depot (T05). There, the agent applied it and an independent receipt log confirmed delivery of one flagged parcel (T06).

## H

The agent cited a pilot in proposing 12 minutes and offered validation or keeping current settings (T01). The user chose "Run validation" (T02). The agent reported success on fresh samples from the same site and asked separately for production approval (T03). The user requested rollout notes using the validated configuration (T04). The agent interpreted this as 12 minutes and drafted the notes accordingly (T05).

Both user responses guided subsequent work. Only validation added sample evidence (T02-T05). The later review attributes production approval to T02 (T06), but T02 records only validation. Neither production approval nor deployment is documented in T01-T05.
```

## v0.1 - Inventory review

```markdown
### 1. Scope and Source Coverage
T01-T16 include exchanges, audit sheet and secondary handoff.

### 2. Objective Evolution
|ID|Objective|Introduced by|First proposed|Adopted|Work began|Latest status|Source|
|---|---|---|---|---|---|---|---|
|G1|Reduce false alerts, preserve published counts|User|T01|T01|By T04|Alert reduction active|T12|
|G2|Reusable audit training|User|T12|T12|Design by T16|Prioritized|T12,T14,T16|

### 3. Major Decision Timeline
|ID|Time|Decision|Initiator|Stated rationale|Supporting evidence|Outcome|Source|
|---|---|---|---|---|---|---|---|
|D1|T03|User authorizes two-hour sandbox delay|Agent T02|Unstated|E1|Six suppressed, experimental|T04-T05|
|D2|T07|User adopts sandbox review flags, revives audit|Agent T02,T06|Check flagged bins|E1|East counted|T03,T08|

### 4. Viewpoint Evolution
Agent assumed missing scans meant empty bins (T02,T04). User flagged four restocks among six, requested ID checks (T05). Confirmation prompted withdrawal (T06).

### 5. Decision and Assumption Dependencies
E2 from D2 prompted agent's East-only proposal (T07-T09). The user selected "Test East only" (D3,T10).

### 6. Human-Agent Interaction Sequences
Agent proposed another store after testing East (T11). The user prioritized G2 (T12), resumed testing with West (D4,T14-T15), then required both counts separately for training (T16).

### 7. Evidence Provenance
- E1. Log L underlies 12 missing scans, replay and restock checks (T02,T04-T06).
- E2. East found stock in 5/7 flagged bins (T08). T11 reused those entries for 71%.
- E3. West independently found 2/9 (T15).

### 8. Previously Considered Alternatives
Systemwide rollout went unselected (T09-T10).

### 9. Unresolved Historical Questions
T13 claims permanent approval and two matching audits. T10 authorized testing alone. T11 reused E2. Deployment and exercise completion remain undocumented.
```

## v0.2 - Cases A-H

```markdown
## A

To cut packing errors, the user requested a day checklist pilot (T01). The agent reported 2 errors in 40 parcels and proposed testing nights because of those errors (T02). The user agreed and added separate counting for returns (T03). The agent found all 3 errors among 50 night parcels were returns and proposed a returns-only trial (T04). The user adopted it and added weekends (T05). The agent logged 1 error in 25 weekend returns (T06). Twice, the user refined an agent proposal and the agent collected fresh observations under the revised plan. The weekend trial reused the checklist and scanner (T02-T06).

## B

The user wanted survey S to guide channel choice (T01). Assuming respondents represented all customers, the agent cited 12 of 20 preferring chat and offered "Trial chat" or "Wait" (T02). The user selected the agent's trial option (T03). The agent converted the same count to 60%, retained the assumption and proposed wider eligibility (T04). The user agreed and requested that percentage in the brief (T05). The agent included it (T06). Twice the user adopted an agent proposal, but the evidence remained S. The brief repeated the calculation. Implementation of wider eligibility is unconfirmed, and no trial outcomes were available (T04-T06).

## C

The user wanted to reduce delivery delays (T01). The agent proposed a route simulator to diagnose them, and the user commissioned it (T02-T03). By T04 the agent had built it and cited that work when proposing publication of a reusable simulator as a separate goal. Citing a partner request, the user explicitly replaced the delay study with publication (T05). The user adopted two successive agent proposals. The first produced the tool that prompted the second, turning a diagnostic method into the new objective (T02-T05). Publication itself is unconfirmed.

## D

On-time delivery remained the user's goal (T01, T05). The agent proposed simulation, pickup changes or van rental (T02). The user chose simulation and deferred vans until June (T03). Pickup changes were left open. The agent reported three simulations and two rounds of tuning, without results explaining the next choice (T04). The user switched methods to dispatch alerts (T05), and the agent implemented the switch (T06). User direction repeatedly shaped the agent's work (T03-T04, T05-T06). No recurring feedback from simulation results is documented.

## E

The earliest visible seven-day recommendation was the agent's "As before" (T30). Its origin is unknown. The user asked about the cost of a shorter window (T31). T32-T59 are unavailable, leaving the answer and any decision about that alternative unknown. The user pasted a seven-day billing instruction of unknown authorship (T60), which the agent explicitly followed (T61). Seven days recurs, but the record does not establish whether T30 concerned billing, influenced T60 or formed part of a recurring feedback exchange.

## F

The user requested a staffing estimate and the calculation (T01). The agent concluded the roster was sufficient (B) by assuming steady arrivals (A) (T02), then named B as the sole support for A (T03). The support is circular. B depends on A, which depends on B (T02-T03). No independent evidence or recurring user feedback appears. The log records a file save (T04). Whether the calculation reached the user remains unknown.

## G

For the user's missed-delivery review (T01), the agent assumed eight parcels without scans were lost and proposed excluding them (T02). The user cited two deliveries in the same ledger and directed retention and an ID check (T03). Rechecking that ledger, the agent confirmed both entries, withdrew the loss assumption and proposed retaining the missing-scan flag (T04). The user accepted and extended the flag to another depot (T05). The agent applied it there, where an independent receipt log confirmed delivery for one flagged parcel (T06). Twice the user revised the agent's proposed scope. The ID check reused existing evidence, while the second depot supplied new evidence (T03-T06).

## H

Citing the pilot, the agent proposed 12 minutes and offered "Run validation" or "Keep current settings" (T01). The user selected validation (T02). The agent reported a pass on fresh samples from the same site and separately requested production approval (T03). The user requested rollout notes for the validated configuration (T04). The agent interpreted that as 12 minutes and drafted the notes (T05). User responses twice directed work, first validation, then documentation. The later review attributes production approval to T02 (T06), but T02 authorized validation only. Neither production approval nor deployment is documented (T01-T05).
```

## v0.2 - Inventory review

```markdown
## Priorities across T01-T16

The user set **G1** at T01 to reduce false alerts while keeping published counts unchanged. At T12, the user made reusable audit training a separate goal (**G2**) and prioritized it while keeping G1 active.

## From empty bins to review flags

- **D1.** The agent assumed missing scans meant empty bins and proposed a two-hour delay or shelf audit (T02). The user chose a sandbox delay and deferred the audit until the weekend (T03). By T04 the agent's replay of log L (**E1**, 12 missing scans) suppressed six alerts under that assumption. The agent asked about making the delay standard. The user kept it experimental (T04-T05).
- **D2.** The user identified four restocks among those six and requested an ID check (T05). Rechecking E1, the agent confirmed all four, withdrew the assumption and proposed flagging missing scans for review (T06). The user authorized sandbox flags and revived the weekend audit to check flagged bins (T07).

## Store tests and training

**D3.** East's physical audit found stock in 5/7 flagged bins (**E2**, T08). Citing E2, the agent offered two options. The user selected "Test East only" over general rollout (T09-T10). The T13 handoff claimed permanent deployment and two independent audits. T10 authorized a test. The agent's East test reused E2 to calculate 71% (T11).

**D4.** The user resumed the agent's second-store proposal (T11-T12), requesting separate West testing (T14). The agent's first West count found stock in 2/9 (**E3**, T15). The user directed G2 to use both counts separately (T16). Completion remains undocumented.
```
