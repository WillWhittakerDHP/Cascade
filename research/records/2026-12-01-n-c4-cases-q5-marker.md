---
id: 2026-12-01-n-c4-cases-q5-marker
kind: objection
grade: argued
version: N
author: Version N closeout (finding C4)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261201-n-c4-cases-q5-marker.md'
books: [II]
concepts: [marker, cases, documentation]
relations:
- {relates: 2026-12-02-n-obl-cell-scope}
migrated: true
---

# CASES.md Q5 states a marker value the compiled test contradicts

**Accepted disposition.** See the [N-r2 lock](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A01/FOUNDATION_LOCK.md) and [repair evidence](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A01/repair/README.md). The account below describes the finding on original N.


`BOOK/CASES.md:1280` says the marker is `listed` for `12`; `LEAN/tests/CellScope.lean:52` guards `unclassifiedAlong [(0,[12])]` and passes. False statement in a canonical companion.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261201-n-c4-cases-q5-marker.md), where it was `obligation`, status `resolved`.
Its disposition there: Resolved for Book III by accepted N-r2 at 1487703e509d. The original finding still describes original N.
Aliases: `N-closeout:C4`.

Sources recorded there:
- B3-A01 foundation lock, 2026-12-02, N-r2 commit 1487703e509d: COMMISSIONS/B3-A01/FOUNDATION_LOCK.md and repair/README.md
- N closeout FINDINGS_FOR_ADJUDICATION.md C4, via the CL-04 packet copy INPUTS/N_CLOSEOUT_FINDINGS.md (sha256 f0a21b9e…3c38); closeout return archive identity not supplied to CL-04

*Migration note:* Earlier kind was obligation, status resolved ('resolved for Book III by accepted N-r2'); it is a closeout defect finding criticizing a statement in CASES.md, so objection, following the C1 precedent. Its earlier status is kept in the text; objections carry no state. Argued: it cites a compiled Lean test (LEAN/tests/CellScope.lean:52) that contradicts the prose.
