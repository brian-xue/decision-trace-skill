# Trading research - Synthetic example

All turns, runs, and figures below are fictional.

## Synthetic source history

| Turn | Speaker or source | Record |
| --- | --- | --- |
| T01 | User | Our goal is a practically profitable trading system after fees and slippage. |
| T02 | Agent | I propose alpha discovery as an intermediate goal. I suspect close-to-open returns predict the next session. |
| T03 | User | Adopt alpha discovery as step one. Test that signal. |
| T04 | Agent | I ran pilot P1 on the vendor file. Mean gross return was 6 basis points per trade. I assumed the file included delisted symbols. |
| T05 | Agent | Given P1, I propose making statistical significance a separate screening goal. We could use one fixed holdout or rolling windows. |
| T06 | User | Would that screen tell us anything about net returns? First check historical data quality, especially delistings. |
| T07 | Agent | I checked the vendor manifest. It says "active symbols only". I withdraw my assumption about delistings. P1 reported gross returns only. |
| T08 | User | Keep profitability as the end goal. Prioritize a validation protocol now. Use rolling windows to cover different periods. Postpone the fixed holdout until we have a longer series. |
| T09 | Agent | I drafted the rolling protocol. P1's 6 basis points are the same pilot figure. I propose a portfolio management study to examine exposure across signals. |
| T10 | User | Add portfolio management to the plan. Within it, compare dynamic position management with fixed sizing after the protocol is ready. |
| T11 | Agent | I added both sizing methods to the study outline. No sizing runs yet. |

## Sample invocation

> Reconstruct the full trajectory. When did statistical significance become our primary objective?

## Expected trace report

### 1. Scope and Source Coverage

T01-T11 include participant statements and agent reports of P1, the manifest, and planning work. The underlying run, manifest, and draft are unavailable. **The record shows a significance proposal at T05. It does not establish primary status or adoption.**

### 2. Objective Evolution

*Unknown* means the event cannot be established here. *By* marks the first report of work, which may postdate its start.

| ID | Objective | Introduced by | First proposed | Adopted | Work began | Latest status | Source |
| --- | --- | --- | --- | --- | --- | --- | --- |
| G01 | Practical profitability after fees and slippage | User | T01 | T01 | By T04 via G02 (inferred) | End goal reaffirmed | T01-T04, T08 |
| G02 | Discover alpha | Agent | T02 | T03 | By T04 | Pilot reported, later priority unclear | T02-T04, T08 |
| G03 | Screen for statistical significance | Agent | T05 | Unknown | Unknown | Proposal only | T05-T06 |
| G04 | Check historical data quality | User | T06 | T06 | By T07 | Manifest checked | T06-T07 |
| G05 | Define a validation protocol | User | T08 | T08 | By T09 | Immediate priority at T08, draft reported | T08-T09 |
| G06 | Study portfolio exposure | Agent | T09 | T10 | By T11, outline | On plan | T09-T11 |
| G07 | Compare dynamic and fixed sizing | User | T10 | T10 | By T11, outline only | Runs pending | T10-T11 |

G01 remained the stated end goal at T08. The user named G02 as the first step at T03 and G05 as the immediate priority at T08. G07 is part of G06 and was scheduled after protocol readiness (T10).

### 3. Major Decision Timeline

| ID | Time | Decision | Initiator | Stated rationale | Supporting evidence | Outcome | Source |
| --- | --- | --- | --- | --- | --- | --- | --- |
| D01 | T03 | Test the proposed signal | Agent T02, user adopted T03 | First step in alpha discovery | Prediction hypothesis only | P1 reported | T02-T04 |
| D02 | T06 | Check data coverage first | User | Delistings singled out | Assumption at T04, no check yet | Manifest reviewed | T04, T06-T07 |
| D03 | T08 | Use rolling validation | Agent offered options T05, user selected T08 | Cover different periods | No comparative run cited | Draft reported | T05, T08-T09 |
| D04 | T10 | Plan portfolio and sizing study | Agent T09, user expanded T10 | Examine exposure per agent | No sizing results cited | Outline updated | T09-T11 |

### 4. Viewpoint Evolution

The agent assumed delistings were included (T04), then withdrew that assumption after checking the manifest (T07). The user asked about net returns (T06). The agent described P1 as gross only (T07). Neither turn settles the user's view of the proposed screen.

### 5. Decision and Assumption Dependencies

- G02 proposed as an intermediate goal at T02 -> adopted through D01 at T03 -> implemented through P1 at T04. The link to G01 is inferred from "intermediate goal" and "step one" (T01-T03).
- G03 was proposed based on P1 (T05). The user selected rolling windows at T08 for coverage across periods (D03). The agent had offered that method alongside G03 at T05. No acceptance of G03 is recorded.
- G06 proposed at T09 -> adopted and extended with G07 through D04 (T10) -> outline at T11.

### 6. Human-Agent Interaction Sequences

The agent proposed a signal (T02), the user requested a test (T03), and the agent reported P1 (T04) and cited it in a new proposal (T05). The user questioned the screen's connection to net returns and requested a data check (T06). The agent added the manifest finding and repeated P1's gross basis (T07).

### 7. Evidence Provenance

| ID | Origin | Reuse or revision |
| --- | --- | --- |
| E01 | Agent's P1 report, 6 basis points gross per trade (T04) | Cited at T05, clarified at T07, repeated at T09. One run. |
| E02 | Agent's assumption about delistings (T04), earlier basis unknown | Withdrawn at T07 citing E03 |
| E03 | Vendor manifest as quoted by the agent (T07) | New information about coverage. No recalculated P1 appears. |

### 8. Previously Considered Alternatives

The agent offered a fixed holdout and rolling windows at T05. The user postponed the holdout pending a longer series and chose rolling windows for coverage at T08. Only a rolling draft is reported (T09). The user requested both sizing methods at T10. Neither had run by T11.

### 9. Unresolved Historical Questions

Was a significance screen adopted? Was P1 recalculated after the coverage check? Were fees and slippage measured?

## Key relationships to preserve

- T05 introduces a screening goal. T06 asks a question. T08 prioritizes protocol work.
- T04 and T09 refer to one pilot. The manifest at T07 bears on the data assumption.
- T10 adds a comparison within a portfolio study. T11 distinguishes planning from running it.
