---
id: 2026-12-02-sa-product-meaning-every-classification
kind: finding
grade: argued
version: N
author: Second Assembly docket 15a; Version N
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-sa-product-meaning-every-classification.md'
books: [II]
concepts: [product meaning, classification, organization, perspective]
relations:
- {relates: 2026-12-02-n-obl-org-carrier}
migrated: true
---

# Product meaning for every classification with one perspective per bearer

Docket 15a asked, for every specification whose listed bearers are each classified by one perspective, for the
product organization to be well formed and its root to mean the set of tuples. Version N proves both:
`Organization.CellGen.Spec.prod_wellFormed_iff` (well formed iff one perspective per bearer, for every `Spec`), and
`Spec.root_meaning` (with at least two perspectives, the root means exactly the label-ordered tuples).

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-sa-product-meaning-every-classification.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-sa-product-meaning-every-classification.md), where it was `idea`, status `resolved`.
Its disposition there: Proved natively in Version N (Organization.ProductMeaning).
Aliases: `SecondAssembly:docket-15a`.

Sources recorded there:
- Second Assembly return 2026-11-30 (archive sha256 aca8a772…f235), DETACHED/OPEN_MATHEMATICS.md (efd01faa…cbf4), docket item 15a
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Organization.CellGen.Spec.prod_wellFormed_iff`, `Organization.CellGen.Spec.root_meaning`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-sa-product-meaning-every-classification.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier kind idea, status resolved ('proved natively in Version N'); its text now reports the result, so finding. Lean is cited in N but migration never grades formal.
