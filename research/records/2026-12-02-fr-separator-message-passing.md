---
id: 2026-12-02-fr-separator-message-passing
kind: obligation
version: N
state: settled
settled_by: 2026-12-03-earlier-register-dispositions
author: CL-05 (over Foundation Register XW-3)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-fr-separator-message-passing.md'
books: [I]
concepts: [separator, message passing, locality, join trees, tree families]
relations:
- {relates: 2026-12-01-n-oq-cyclic-coupling}
- {relates: 2026-12-02-n-live-i4-join-trees-characterizations-multi}
migrated: true
---

# Separator message passing with exactness for module-local questions

XW-3 asked for the interface projection to be computed and proved equal to the semantic answer for module-local
questions. The stabilization's `Inquiry.Locality` was exact only for separable components. Version N proves it for
tree-structured listed families. There is a separator theorem at every node (`Cascade.TreeFamily.Tree.separator_at`); a
question about one node has its verdict over that node's exact feasible values (`Tree.eval_local_at`); the counted work
is bounded by the edge-compatibility sum (`Tree.feasibleAtCount_snd_le`); and global consistency is reconstructed
constructively. Residual: multi-node questions and join-tree characterizations (live I4) and cyclic coupling (N §9.4.9).

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-fr-separator-message-passing.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-fr-separator-message-passing.md), where it was `obligation`, status `resolved`.
Its disposition there: Provided natively in Version N for tree-structured listed families; residual carried by live I4 and the cyclic-coupling question.
Aliases: `FR:XW-3`.

Sources recorded there:
- Foundation Register v6, Book I final stabilization return 2026-11-24 (archive sha256 f2354e6a…49ef7; REGISTER/FOUNDATION_REGISTER.json 4ed84d11…6a87, .md 8a287f48…6b22), obligation XW-3; the 47 entries are identical in the Book II Phase A preparation copy (archive 2619add8…71a3)
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Cascade.TreeFamily.Tree.separator_at`, `Cascade.TreeFamily.Tree.eval_local_at`, `Cascade.TreeFamily.Tree.feasibleAtCount_snd_le`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-fr-separator-message-passing.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier status resolved: provided natively in Version N for tree-structured listed families, so settled by migration; the residual is carried by live I4 and the cyclic-coupling question.
