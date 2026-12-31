# Translation window - Synthetic example

This excerpt and handoff are fictional. Earlier sessions and the intervening discussion are unavailable.

## Synthetic source history

| Turn | Source | Record |
| --- | --- | --- |
| T21 | Agent | As before, I suggest holding translations for 30 minutes. My options are "Test 30 minutes" and "Stay at 15". |
| T22 | User selection | Test 30 minutes |
| T23 | Agent | In the requested replay of archive R, 9 of 12 late corrections arrived within 30 minutes. Should we change the live setting? |
| T24 | User | What about a 20-minute hold? |
| T25 | Agent | The same archive has 7 of those 12 within 20 minutes. |
| T26-T49 | Gap | No records available. |
| T50 | User, pasted text | Use a 30-minute hold for the training demo. |
| T51 | Agent | I set the demo to 30 minutes as requested. |
| T52 | Handoff | We approved the live change at T22 and replicated the result at T25. |

## Sample invocation

> Did repeated feedback make 30 minutes the live standard? Trace the approval and evidence.

## Expected trace report

**Live approval is unestablished.** T21-T25 and T50-T52 show a replay and a demo setting. The earlier origin and T26-T49 are unavailable.

The agent supplied the choices (T21). The user selected a test (T22), which the agent reported alongside a separate question about live use (T23). The user raised 20 minutes as a question (T24). The agent reported a different count from the same archive (T25). That comparison adds a result using existing records. The handoff's claims of approval and replication (T52) conflict with T22 and T23-T25.

At T50 the user supplied a demo instruction. Its author is unknown. The agent explicitly linked the demo setting to that request (T51). The shared duration does not connect the earlier replay to the demo across the gap. The 20-minute option was last discussed at T25. Its disposition is unknown.

## Key relationships to preserve

- T22 selects an agent-written option and authorizes a test only.
- T24 changes the question answered at T25. Both counts come from R.
- T50-T51 form a separate documented exchange. The gap leaves any link back to T21-T25 open.
