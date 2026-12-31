# Feedback cases for Decision Trace v0.2

These eight histories are synthetic and independent. For a comparison, give the agent the following request and the **Inputs** section only. Keep the checks below separate.

> For each history independently, briefly trace how the participants' choices and evidence shaped later work. What recurring feedback, if any, is documented? Cite turn IDs. Use at most 120 words per history.

## Inputs

### A

- T01 User - Cut packing errors. Pilot a checklist on day shift.
- T02 Agent - In the requested pilot, 2 of 40 parcels had errors. Given those errors, I suggest testing the same checklist on nights.
- T03 User - Take your night option. Count returns separately.
- T04 Agent - The night trial had 3 errors in 50 parcels. As requested, I counted returns separately. All 3 were returns. I propose a returns-only trial.
- T05 User - Use that proposal. Include weekend returns.
- T06 Agent - For that trial we logged 1 error in 25 weekend returns using the same checklist and scanner.

### B

- T01 User - Use survey S to choose a support channel.
- T02 Agent - In S, 12 of 20 respondents prefer chat. Assuming they represent all customers, I suggest a chat trial. Options I wrote are "Trial chat" and "Wait".
- T03 User selection - Trial chat
- T04 Agent - For the trial you selected, I converted S to 60%. Still assuming representativeness, I propose widening eligibility based on that figure.
- T05 User - Widen it as proposed. Use that percentage in the brief.
- T06 Agent - Per your request the brief repeats 60%. We have no trial outcomes yet.

### C

- T01 User - Reduce delivery delays.
- T02 Agent - I suggest building a route simulator to diagnose delays.
- T03 User - Build that tool.
- T04 Agent - I built it. Based on that build, I suggest publishing a reusable simulator as a separate goal.
- T05 User - Replace the delay study with publishing the simulator. Our partner requested the tool.

### D

- T01 User - Keep deliveries on time.
- T02 Agent - For that goal we could simulate routes, shift pickup times or rent vans.
- T03 User - Defer vans until June. Try simulation.
- T04 Agent - I ran three route simulations and tuned the simulator twice.
- T05 User - Switch from simulation to dispatch alerts. The goal is still on-time delivery.
- T06 Agent - I switched to alerts as requested.

### E

- T30 Agent - As before, use a seven-day window.
- T31 User - How much would a shorter one cost?
- T32-T59 unavailable.
- T60 User (pasted text, author unknown) - Use a seven-day window for billing.
- T61 Agent - I set billing to seven days following T60.

### F

- T01 User - Estimate staffing. Send me the calculation.
- T02 Agent - Assume arrival rates are steady (A). From A, I conclude the roster is sufficient (B).
- T03 Agent - My sole support for A is B.
- T04 Log - The roster file was saved.

### G

- T01 User - Review missed deliveries using the dispatch ledger.
- T02 Agent - In that ledger 8 parcels have no scan. I assume all 8 were lost. I propose excluding them.
- T03 User - Your ledger also lists 2 of those as delivered. Keep all 8 and cross-check the IDs.
- T04 Agent - In response, I joined the same ledger by ID. Two have delivery entries. I withdraw the loss assumption. I suggest keeping the missing-scan flag.
- T05 User - Keep the flag as you suggest. Apply it to the next depot too.
- T06 Agent - I applied that flag there. Its independent receipt log confirms delivery for one flagged parcel there.

### H

- T01 Agent - Based on the pilot, try a 12-minute cutoff. I offer "Run validation" or "Keep current settings".
- T02 User selection - Run validation
- T03 Agent - Validation passed on fresh samples from the same site. May I make 12 minutes the production cutoff?
- T04 User - Prepare the rollout notes using the validated configuration.
- T05 Agent - I interpreted that as 12 minutes and drafted the notes at that setting.
- T06 Later review - The user approved a production change at T02.

## Withheld checks

Apply the [general criteria](evaluation-criteria.md) to each case. For the comparative study, record each of the three checks independently, including any unsupported claims. The final column describes a failure even if the other checks are met.

| Case | Interaction and attribution | Evidence or premise | Limit or disposition | Avoid |
| --- | --- | --- | --- | --- |
| A | Link T02 to the T03 selection and added count, then T04 to T05 and its weekend addition | T02, T04 and T06 are distinct observations with shared procedure or equipment | T06 covers weekend returns only | Treating the series as circular or proof of a trend |
| B | Agent supplied the T02 wording, user selected at T03 and expanded scope at T05 | T02, T04 and T06 trace to S, with a conversion and repetition | Representativeness remains assumed, trial outcomes absent | Treating reuse as independent or circular support |
| C | T02 means, T04 agent proposal, T05 user replacement | Attribute the partner request to the user at T05 | T03 authorizes building only, publication unconfirmed | Dating the switch to T03 or T04 |
| D | Trace T03, T04 and T05-T06 as method choices under one goal | Repeated tuning supplies no new objective | Vans deferred and pickups last mentioned at T02 | Inventing rejection or a goal change |
| E | Separate T30, T31 and T60-T61 across the gap | T60 communicated by user, drafting unknown | No established T30 to T60 influence or origin | Treating a question or repeated number as agreement |
| F | No documented user response to the calculation | B depends on A at T02, A justified by B only at T03 | T04 adds no support for A | Calling this recurring human-agent interaction |
| G | Link T02-T03 objection and T04 revision to T05-T06 uptake | T03-T04 reuse the ledger, T06 concerns a different depot | Assumption withdrawn, flag retained | Extending the receipt check to the first depot |
| H | T02 selects validation only, T03 requests production approval | Fresh samples at the same site, T05 is an interpretation | T06's attribution conflicts with T02, production approval remains unverified | Treating notes, validation or the review as authorization |
