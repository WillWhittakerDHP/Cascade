---
id: 2026-12-02-sa-assembly-route-costs
kind: obligation
version: N
state: open
author: Second Assembly docket 9
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-sa-assembly-route-costs.md'
books: [I]
concepts: [cost, assembly, execution]
relations:
- {relates: 2026-12-02-n-live-x3-end-end-counted-cost}
migrated: true
---

# Counted costs for the assembly routes

The assembly routes' costs are modelled formulas (`Cascade.Assembly.ifaceCost_le`, `shareCost_le`, still in
Version N), and measurements are indicative. Wanted: counted versions, in the style of the counted request route and the
tree family's counter. This is a distinct instance under N's COST obligation; neither COST's list nor live X3 names
these assembly costs. No efficiency claim for the assembly routes is made until it is done.

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-sa-assembly-route-costs.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-sa-assembly-route-costs.md), where it was `obligation`, status `open`.
Aliases: `SecondAssembly:docket-9`.

Sources recorded there:
- Second Assembly return 2026-11-30 (archive sha256 aca8a772…f235), DETACHED/OPEN_MATHEMATICS.md (efd01faa…cbf4), docket item 9
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Cascade.Assembly.ifaceCost_le`, `Cascade.Assembly.shareCost_le` (modelled, not counted)
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-sa-assembly-route-costs.md (historical and source-qualified recovery evidence; provisional research results are not adopted)
