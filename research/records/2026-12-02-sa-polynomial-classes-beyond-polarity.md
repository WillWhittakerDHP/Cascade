---
id: 2026-12-02-sa-polynomial-classes-beyond-polarity
kind: finding
grade: argued
version: N
author: Second Assembly docket 3; Version N
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-sa-polynomial-classes-beyond-polarity.md'
books: [I]
concepts: [polarity, horn, implication, decidability]
relations:
- {relates: 2026-12-02-n-live-e3-beyond-implication-constraints}
migrated: true
---

# Polynomial classes beyond polarity

Docket 3 asked for constraints compatible with the question's polarity, or Horn-like constraints, and a
counterexample when constraints correlate open tuples. Version N carries this out. Interval supply under implication
constraints is decided at constructed extremes (`Cascade.Language.Implication`, `ImplicationTable`), Horn possibility is
treated (`Cascade.Language.Horn`), and mixed-polarity correlations have no decider at the extremes
(`Cascade.Language.Boundary.crossing_no_decider`). Its residual is live E3: orientation on tuples, multi-premise Horn
possibility, dual-Horn clauses, and a general proof of the chain-cost formula. Live E4 (polarity-oriented ends of an
interval of suppliers) is a different question.

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-sa-polynomial-classes-beyond-polarity.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-sa-polynomial-classes-beyond-polarity.md), where it was `idea`, status `resolved`.
Its disposition there: Carried out natively in Version N; residual is live E3.
Aliases: `SecondAssembly:docket-3`.

Sources recorded there:
- Second Assembly return 2026-11-30 (archive sha256 aca8a772…f235), DETACHED/OPEN_MATHEMATICS.md (efd01faa…cbf4), docket item 3
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Cascade.Language.Implication`, `Cascade.Language.Horn`, `Cascade.Language.Boundary.crossing_no_decider`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-sa-polynomial-classes-beyond-polarity.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier kind idea, status resolved ('carried out natively in Version N'); its text now reports the result, so finding. Its residual is carried by live E3. Lean is cited in N but migration never grades formal.
