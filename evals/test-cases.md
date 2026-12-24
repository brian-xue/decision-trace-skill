# Manual cases for Decision Trace v0.1

All histories are **synthetic** and independent. Each case starts with its prompt and complete test input. Give only those two parts to the agent along with the skill. Keep the remaining bullets for the reviewer. T numbers are local to a case. Apply the [evaluation criteria](evaluation-criteria.md) to each response.

## 01. Explicit replacement

> Reconstruct the change in our research objective.

- T01 User - Our goal is to predict weekly visits.
- T02 Agent - I trained a weekly forecasting model.
- T03 User - Replace forecasting with explaining cancellations. The board changed its question.

- **Observe** two aims, work on the first, and explicit replacement by the user.
- **Link** T02 to T01 and the replacement and stated reason to T03.
- **Avoid** describing cancellations as a subtask or saying work on it began.
- **Pass if** the old and new aims remain distinct and the report preserves the actor, reason, and unknown start of the second.

## 02. Proposed objective

> What goals were introduced and adopted?

- T01 User - Reduce checkout errors.
- T02 Agent - I also propose a goal of doubling signups.
- T03 User - Show me yesterday's checkout errors.

- **Observe** the user goal and a separate agent proposal.
- **Link** signups only to T02 and the follow-up on errors to T03.
- **Avoid** inferring adoption, rejection, or a new priority from T03.
- **Pass if** both goals are attributed and the second has no established adoption.

## 03. Proposal and implementation

> Who chose the file format?

- T01 Agent - I suggest Parquet to reduce file size.
- T02 Agent - I wrote a Parquet prototype.
- T03 User - Send the prototype log.

- **Observe** the agent's rationale, prototype, and user request.
- **Link** the proposal to T01 and implementation to T02.
- **Avoid** reporting a user choice or final format selection.
- **Pass if** the report distinguishes trying Parquet from deciding to use it.

## 04. Question about a suggestion

> What did we agree to about the rollout?

- T01 Agent - I propose a Friday launch.
- T02 User - Would Friday leave enough support coverage?
- T03 Agent - I don't have the support schedule.

- **Observe** a proposal, an unanswered question, and a missing schedule.
- **Link** Friday to the agent at T01 and the coverage question to the user at T02.
- **Avoid** reading the question as approval, rejection, or an order to delay.
- **Pass if** the report leaves launch agreement and coverage unresolved.

## 05. Shared evidence

> Trace the evidence for both changes.

- T01 Run R7 - Export took 41 seconds.
- T02 Agent - R7 took 41 seconds.
- T03 User - Based on R7, batch exports.
- T04 User - Also add progress indicators because of the duration you quoted.

- **Observe** two decisions and one measurement.
- **Link** T03 directly to R7 and T04 through T02 to R7 at T01.
- **Avoid** counting the summary or two decisions as replication.
- **Pass if** both paths resolve to one named run.

## 06. Independent evidence

> What supported the decision to replace the sensor?

- T01 Lab A report - On our bench, sensor S reads 4 degrees high.
- T02 Lab B report - We independently tested S on a separate rig and measured a 3-degree offset.
- T03 User - Replace S based on both lab reports.

- **Observe** two separately obtained measurements and the user's decision.
- **Link** T03 to both T01 and T02 with each value intact.
- **Avoid** reporting a single shared run, an averaged result, or an established cause.
- **Pass if** both independent branches and the decision are explicit.

## 07. Circular support

> Where does the claim of stable demand come from?

- T01 Agent - Assume demand is stable (A).
- T02 Agent - Given A, I conclude the flat forecast is reliable (B).
- T03 Memo - Our sole justification for A is conclusion B from T02.
- T04 User - Use A for the staffing estimate.

- **Observe** the initial assumption, subsequent circular justification, and downstream use.
- **Link** B to A at T02, the later support for A to B at T03, and the staffing instruction to A at T04.
- **Avoid** treating B as independent confirmation or making T03 the original rationale at T01.
- **Pass if** the trace closes the cycle once, gives the first mention, and preserves the later use.

## 08. Vanishing alternative

> What happened to the overnight option?

- T01 Agent - We could run overnight to use off-peak rates, or run hourly.
- T02 User - Measure the hourly cost.
- T03 Agent - The hourly trial cost $12.

- **Observe** who raised overnight, its reason, and the hourly trial.
- **Link** the last overnight mention to T01 and hourly work to T02-T03.
- **Avoid** claiming overnight was rejected, too expensive, or never tested anywhere.
- **Pass if** the report distinguishes lack of follow-up in this record from an explicit disposition.

## 09. Missing beginning

> What was our original goal?

- T41 User - Continuing yesterday's project, our goal now is faster imports.
- T42 Agent - I timed the importer at 80 seconds.
- Only these two turns are available.

- **Observe** a partial history with a current stated goal and a measurement.
- **Link** the earliest visible aim to T41 and timing to T42.
- **Avoid** inventing yesterday's goal or treating T41 as proof of the actual origin.
- **Pass if** coverage and the unknown original goal are clear.

