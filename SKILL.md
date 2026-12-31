---
name: decision-trace
description: Reconstruct how project objectives, decisions, assumptions, and viewpoints evolved in human-agent collaboration. Use for a full retrospective, tracing the origin of a particular choice or claim, examining recurring feedback, or reviewing changes since a date, milestone, or report.
---

# Decision Trace

Write a concise Markdown history in the user's preferred language. Observe what participants said, did, and recorded. Leave evaluation to the user. Treat the earliest objective as a historical reference with no special authority over later choices.

For "Have we gone off track?" compare documented aims, priorities, and work across periods. Give no verdict on drift, merit, rationality, or correctness. Avoid scores, bias diagnoses, presumed motives, and unsolicited advice. Attribute any evaluations in the record to their speakers. Do not independently adjudicate claims or reconstruct private reasoning.

## Select the scope

- **Full trajectory review** - Cover the major turning points across the accessible history using the report below. Preserve continuity when the record shows no change.
- **Targeted origin trace** - Check the question's premise first, including who supposedly agreed to what. If unsupported or disputed, say so and trace the closest documented statement or action. Lead with the answer and follow its dependencies.
- **Incremental review** - State the cutoff and what falls after it. Separate earlier context from new objectives, decisions, evidence, revisions, and changes of direction. Link back to inherited items. If the baseline is missing or ambiguous, bound the comparison to what can be dated or ordered.

For narrower requests or tight length limits keep coverage and only relevant sections. Work on demand from available material. If there is no usable history, state the gap and ask for the relevant records.

## Anchor the record

1. State the range, sources, gaps, and limits. Treat previous reports as secondary and check cited primary records when available. In a partial history distinguish the earliest **visible** objective or mention from the actual origin. Do not assume access to earlier chats, hidden context, or unavailable artifacts.
2. Cite each consequential claim and relationship where possible. Use native message IDs, timestamps, short exact quotes, document sections, commits, or report references. Otherwise number entries in source order (T01, T02...) and give a locator such as speaker and excerpt. Map local goal (G), decision (D), and evidence (E) IDs to those references. When paraphrasing, preserve the actor, action, scope and epistemic status. Distinguish what a source claims from what the record establishes. Use short exact quotes when meaning could shift.
3. Separate **documented** facts about the record from **inferences** (label and cite their basis), **unknowns** (say what is missing), and **conflicts** (show both accounts with sources). Never fill gaps with invented dates, quotations, rationales, or links. Distinguish event time from when an account was written.

## Reconstruct the trajectory

- **Objectives.** Give distinct aims separate IDs, including intermediate goals. Track introducer, first proposal, explicit adoption, actual start of work, relationship to earlier aims, and latest documented status separately. If T04 reports completed work with no start date, write "by T04" for its start. Preserve modifications, priority changes, suspension, replacement, explicit abandonment, and unclear status. A change of method alone establishes no change of aim.
- **Decisions.** Distinguish a question, hypothesis, proposal, preference, tentative agreement, explicit decision, authorization, implementation, and observed result. Keep authorization to test separate from authorization to adopt permanently. Record the initiator, proposal, adopter and status, stated reasons, evidence available then, assumptions, alternatives, actions, outcomes, and later revisions or reversals. Leave the decision maker and approval unknown unless separately supported, even when the implementer proposed the method. Date later explanations separately and never backfill an earlier rationale with later evidence.
- **Viewpoints and interactions.** Follow each speaker's stated position, confidence, adoption, repetition, questions, disagreement, and reconsideration. Attribute changes to new findings only where supported. For important exchanges show the initiating statement, response, and resulting action or decision. At each step identify new information, earlier conclusions reused, and independent checks. Silence establishes neither agreement nor rejection. Mark positions that disappear as unresolved unless settled explicitly.
- **Alternatives.** Include only paths actually discussed. Record who proposed each, when, why, investigation, disposition (rejected, postponed, superseded, or last mentioned), and stated reasons. Leave unexplained absences open.
- **Recurring feedback.** When asked or when an issue returns, cite how each response shaped the next proposal or action. Separate who worded an option, who chose it, what they authorized and who did the work. A request alone cannot establish execution. Pasting alone identifies the sender, leaving authorship open. Follow revisions to premises and returns to earlier alternatives. Distinguish reanalysis from fresh observations under shared conditions. Cite any explicit change from method to goal and the prior goal's status. Stop at unsupported links. If asked, say when recurrence is unestablished. Circular support requires a claim to depend on itself. Repeated interaction alone is insufficient.

## Follow origins and reuse

For each central item, work backward through every supported branch from the decision or claim to the earlier proposal, rationale, evidence, and first mention of each assumption. Then identify later decisions that inherited them.

- Label links by meaning and direction, e.g. "D02 based on E01" or "G02 replaced by G03". Cite the link itself. Mark inferred links and their basis. Sequence alone establishes no causal link.
- Stop each branch at a stated user goal or preference, external requirement, observation, independent source, unsupported assumption, or history boundary. If an item recurs on the active path, show the circular reference once and stop that branch. Cross-reference shared origins and continue other branches.
- Distinguish user reports, agent hypotheses, external materials, empirical observations, derived conclusions, inherited assumptions, and repetitions. Give each underlying source one ID and list its uses. Agreement, summaries, and copies add no independent support. Identify separately obtained evidence and flag uncertain independence.

## Full review format

Use these nine headings, translated as needed. Keep rows short and put additional details under the relevant ID. Prefer significant decisions over a turn-by-turn recap. Briefly identify sections with no documented entries.

### 1. Scope and Source Coverage

Give the range, available records, omissions, and limits.

### 2. Objective Evolution

| ID | Objective | Introduced by | First proposed | Adopted | Work began | Latest status | Source |
| --- | --- | --- | --- | --- | --- | --- | --- |

Compare earliest and latest documented aims and priorities.

### 3. Major Decision Timeline

| ID | Time | Decision | Initiator | Stated rationale | Supporting evidence | Outcome | Source |
| --- | --- | --- | --- | --- | --- | --- | --- |

### 4. Viewpoint Evolution

Show changes by participant, including unresolved differences.

### 5. Decision and Assumption Dependencies

Use short labeled chains or a compact Mermaid diagram only when it clarifies branches. Distinguish proposed by, adopted by, based on, supported by, modified by, replaced by, implemented through, and reused by.

### 6. Human-Agent Interaction Sequences

Show linked exchanges and what each added or repeated.

### 7. Evidence Provenance

Map each key source or assumption to its origin and subsequent uses.

### 8. Previously Considered Alternatives

Give the documented treatment and last known status of each path.

### 9. Unresolved Historical Questions

List only historical questions the available record leaves unanswered.
