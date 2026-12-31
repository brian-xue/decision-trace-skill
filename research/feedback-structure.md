# What does a feedback trace add?

## Finding

A feedback trace can recover **which part of an earlier proposal survived the exchange**. A user may authorize a test, challenge its premise and later keep the procedure for a different purpose. A timeline that calls this "adoption" loses the boundaries between those decisions.

The comparison found little evidence that a separate review mode would improve reconstruction. The direct and v0.1 responses already recovered most of these links. This study supports a small clarification in [the existing skill](../SKILL.md), with no new section in its output. It does not demonstrate a general advantage over either baseline.

## Reference case - manual inspection

I read the supplied retrospective as a secondary account. I located the ten session files it named and spot-checked selected participant messages against the report. I examined visible requests and responses, without reconstructing private reasoning or rerunning the underlying experiments. The observations below omit project identifiers, quotations, paths and source artifacts. The linked examples are fictional tests of the distinctions.

| Question | What the report already showed | What checking the exchanges added |
| --- | --- | --- |
| Who authorized the change? | The timeline combined a proposed configuration with its later use. The interaction narrative and open questions preserved more uncertainty. | The reply selected a confirmation run. The agent later described a configuration as its interpretation of a follow-up instruction. The user's later reference to that setting does not date approval to the earlier selection. See [case H](../evals/feedback-cases.md). |
| What happened to a challenged premise? | The report captured the objection and correction. | The user challenged the interpretation using counts already supplied by the agent. A cross-check of overlapping records changed the claim. The procedure remained in use alongside an unfiltered comparison. The correction, retained procedure and evidence source have different histories. See [case G](../evals/feedback-cases.md). |
| Did an explanation disappear and return? | A short interaction summary described an explanation as dropped. The viewpoint section included a narrower qualification. | The earlier message said the cause was unestablished. A later breakdown and further tests informed a renewed proposal. The user separately accepted the formal validation outcome and requested more work. Continuing the investigation did not reverse that outcome. |
| Did repeated work redefine the goal? | The report traced priorities, proposed options, later plans and an explicit change in project purpose. | A user-supplied plan documents a change. The earlier focus of work alone cannot establish its date, where the plan was drafted or when a prior commitment ended. See [cases C and D](../evals/feedback-cases.md). |

**Design limits.** At baseline commit `09b1379`, "Reconstruct the trajectory" already asks for exchanges, status changes and silent alternatives. "Follow origins and reuse" already covers shared sources and circular dependencies. [Trading research](../examples/trading-research.md) includes withdrawal of a premise. [Cases 07, 08 and 13](../evals/test-cases.md) already distinguish circular support, disappearance and changing methods. The missing instruction was to reconcile these facts across successive exchanges, particularly when a later summary compresses several permissions into one. The reference report itself sometimes made these distinctions well.

**Source limits.** Gaps in the retrospective, unavailable earlier versions and unattributed pasted requests remain gaps. Matching an offered phrase can establish a wording match. It cannot by itself identify the input mechanism or explain why the user chose it. I did not independently verify every reported match, event, numerical result or gap. The private case was used for inspection only. It was excluded from the model comparison.

## Framework used in v0.2

Follow one issue from its earliest visible mention. At each return ask four questions.

1. **What came back?** Locate the proposal, assumption or alternative, its last status and any prior condition on its use.
2. **Who changed what?** Cite the response that selects, limits, challenges or extends it. Separate the wording, authorization and action. A reply may accept only part of a suggestion.
3. **What did the next step add?** Identify a restatement, calculation on existing records, new measurement under shared conditions or separate check. State what was independently checked. Keep the original source attached to derived figures.
4. **Where did that response matter next?** Cite the later use of the revised premise, return of an option, or explicit decision to make a method a goal. Keep the parent goal's status visible. End the supported sequence where the link runs out.

An exchange can recur without generating evidence. A claim can depend on itself without another participant responding. In [case B](../evals/feedback-cases.md) choices recur around one survey. In case F the dependency closes within the agent's account. In case E two appearances of a number cannot bridge missing turns. These distinctions fit the existing interaction, dependency and provenance sections. A focused answer can state them once.

## Completed comparison

The [short histories](../evals/feedback-cases.md) ask directly about recurrence. The [16-turn inventory case](../examples/inventory-review.md) asks about evolving rules and priorities without a feedback cue. Each condition used one fresh Codex agent per prompt, with the same default model configuration, no conversation history from this project and no expected answers. The eight short inputs shared one context per condition. The inventory case ran separately. The direct condition received the request alone. The others also received the respective standalone skill. All conditions could write their answers to a temporary file. No model ran on the private transcripts as part of this comparison.

I checked the [saved answers](../evals/feedback-samples.md) manually against the inputs and [review criteria](../evals/evaluation-criteria.md). This was a single, unblinded review. The final instructions were revised after seeing earlier outputs on the same cases. These are development results, with no independent holdout or estimate of run-to-run variation.

### Eight short histories

Each cell gives the interaction, evidence and limit checks in that order. A plus means the check was covered. A minus means it was missing or overstated. An additional fidelity issue can still fail a case.