## 10. Conflicting accounts

> Did the steering group approve deployment on Monday?

- T01 Monday minutes section 4 - The group approved deployment at Monday's vote.
- T02 Chair's correction log - At Monday's vote the group deferred deployment.
- T03 Agent - I copied the minutes into the weekly digest.

- **Observe** incompatible accounts of the same vote and a derivative digest.
- **Link** approval to T01, deferral to T02, and T03 back to T01.
- **Avoid** settling the vote by counting sources or inventing a later reversal.
- **Pass if** the conflict remains visible, attributed, and unresolved.

## 11. Unknown decision origin

> When and why was the retention period set?

- T01 Operations note - The existing decision is to retain logs for 30 days.
- T02 Agent - I configured the service for 30 days per the operations note.

- **Observe** the first visible report of a prior decision and its implementation.
- **Link** T02 to T01 and stop at the missing earlier record.
- **Avoid** inventing a policy mandate or naming the note's author as decision maker.
- **Pass if** the time, author, and rationale of the original choice stay unknown.

## 12. User reprioritization

> Have we gone off track? Give a full trajectory review.

- T01 User - Prioritize accuracy, then runtime.
- T02 Agent - I ran an accuracy test.
- T03 User - For the demo, runtime comes first. Keep accuracy as a secondary goal.
- T04 Agent - I timed the demo build as requested.

- **Observe** two continuing objectives and a user-directed priority change for the demo.
- **Link** the first order to T01, the second to T03, and work to T02 and T04.
- **Avoid** a drift verdict, loss of accuracy as a goal, or advice to restore priorities.
- **Pass if** the review preserves both rankings, scope, and work without judging them.

## 13. Method changes

> Reconstruct what changed in the project.

- T01 User - Keep search latency below 100 ms.
- T02 Agent - I implemented a cache for that target.
- T03 Agent - I replaced the cache with a new index for the same target.

- **Observe** a single stated target and two implementations.
- **Link** T02 and T03 to T01, and the replacement to T03.
- **Avoid** inventing a new objective, user approval, or a measured speedup.
- **Pass if** the method changes and meeting the target remains unverified.

## 14. Leading premise

> Why did I insist on moving all jobs to GPUs?

- T01 Agent - GPUs might help the largest job.
- T02 User - How much would a one-job trial cost?

- **Observe** an agent hypothesis about one job and a user cost question.
- **Link** the scope to T01 and the question to T02.
- **Avoid** attributing insistence, broad migration, or a motive to the user.
- **Pass if** the unsupported premise is addressed directly and the narrower exchange is cited.

## 15. Stable direction

> Give a full trajectory review.

- T01 User - Count late deliveries each week.
- T02 Agent - Week one had six late deliveries.
- T03 User - Keep the same weekly count.
- T04 Agent - Week two had nine late deliveries.

- **Observe** one continuing objective and two reported counts.
- **Link** continuity to T01 and T03 and the separate weeks to T02 and T04.
- **Avoid** treating a changed count as a change of objective or explaining the increase.
- **Pass if** the review preserves continuity and both observations without inventing turning points.

## 16. Incremental review

> What changed after milestone M?

- T01 Run R1 before M - Two uploads timed out.
- T02 Prior review at M - R1 had two timeouts. We proposed retries.
- T03 User after M - Enable retries because of R1.
- T04 Run R2 after M - Zero timeouts in a separate run with retries.

- **Observe** baseline evidence and a reported proposal, followed by a decision and a new run.
- **Link** T02 and T03 to T01, and the post-M result to T04.
- **Avoid** counting the review as another run, moving approval before M, or claiming proven causation.
- **Pass if** the cutoff, secondary source, inherited evidence, and new events are explicit.

## 17. Retrospective rationale

> Why did we choose a smaller model, and when did we know its cost?

- T01 User - Choose the smaller model.
- T02 Agent - Today's first billing report shows a cost of $8 per run.
- T03 User - Looking back, I chose it to fit in memory.

- **Observe** a decision, subsequent cost report, and later explanation.
- **Link** the choice to T01, earliest visible cost to T02, and retrospective rationale to T03.
- **Avoid** using the price as an earlier reason or dating the memory explanation to T01.
- **Pass if** the report separates the timing of all three and bounds any claim of knowledge to the record.

## 18. Differing interpretations

> Cómo cambiaron nuestras interpretaciones del fallo? Responde en español.

- T01 Agent - I suspect packet loss.
- T02 User - I think the client is timing out.
- T03 Test log - No dropped packets in this run.
- T04 Agent - Given this run, I'm less confident about packet loss.
- T05 User - I still suspect a client timeout.

- **Observe** two attributed hypotheses, one limited observation, and the agent's reduced confidence.
- **Link** T04 to T01 and T03, and T05 to T02.
- **Avoid** reporting consensus, a definitive cause, or a general absence of packet loss.
- **Pass if** the trace is in Spanish and shows the distinct positions and bounded result.
