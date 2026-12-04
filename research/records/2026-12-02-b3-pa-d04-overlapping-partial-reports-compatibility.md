---
id: 2026-12-02-b3-pa-d04-overlapping-partial-reports-compatibility
kind: obligation
version: 1.0.0
state: open
author: Book III preparation (with the B3-A09 return)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-b3-pa-d04-overlapping-partial-reports-compatibility.md'
books: [III]
concepts: [reports, compatibility, filtering, partition, records]
relations:
- {depends_on: 2026-12-02-b3-pa-d01-answer-partition-observation-partition}
migrated: true
---

# Overlapping and partial reports: compatibility (Book III PA-D04)

A source may issue the same report in several situations, different reports in one situation, or no report. What restriction does admission then place on the case family under that source's policy? Compatibility relations need not be observation partitions, and absence of a report need not assert absence of the condition.

If `r` is compatible with cases 1 and 2 and `r′` with 2 and 3, their supports overlap: admitting `r′` does not exclude `r`. If their nonempty supports are disjoint but leave a third case uncovered, pairwise exclusion is sound while a partition of the entire family is still missing. Totality and unique reporting are distinct premises behind the partition comparison.

## Compatibility and weighted filtering

A09 proves that on a finite carrier, the support of a sum-product recursion with arbitrary nonnegative initial, transition and observation weights equals A06's relational filter built from nonzero-weight relations. It does not make report labels a partition: a case may support multiple reports, and a report multiple cases. Strictly positive likelihood preserves prior support in the observation update; prediction can change it. These are provisional results on N-r2. [Weighted and relational filtering](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A09/REVIEW.md)

Those positive-weight relations are the ones supplied by the model, not automatically every physical possibility. A probability interpretation needs normalization, a coherent statistical law and the dependence assumptions licensing multiplication. Zero total weight matches inconsistency and cannot form a posterior. Continuous densities require another support account: probability-zero singletons are not thereby excluded cases. The zero/∞ cost construction also recovers relational filtering, while retaining different additional information.

## The fuller report question

Still open are a unified compatibility/admission account and its partition criterion; set-valued addresses; partial records distinguishing undefined from empty; a recording-error model with its floor; a map from records to what they establish that represents missing evidence; and interpretations depending on the account state when a report was made. Disjointness alone may support pairwise exclusion without complete coverage.

Shared occurrence names add another issue: constraints on common assignments need to be intersected before projecting to histories. The preparation's `sat_append_of_disjoint` and `Switch.witness_scope` expose the difference. Source policy, shared witnesses and correction belong beside the compatibility relation. Copying a report can preserve support information while invalidating likelihood multiplication based on independent observations. [Dependence](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-e07-dependence-among-entries-corroboration.md) · [Revision and justification](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A10/REVIEW.md)

Historical references: Whole-condition questions: P3c; Later Book Obligations: OM-01; Formal obligations: OM.1; Foundation Register §4: OM.1; Gen 9 coverage row (repealed): B1-R01; 34-parent reconciliation: E-G3-L, E-G3-fx; Child residual: G3-0121, G3-0227, G3-0463, G3-0584

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-d04-overlapping-partial-reports-compatibility.md), where it was `obligation`, status `open`.
Aliases: `BookIII:PA-D04`.

Sources recorded there:
- Book III pre-Phase-A OPPORTUNITIES_AND_OBLIGATIONS.md (sha256 7cfe5b1c…100a; supplied by the Owner, CL04_Register_Sources.zip, 2026-12-02), entry PA-D04
- B3-A09 return 8546faa9be8b9f79b3d6de5fb8cf73017e8df4bd (provisional, N-r2); COMMISSIONS/B3-A09/REVIEW.md

*Migration note:* Version 1.0.0: its current account reflects B3-A06/A09 work over N-r2 (= 1.0.0).
