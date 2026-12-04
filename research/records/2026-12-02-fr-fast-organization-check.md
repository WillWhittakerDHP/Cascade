---
id: 2026-12-02-fr-fast-organization-check
kind: opportunity
version: N
author: CL-05 (over Foundation Register PUB-2 and Second Assembly docket 9a)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-fr-fast-organization-check.md'
books: [I]
concepts: [organization, admission, cost, execution, validation]
relations:
- {relates: 2026-12-02-n-live-c3-organization-validation-cost-all}
- {refines: 2026-12-01-n-oq-admission-cost}
migrated: true
---

# A fast exact organization check

The table-form check used by requests and stand-ins (`Combined.Public.wfC`) has a counted polynomial bound. Its
admission costs Θ(n³) through the descendant table, and its closed-form charges overcharge sparse organizations (PUB-2).
It measured roughly cubic on flat organizations (8 s at 400 atomic parts, against well under a millisecond for the
core's check; docket 9a). Wanted: a check with the core's one-pass behaviour on flat regions and the table form's bound
on shared containment, proved equal to `checkWF`. Such a check would also answer N's admission-cost question
(§9.4.17), which this refines.

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-fr-fast-organization-check.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-fr-fast-organization-check.md), where it was `opportunity`, status `open`.
Aliases: `SecondAssembly:docket-9a`, `FR:PUB-2`.

Sources recorded there:
- Second Assembly return 2026-11-30 (archive sha256 aca8a772…f235), DETACHED/OPEN_MATHEMATICS.md (efd01faa…cbf4), docket item 9a
- Foundation Register v6, Book I final stabilization return 2026-11-24 (archive sha256 f2354e6a…49ef7; REGISTER/FOUNDATION_REGISTER.json 4ed84d11…6a87, .md 8a287f48…6b22), obligation PUB-2; the 47 entries are identical in the Book II Phase A preparation copy (archive 2619add8…71a3)
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Combined.Public.wfC_work_le_height`, `Cascade.Input.checkWF`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-fr-fast-organization-check.md (historical and source-qualified recovery evidence; provisional research results are not adopted)
