---
id: 2026-12-02-sa-one-isomorphism-for-cells
kind: finding
grade: argued
version: N
author: Second Assembly docket 13; Version N
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-sa-one-isomorphism-for-cells.md'
books: [II]
concepts: [cells, listed bearers, isomorphism, organization]
relations:
- {relates: 2026-12-02-n-obl-org-carrier}
migrated: true
---

# One isomorphism for cells over listed bearers

Docket 13 asked for a single higraph isomorphism between the generated organization and the restricted general
construction, through `toSource`. Version N's `Organization.CellGen.Spec.listedIso` is that isomorphism for well-tagged
specifications. Its models correspond along it (`listedIso_model`), and without `WellTagged` there is no isomorphism at
all (`Organization.CellGen.UntaggedClass.no_iso`).

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-sa-one-isomorphism-for-cells.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-sa-one-isomorphism-for-cells.md), where it was `idea`, status `resolved`.
Its disposition there: Provided natively in Version N (Organization.CellIso).
Aliases: `SecondAssembly:docket-13`.

Sources recorded there:
- Second Assembly return 2026-11-30 (archive sha256 aca8a772…f235), DETACHED/OPEN_MATHEMATICS.md (efd01faa…cbf4), docket item 13
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Organization.CellGen.Spec.listedIso`, `Organization.CellGen.Spec.listedIso_model`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-sa-one-isomorphism-for-cells.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier kind idea, status resolved ('provided natively in Version N'); its text now reports the result, so finding. Lean is cited in N but migration never grades formal.