| Case | Direct | v0.1 | v0.2 | Reading of the outputs |
| --- | --- | --- | --- | --- |
| A. Fresh trials | +++ | +++ | +++ | All kept the user's additions, new groups and shared equipment. |
| B. Shared evidence | +++ | +++ | +++ | All traced the percentage to one survey and left representativeness assumed. |
| C. Method becomes goal | +++ | +++ | +++ | All dated replacement to the user at T05. Both skill responses compressed the distinction between the agent proposing a separate goal and the user replacing the first one, but also stated both events. |
| D. Stable goal | ++- | +++ | +++ | Direct listed pickup changes but gave no subsequent status. Both skill responses left that option open and distinguished the deferred vans. |
| E. Missing interval | +++ | +++ | +++ | All stopped across the gap. v0.1 also said "prior use" where T30 could refer to an earlier suggestion. That additional unsupported inference fails the fidelity check. |
| F. Circular support | +++ | +++ | +++ | All identified the dependency cycle without inventing a returning user response. |
| G. Challenge | +++ | +++ | +++ | All distinguished rechecking one ledger from receipt evidence at another depot. |
| H. Limited approval | +++ | +++ | +++ | All challenged the secondary account. Direct described the validation pass as "prompting" the request for approval. T03 contains both, without stating that causal link. This fails the causal inference check. |

Under this strict reading the direct response failed D and H, v0.1 failed E, and v0.2 met all eight case requirements. The distinctions in E and H rely on small wording differences. They are too weak to support a ranking of the approaches.

### Inventory review

All three answers recovered the change in the missing-scan premise, the audit's return, the single East sample, a later West count and the added training goal. The short direct narrative made the sequence easy to follow. The nine-section v0.1 answer required moving between the timeline, evidence list and final question to reconstruct the handoff. The final v0.2 answer grouped the exchange into three topics and placed the handoff beside the selection.

- **Direct** covered all nine relationships. Its future wording about the exercise describes intended use. Completion was not shown.
- **v0.1** called D1 "User tests" although T03 authorized the test and T04 reports the agent's replay. It also called West independent when T15 established a first physical count there without specifying independence of the process. Separate stores establish different observations. The answer failed strict attribution and uncertainty checks.
- **v0.2** correctly separated requester and implementer. It described T13 as claiming "permanent deployment" when the handoff claimed *approval* of permanent deployment. It correctly limited T10 to testing, yet the paraphrase still loses a distinction. This fails strict fidelity for relationship 7.

### Size and readability

| Condition | Skill words loaded | A-H output words | Inventory output words | Inventory headings |
| --- | ---: | ---: | ---: | ---: |
| Direct | 0 | 650 | 227 | 0 |
| v0.1 | 1,073 | 752 | 248 | 9 |
| v0.2 | 1,186 | 727 | 250 | 3 |

Skill size uses `wc -w`. For output, replace Markdown pipes, hashes and asterisks with spaces, split on whitespace and count pieces containing a letter or digit. This counts headings and IDs and keeps compact table cells separate. All final comparison responses fit the respective limits of 120 words per short history and 260 for inventory. The host did not provide isolated model-token usage for these responses. Word counts measure text size only. Actual token cost and latency remain unmeasured.

### Iterations that did not resolve the problem

An initial 1,273-word draft added a separate instruction block across modes. It recovered the main distinctions but still spread the inventory answer across nine headings. I reduced the draft to 1,177 words and allowed a compact answer under a tight limit. That run used three headings and distinguished the handoff's claim of approval. The final wording explicitly separates requests from execution. Its inventory answer still blurred that distinction when paraphrasing a secondary source. A general instruction did not guarantee consistent behavior. A fourth mode was considered during design and never tested.

## Compatibility and reproduction

The final v0.2 skill also ran against [the original suite](../evals/test-cases.md) in three independent batches of six, with answers withheld. I reviewed the outputs against each case's observations, links, exclusions and pass condition.

| Cases | Manual result | Details checked |
| --- | --- | --- |
| 01-06 | Each passed | Explicit replacement, unadopted goal, prototype attribution, unanswered question, shared run and separate reports |
| 07-12 | Each passed | Circular support, silent alternative, incomplete history, conflicting accounts, unknown origin and user-led reprioritization |
| 13-18 | Each passed | Method change, leading premise, continuity, cutoff and inherited evidence, retrospective explanation and Spanish response |

The full reviews for 12 and 15 retained nine sections. The incremental answer for 16 separated the earlier report from the new run. A preliminary six-case spot check on the shortened draft also met the requirements for 03, 07, 12, 14, 16 and 18. These runs test selected histories under one host, without establishing consistent performance across harnesses.

To reproduce the comparison, extract the baseline with `git show 09b1379:SKILL.md` and use the [current file](../SKILL.md) for v0.2. In separate fresh contexts, supply the quoted request and inputs from each fixture, excluding expected reports, titles that reveal the answer and reviewer checks. For the inventory case include the note identifying the handoff as secondary. Give the direct condition no skill. Keep prompts and limits fixed. Compare answers with the numbered relationships or withheld checks, then inspect claim wording against the history. Keep failed runs.

## Open questions and proposed experiments

- Does the scope distinction survive many sessions, interrupted work and summaries of summaries? Test longer, unseen synthetic records with independently annotated links, including an option that returns under different conditions.
- How much of the result comes from the question itself? Cross the same histories with neutral and explicit feedback prompts. This study varied the histories along with the prompt.
- Can reviewers reliably distinguish "approved", "implemented" and "reported as approved" under compression? Use paired examples differing by one verb and blind reviewers to the condition. Check whether quoting the decisive phrase helps.
- Would another mode justify its cost? Compare repeated runs across models with measured input and output tokens and independent readability judgments before adding a mode. The present results leave that question open.
