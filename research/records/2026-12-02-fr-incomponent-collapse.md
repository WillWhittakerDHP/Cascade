---
id: 2026-12-02-fr-incomponent-collapse
kind: question
version: N
state: open
author: CL-05 (over Foundation Register XW-7)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-fr-incomponent-collapse.md'
books: [I, II]
concepts: [components, coarsening, membership, transport]
relations:
- {relates: 2026-12-02-n-obl-org-varying}
migrated: true
---

# Component membership when a coarsening merges all components

`Cascade.inComponent_coarsen` (Version N) transports component membership along a relabelling of components only
when the whole stays partitioned under both labellings. When the coarsening merges every component, the whole is no
longer partitioned, and the transport needs a different contract (XW-7). Nothing states it.

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-fr-incomponent-collapse.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-fr-incomponent-collapse.md), where it was `idea`, status `open`.
Aliases: `FR:XW-7`.

Sources recorded there:
- Foundation Register v6, Book I final stabilization return 2026-11-24 (archive sha256 f2354e6a…49ef7; REGISTER/FOUNDATION_REGISTER.json 4ed84d11…6a87, .md 8a287f48…6b22), obligation XW-7; the 47 entries are identical in the Book II Phase A preparation copy (archive 2619add8…71a3)
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Cascade.inComponent_coarsen`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-fr-incomponent-collapse.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier kind idea. It records that no contract states component transport under a total merge, which is an open question; note is the alternative.
