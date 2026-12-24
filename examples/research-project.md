# Reading experiment - Synthetic example

All turns, reports, and experimental results below are fictional.

## Synthetic source history

| Turn | Speaker or source | Record |
| --- | --- | --- |
| T01 | User | Our research question is whether wider line spacing improves reading speed. Use the same passage twice. |
| T02 | Agent | I expect wider spacing to be faster. I ran pilot A with standard spacing first and wide spacing second for everyone. |
| T03 | Pilot A log | Median time for the same passage was 62 s on the first reading and 63 s on the second. Six readers. |
| T04 | Review at milestone M | We were testing spacing and speed. Pilot A logged 62 s then 63 s (T03). |
| T05 | Agent | The second reading was slower than I expected from wider spacing. I now wonder whether fatigue affects the second reading. We could reverse the order for everyone. |
| T06 | User | I suspect familiarity with the passage matters. Replace the spacing question with this one. Does rereading improve comprehension? I want to separate familiarity from presentation. |
| T07 | Agent | To address that question, I propose holding spacing constant and comparing repeated and new passages with comprehension quizzes. Counterbalance which condition comes first to examine order effects. |
| T08 | User | Use that protocol. Drop the uniform reversal because it still gives everyone the same order. |
| T09 | Pilot B log | Fixed spacing and counterbalanced order. Median quiz scores were 8/10 for repeated passages and 7/10 for new passages. |
| T10 | Agent | I can report the score difference from B. I have no fatigue measure. |

## Sample invocation

> What changed after milestone M? Use the earlier review as context and trace the new question and method.

## Expected trace report

### Scope and source coverage

The update covers T05-T10. T01-T03 supply the baseline behind the secondary review at T04. The logs give summary values only. The user explicitly replaced the research question at T06.

### Objective evolution

| ID | Objective | Introduced by | First proposed | Adopted | Work began | Latest status | Source |
| --- | --- | --- | --- | --- | --- | --- | --- |
| G01 | Test whether wider spacing improves speed | User | T01 | T01 | By T02 | Replaced at T06 | T01-T04, T06 |
| G02 | Test whether rereading improves comprehension | User | T06 | T06 | By T09 for pilot work | Pilot B results reported | T06-T10 |

The earlier study varied spacing and measured time. The later study held spacing fixed and measured quiz scores for repeated and new passages (T02-T03, T07-T09).

### Decisions and interaction

- **D01, T06** - The user replaced G01 with G02 and stated an interest in separating familiarity from presentation. The agent had raised fatigue and a uniform reversal (T05). The user did not identify fatigue as the reason for the replacement.
- **D02, T07-T09** - The agent proposed a protocol for G02 with counterbalancing to examine order effects. The user adopted it and rejected uniform reversal because everyone would still share one order (T08). Pilot B documents the new method (T09).

### Viewpoints and evidence

| Source | What entered the record | Later use |
| --- | --- | --- |
| E01 - Pilot A, T03 | Six readers, median times of 62 s then 63 s, with the order specified at T02 | T04 summarizes the same log. At T05 the agent describes a result contrary to its T02 expectation and raises fatigue as a hypothesis. |
| User statement, T06 | Familiarity proposed as a possible factor | The user frames G02 around rereading. The agent proposes repeated versus new passages at T07. |
| E02 - Pilot B, T09 | Median quiz scores of 8/10 for repeated passages and 7/10 for new passages | T10 refers to that difference and reports no fatigue measure. |

The record leaves the explanation of the first pilot's times open. The two pilots measured different outcomes. No turn establishes that the user adopted the fatigue hypothesis or that the agent withdrew it.

## Key relationships to preserve

- The milestone review repeats E01. The result was available before M, while the agent's reaction appears after M.
- The user replaced G01 explicitly. The agent proposed the method for G02 and the user adopted it separately.
- The uniform reversal was explicitly rejected. The fatigue hypothesis remains unresolved.
