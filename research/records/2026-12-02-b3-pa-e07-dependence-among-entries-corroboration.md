---
id: 2026-12-02-b3-pa-e07-dependence-among-entries-corroboration
kind: obligation
version: 1.0.0
state: open
author: Book III preparation (with B3-A09 and B3-A10 returns)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-b3-pa-e07-dependence-among-entries-corroboration.md'
books: [III, I]
concepts: [corroboration, dependence, provenance, support, reliability, withdrawal, cross-book]
relations:
- {depends_on: 2026-12-02-b3-pa-e01-acts-inquiry-their-classes}
migrated: true
---

# Corroboration, copies, shared witnesses and downstream conclusions

How should withdrawal, correction or objection affect another entry when it shares an observation occasion, copies content, follows by inference, or independently corroborates the same proposition? The [original dependence question](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A01/preparation/Questions.md#pa-e07) calls for these relationships and alternative revision policies to be explicit. Equal content establishes neither common occurrence nor evidential independence.

A useful discriminator has `b` inferred from `a` and a law, while `c` independently supports what `b` asserts. Withdrawing `a` should remove that derivation of `b` unless other support survives; `c` can still determine the shared target. Without `c`, the field can reopen. The dependence structure and policy license these different effects.

## Witness alignment, provenance and reliability

[A10's reviewed record mathematics](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A10/REVIEW.md) separates shared witnesses from source provenance. Disjoint record-name supports suffice for joining independently projected clauses, but are not necessary: compatible shared witnesses can work. The stronger issue is amalgamation on overlap. `globalIds_iff_difunctional` characterizes exact equality-of-ID representations. `SatAligned` requires positive equalities; a missing edge is not an inequality.

Occurrence alignment, observation-process provenance and reliability/fault policy are different supply. Under an at-most-one-fault policy, two distinct reporting processes can settle a fact when a report and its copy cannot. This is not a probabilistic independence theorem, and matching statements do not establish that the processes are distinct.

Persistent justifications permit alternative support that a simple dependence filter loses. Supplied rules activate conclusions inductively. Their semantic soundness relative to world predicates is not proved; minimal consistent labels, nogoods and an ATMS update algorithm remain absent. Generic N-r2 supports already distinguish premise identity from content. The extension concerns persistent derivation and editing, observation-grounded justification, reliability and usable revision interfaces, rather than inventing support identity from scratch.

## Weighted evidence and copied reports

[A09's finite support theorem](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A09/REVIEW.md) applies to arbitrary nonnegative weights: positive-weight support follows the relational filter. It does not supply the dependence model that licenses repeated likelihood multiplication. Two accounts with the same support can yield different quantitative conclusions.

The review's analytical example uses a fair binary prior and a report correct with probability `9/10` under each hypothesis. One positive report gives posterior `9/10`; two conditionally independent positive reports give `81/82`; a copied second entry leaves `9/10`. All retain both hypotheses in support. These numbers follow from the supplied reliability and dependence assumptions; they are not additional Lean results or evidence that equal content is independent.

## Retention for later revision

A posterior alone or a bare compatible family can omit the source structure needed for withdrawal and correction. Adequacy depends on the future operations promised by the retained account. Token-parametric supports and persistent justifications are resources for that question, not a completed probabilistic provenance theory.

The remaining work connects source, copy and inference dependencies with re-derivation after edits, sound linking laws, alternative supports and compositions of correction and objection. Its foundations may be inquiry-generic. [Withdrawal](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-e02-withdrawal.md), [overlapping reports](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-d04-overlapping-partial-reports-compatibility.md) and [sufficient records](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-d07-sufficient-records-summaries-growth.md) retain the related questions. Current results are partial and provisional.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-e07-dependence-among-entries-corroboration.md), where it was `obligation`, status `open`.
Aliases: `BookIII:PA-E07`.

Sources recorded there:
- Book III preparation OPPORTUNITIES_AND_OBLIGATIONS.md, SHA-256 7cfe5b1c…100a, PA-E07; COMMISSIONS/B3-A01/preparation/Questions.md#pa-e07
- B3-A10 return 166b6d6fe010d55a2608a99d45c5cd3b2bdd877b, COMMISSIONS/B3-A10/histories; COMMISSIONS/B3-A10/REVIEW.md
- B3-A09 return 8546faa9be8b9f79b3d6de5fb8cf73017e8df4bd, COMMISSIONS/B3-A09/inquiry; COMMISSIONS/B3-A09/REVIEW.md

*Migration note:* Version 1.0.0: its current account reflects B3-A09/A10 work over N-r2 (= 1.0.0).
