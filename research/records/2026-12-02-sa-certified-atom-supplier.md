---
id: 2026-12-02-sa-certified-atom-supplier
kind: finding
grade: argued
version: N
author: Second Assembly docket 1; Version N
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-sa-certified-atom-supplier.md'
books: [I, II]
concepts: [supplier, organization, structural atoms, evaluator]
relations:
- {relates: 2026-12-02-n-live-s1-suppliers-beyond-finite-tables}
- {relates: 2026-12-02-n-live-s5-relevance-closure-over-decider}
migrated: true
---

# A certified atom supplier, with the reference evaluator over it

Docket 1 asked for a certified atom-table interface: an executable supplier of the four structural relations with a
correctness theorem against the reference atoms, and the reference evaluator restated over it. Version N provides it
(`Organization.Supplier`). The organization's queries form a decider of the four relations (`Cascade.Org.decider`,
`Cascade.Org.decider_decides`). The higraph evaluator is the supplier-generic evaluator at that decider. For an acyclic organization, incidence
tables at the relevant keys and candidate bearers give every question the organization's verdict (`Organization.Supplier.semanticAnswer_tabulate`,
`runTable_tabulate`, whose executable comparison also assumes well-formed input and question). What remains is not docket 1: suppliers beyond finite tables (live S1) and the cost of relevance
closure over a decider (live S5).

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-sa-certified-atom-supplier.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-sa-certified-atom-supplier.md), where it was `opportunity`, status `resolved`.
Its disposition there: Provided natively in Version N (Organization.Supplier); successors are live S1 and S5.
Aliases: `SecondAssembly:docket-1`.

Sources recorded there:
- Second Assembly return 2026-11-30 (archive sha256 aca8a772…f235), DETACHED/OPEN_MATHEMATICS.md (efd01faa…cbf4), docket item 1
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Cascade.Org.decider_decides`, `Organization.Supplier.semanticAnswer_tabulate`, `Organization.Supplier.runTable_tabulate`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-sa-certified-atom-supplier.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier kind was opportunity, status resolved ('provided natively in Version N'). The text now only reports what Version N provides, as its sibling docket records do, so finding; keeping it as opportunity is the alternative. Lean is cited in N but migration never grades formal.
