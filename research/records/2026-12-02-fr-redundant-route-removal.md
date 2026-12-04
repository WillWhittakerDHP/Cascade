---
id: 2026-12-02-fr-redundant-route-removal
kind: question
version: N
state: open
author: CL-05 (over Foundation Register OP-3)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-fr-redundant-route-removal.md'
books: [I]
concepts: [routes, redundancy, pivotality, relevance, execution]
relations:
- {relates: 2026-12-02-n-live-s5-relevance-closure-over-decider}
migrated: true
---

# Removing redundant routes with a proved warrant

**OP-3 is refuted as stated, at its scope.** That scope was: remove an edge when every walk using it has, in the
same interpretation, a replacement walk within the bound, and prove the query class's answers unchanged. The relevance
support `T` is exact, not minimal. An independent rival, executed in Python only, found that 43% of the unknown edges the
cone keeps are never pivotal, and that pivotality is characterized exactly by simple paths with presence closure. The
hardness of minimal support is a recalled literature claim, not re-verified. The open idea: formalize the pivotality
characterization and state a removal warrant that survives the refutation.

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-fr-redundant-route-removal.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-fr-redundant-route-removal.md), where it was `idea`, status `open`.
Aliases: `FR:OP-3`.

Sources recorded there:
- Foundation Register v6, Book I final stabilization return 2026-11-24 (archive sha256 f2354e6a…49ef7; REGISTER/FOUNDATION_REGISTER.json 4ed84d11…6a87, .md 8a287f48…6b22), obligation OP-3; the 47 entries are identical in the Book II Phase A preparation copy (archive 2619add8…71a3)
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-fr-redundant-route-removal.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier kind idea. It reports OP-3 refuted as stated (a Python-only rival) and leaves open a removal warrant; classed as question for the open part, with the refutation a candidate for a separate finding.
