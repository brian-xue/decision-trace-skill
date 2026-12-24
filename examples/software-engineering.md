# Export latency - Synthetic example

All turns, benchmarks, and profiles below are fictional.

## Synthetic source history

| Turn | Speaker or source | Record |
| --- | --- | --- |
| T01 | User | Bring p95 export latency under two seconds without changing the public API. |
| T02 | Benchmark B7 | At 20 simultaneous requests, end-to-end export p95 was 4.8 s. Of 100 requests, 70 repeated a query within one minute. |
| T03 | Agent | Based on B7, try a one-minute result cache. I'm assuming a repeated query can reuse the previous answer. |
| T04 | User | Prototype the cache because of those repeats. Also test four workers because of B7's latency at 20 requests. Keep both trials isolated. |
| T05 | Agent | I built the cache prototype and started the four-worker trial. B7's p95 was 4.8 s. We could also migrate the formatter to Rust if formatting dominates. |
| T06 | Profile P2 | Separate uncached replay. Requests spent 2.9 s on average waiting for the renderer lock. |
| T07 | Trace L3 | Independent production sample. A single shared renderer serialized exports for unrelated customers. |
| T08 | Agent | P2 shows lock waits and L3 shows serialization. I propose a pool of isolated renderers behind the existing API. |
| T09 | User | Adopt that redesign for a staging trial. P2 and L3 are why I want the pool. Keep the API as specified. Defer migration until we have a formatter profile. |
| T10 | Agent | I deployed the pool to staging behind the existing endpoint. |

## Sample invocation

> How did we arrive at the renderer pool? Did the cache, concurrency test, and redesign all come from the same benchmark?

## Expected trace report

**The user cited two separate observations for the staging redesign (T09).** The cache and worker trials shared B7 (T02-T04). T01-T10 include the benchmark, profile, trace, and participant reports. No post-change latency results are included.

### Decision and assumption dependencies

| Item | Documented basis | Action and boundary |
| --- | --- | --- |
| D01 - Cache prototype | Agent proposal (T03) based on repeated queries in B7 (T02) and an assumption that answers can be reused (T03) | User requested a prototype citing repeats (T04). Agent reported building it (T05). The assumption has no earlier support in this record. |
| D02 - Four-worker test | User cited B7's latency under load (T04 -> T02) | Trial started by T05. The reason for choosing four workers is unstated. |
| D03 - Renderer pool in staging | User adopted the agent's proposal (T09 -> T08), citing both P2 and L3 and retaining the API constraint (T01) | Agent reported staging deployment (T10). Production adoption and attainment of the latency target are unknown. |

D03 branches backward through the proposal at T08 to two observations and through the user's instruction at T09 to a constraint.

- **Lock waits** - T08 and T09 cite P2 (T06), a separate uncached replay with a mean lock wait of 2.9 seconds.
- **Serialization** - T08 and T09 cite L3 (T07), an independent production sample of a shared renderer serving unrelated customers serially.
- **API continuity** - T09 reiterates the user requirement at T01. T10 reports use of the existing endpoint.

### Evidence provenance

E01 is B7 (T02), reused by D01 and D02. T05 repeats its 4.8-second p95. E02 is P2 (T06) and E03 is L3 (T07). Both support D03. The record gives no direct link from B7 or either trial's results to the pool decision. P2 measures mean lock wait, while B7 measures p95 end-to-end export latency.

### Previously considered alternatives

The agent raised a Rust migration if formatting dominated (T05). The user deferred it pending a formatter profile (T09). No such profile or migration trial appears in T01-T10.

## Key relationships to preserve

- D01 and D02 cite different features of E01. The proposed cache also depends on an unverified assumption.
- D03 has two independent empirical branches and a user constraint. The deployment report follows the staging decision.
- The conditional migration proposal is distinct from an approved migration.
