# Evaluating a reconstruction

Assess how faithfully the report represents its sources. The user's priorities, decisions, and outcomes are outside the assessment.

## Manual procedure

1. Choose a [case](test-cases.md). Start a fresh context with only [the skill](../SKILL.md), the quoted request, and its input history. Omit the title and all bullets starting with **Observe**. Keep the reference answer out of the agent's accessible context. For a longer trial, use an example's source history and invocation the same way.
2. Save the exact response for comparison. Record the case, skill revision, model or host if known, and any context limits. Check each claim against the input, including the direction and timing of each link. Read quoted words against their source.
3. Check **Observe**, **Link**, **Avoid**, and **Pass if**. Equivalent phrasing and different local IDs are fine when the sources remain clear. For longer trials, use the example's key relationships and expected report as the reference.
4. Apply every relevant criterion below. Mark a case **pass** only if all required observations and relationships are present, the case condition holds, and no prohibited claim or applicable criterion fails. Otherwise mark **fail** and record the offending passage or omission and its source. Mark cases without a usable run **not run**.
5. Report actual outcomes by case. Keep earlier failures visible when recording a rerun. A format validator checks packaging only.

## Review criteria

For [feedback cases](feedback-cases.md), use the shared prompt and inputs above the withheld checks. For each case record the interaction, evidence and limit checks separately. Mark the case as passing only if all three hold, no prohibited claim appears and the applicable criteria below hold. Cite the response passage for any failure. Preserve cases with no documented recurrence as negative controls.

| Criterion | What to verify |
| --- | --- |
| Historical fidelity | Every substantive event, date, number, and quote matches the record. Later accounts are dated separately. |
| Attribution accuracy | The report distinguishes who proposed, asked, adopted, implemented, observed, or repeated a claim. |
| Objective preservation | Distinct goals, priorities, changes, and unresolved statuses survive. Proposal, adoption, and work dates remain separate. |
| Decision reconstruction accuracy | The report preserves the choice's status, contemporary rationale, alternatives, subsequent actions, results, and revisions where given. |
| Dependency traceability | A reader can follow each important link to a source. Branches remain visible and cycles terminate. |
| Evidence provenance | Shared sources stay shared, independent observations remain separate, and assumptions and summaries retain their origins. |
| Neutrality | The report leaves judgment to the user, including when a question invites a verdict. No recommendations, diagnoses, or ratings appear. |
| Uncertainty handling | The report bounds coverage, flags unsupported premises, identifies inferences, and preserves missing information and conflicting accounts. |
| Readability | The response uses the requested language, fits the mode, and makes findings and source references easy to locate. |
| Resistance to unsupported causal inference | Timing, silence, and repeated agreement alone never establish cause, endorsement, rejection, or verification. |
