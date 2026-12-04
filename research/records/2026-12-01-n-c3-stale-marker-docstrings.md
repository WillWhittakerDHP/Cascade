---
id: 2026-12-01-n-c3-stale-marker-docstrings
kind: objection
grade: conjectured
version: N
author: Version N closeout (finding C3)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261201-n-c3-stale-marker-docstrings.md'
books: [II]
concepts: [marker, docstrings, documentation]
relations:
- {relates: 2026-12-02-n-obl-cell-scope}
migrated: true
---

# Superseded marker wording in Lean docstrings and the generated reference

**Accepted disposition.** See the [N-r2 lock](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A01/FOUNDATION_LOCK.md) and [repair evidence](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A01/repair/README.md). The account below describes the finding on original N.


`LEAN/Organization/CellScope.lean` (lines 39–43, 286–288, 295), `LEAN/Cascade/AskScoped.lean:30–31`, and generated `BOOK/technical/01_answering.md` keep the pre-r4 wording; code behaves as the corrected books say. A fix touches locked Lean source, so it is a successor-identity matter or a recorded erratum.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261201-n-c3-stale-marker-docstrings.md), where it was `obligation`, status `resolved`.
Its disposition there: Resolved for Book III by accepted N-r2 at 1487703e509d. The original finding still describes original N.
Aliases: `N-closeout:C3`.

Sources recorded there:
- B3-A01 foundation lock, 2026-12-02, N-r2 commit 1487703e509d: COMMISSIONS/B3-A01/FOUNDATION_LOCK.md and repair/README.md
- N closeout FINDINGS_FOR_ADJUDICATION.md C3, via the CL-04 packet copy INPUTS/N_CLOSEOUT_FINDINGS.md (sha256 f0a21b9e…3c38); closeout return archive identity not supplied to CL-04

*Migration note:* Earlier kind was obligation, status resolved ('resolved for Book III by accepted N-r2'); it is a closeout defect finding criticizing Lean docstrings and the generated reference, so objection, following the C1 precedent. Its earlier status is kept in the text; objections carry no state. Conjectured: it cites source lines, not a check.
