# Book III Phase A Lean — experimental, not adopted

**Status:** provisional research mathematics. It is not part of Cascade 1.0.1 or any release, and nothing in `NATIVE/` imports it.

**Source:** the 72 current-research Lean files under `COMMISSIONS/B3-A01` … `B3-A11` of [Cascade-Development-Environment](https://github.com/WillWhittakerDHP/Cascade-Development-Environment) branch `research/book-iii`, at commit `99442c8a5aa206316b615277eac6284f789699d1`, copied with their paths unchanged. Carried to Cascade 1.0.1 (6 Dec 2026, CE-03): rebased onto `v1.0.1`, and `B3-A07/attribution/Change.lean` and `B3-A10/histories/Justification.lean` refreshed from `research/book-iii` at `c8f8278213ec1dcfc32ee84cdbb3b269cae5ad42`. That picks up the Development Environment's PR #161 ports, two one-line named arguments (`(Γ := …)`, `(E := …)`) with elaborated statements shown unchanged. The other 70 files are byte-identical at both commits. Their imports resolve relative to each commission directory, as the research runner expects. Historical B3-A01 preparation, evidence and repair probes are excluded, as they are from automatic research checks. `PROVENANCE.sha256` lists every file's digest.

**Foundation:** these files import Cascade 1.0.1 (they were first copied against 1.0.0) (`Cascade.*`, `Organization.*`, …).

**Where work continues:** the Development Environment's `research/book-iii` branch remains the live research workspace and register; explanations, critics and returns stay there. This branch is a discoverable copy for building, comparing and extending against released mathematics. Changes here do not alter any release.
