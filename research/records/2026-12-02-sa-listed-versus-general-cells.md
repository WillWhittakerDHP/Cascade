---
id: 2026-12-02-sa-listed-versus-general-cells
kind: finding
grade: argued
version: N
author: Second Assembly docket 15b; Version N
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-sa-listed-versus-general-cells.md'
books: [II]
concepts: [cells, listed bearers, organization]
relations:
- {relates: 2026-12-02-n-obl-cell-scope}
migrated: true
---

# Listed versus general cells, as an equation

Docket 15b asked for the statement that the general cell construction over ℕ differs exactly by the cells of
unlisted bearers. Version N states it as an equivalence (`Organization.CellGen.Spec.generalCells`): the cells over all
of ℕ are the cells over the listed bearers plus one empty-signature cell when no listed bearer has it. An unlisted
bearer has the empty signature (`sig_unlisted`) and is placed at that cell only (`unlisted_model`).

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-sa-listed-versus-general-cells.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-sa-listed-versus-general-cells.md), where it was `idea`, status `resolved`.
Its disposition there: Proved natively in Version N (Organization.CellIso).
Aliases: `SecondAssembly:docket-15b`.

Sources recorded there:
- Second Assembly return 2026-11-30 (archive sha256 aca8a772…f235), DETACHED/OPEN_MATHEMATICS.md (efd01faa…cbf4), docket item 15b
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Organization.CellGen.Spec.generalCells`, `Organization.CellGen.Spec.sig_unlisted`, `Organization.CellGen.Spec.unlisted_model`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-sa-listed-versus-general-cells.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier kind idea, status resolved ('proved natively in Version N'); its text now reports the result, so finding. Lean is cited in N but migration never grades formal.
