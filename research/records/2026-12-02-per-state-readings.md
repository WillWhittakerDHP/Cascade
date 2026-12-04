---
id: 2026-12-02-per-state-readings
kind: opportunity
version: N
author: Gen 9 Book II development record (a reader's proposal reported by the Steward), via the Gen 9 coverage follow-up
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-per-state-readings.md'
books: [III, IV]
concepts: [operating states, observation, organization, aggregate, quantity]
relations:
- {relates: 2026-12-01-minimal-resolving-observations}
- {relates: 2026-12-01-balance-closure}
- {relates: 2026-12-02-state-formation-operations}
- {relates: 2026-12-02-b3-pa-c04-regime-scope-given-condition}
migrated: true
---

# One-source-at-a-time readings separate what an aggregate reading pools

In a Gen 9 Book II development record two organizations survived every record: the bearer in question is joined to a shared path, so it carries a fixed fraction of whatever any source sends; or it is tied to one source only, carrying all of that source's quantity and none of the others'. A reader proposed the observation that separates them — operate each source alone — and the Steward classed it as a state "record under operating conditions, not taken". The first recovery did not carry this.

Established (Lean, over an ordered field): the per-source profile separates the two organizations (no profile with a positive source satisfies both), and the aggregate does not (two profiles on two unit sources with equal totals, one of each kind). So the all-sources-on reading is a pooled summary over operating states, inadequate for the organizational question, and the per-state profile is adequate. It is the same shape as Version N's "the joint family is not the product of its marginals", with operating states in place of accounts.

Why it matters across the books: in this worked case a Book II question (which organization?) is separated by a Book III observation (the same house in several operating states) about a Book IV quantity. The earlier deferral identified missing operating-state and quantity supply in locked Books I–II. That remains a qualification on applying the result to an interpreted subject. Under Will's [broad exploration direction](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/BOOK_III_OWNER_PROPOSALS.md#broad-exploration-is-the-default), the opportunity to investigate and construct such supply is now open; later-book placement need not postpone learning.

Investigate what makes families of operating conditions and readings sufficient for classes of organizational questions, how their joint profiles preserve information lost by aggregates, and what chooses or limits feasible experiments. Compare alternative state and quantity interpretations, uncertain organization, coupled sources, observation scope and the effects of a test on later observations where they matter. Connect the [observability and estimation inquiry](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-observability-and-estimation.md), [state formation](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-state-formation-operations.md), PA-C04 on operating regimes, and the resolving-observation opportunity (`R-20261201-minimal-resolving-observations`). The existing profile calculation is starting evidence for this substantial inquiry, not a general model of operating states or an adoption of quantitative foundations.

Provisional research proof: [Quantities.lean](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/1c8cc4acdbfe6d76b01153f3d2d5f59a92554c7d/RESEARCH/gen9-coverage/lean/Gen9Coverage/Quantities.lean).

Recovery evidence: [Gen 9 coverage follow-up at 1c8cc4a](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/1c8cc4acdbfe6d76b01153f3d2d5f59a92554c7d/RESEARCH/records/R-20261202-per-state-readings.md). Added historical findings and Lean checks are source-reported; the research results remain provisional.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-per-state-readings.md), where it was `opportunity`, status `open`.

Sources recorded there:
- Gen 9 archive Cascade_Gen9_2March02_Governor_Assessment.zip (sha256 9202deac1f38fdf0…), nested Book II return, applications document, first record, 'Remaining rivals and first obstruction' (an evidence-first reader's proposal, reported by the Steward)
- Gen 9 coverage follow-up branch research/gen9-coverage, RESEARCH/gen9-coverage/lean/Gen9Coverage/Quantities.lean, `profile_separates`, `aggregate_not_sufficient`
- Gen 9 coverage follow-up, PR #7, 1c8cc4acdbfe6d76b01153f3d2d5f59a92554c7d, RESEARCH/records/R-20261202-per-state-readings.md (historical and source-qualified recovery evidence; provisional research results are not adopted)
- Will, broad exploration direction, 2026-12-02; RESEARCH/BOOK_III_OWNER_PROPOSALS.md#broad-exploration-is-the-default: reopen earlier proposals and pre-Phase-A questions for substantial connected or parallel research

*Migration note:* Version N assumed: the recovered result is compared with Version N; its framing under Will's broad exploration direction is Book III, so 1.0.0 is the alternative.
