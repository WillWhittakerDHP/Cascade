---
id: 2026-12-02-fr-capped-families
kind: hypothesis
grade: conjectured
version: N
state: open
author: CL-05 (over Foundation Register SI-9)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-fr-capped-families.md'
books: [I]
concepts: [capped families, threshold, stand-in, completions]
migrated: true
---

# Capped families: edge-cap invariance and the member threshold

No capped family is defined. The unknown-edge cap ≥ ℓ is supported by the kernel-checked small witness
(`Cascade.Standin.witness_small`), but it is not stated over a capped family. The member threshold r + ℓ − 1
(r = known-present hidden members, presence downward closed) held on every executed rival case, and with sorts
r + min(ℓ − 1, #sorts) also held. It remains a conjecture until formalized. The earlier member-cap statement (SI-8) is
refused as stated. A cap is a correlation and can remove the top completion from the family.

Recovery evidence: [CL-05 reconciliation at aba3ab3](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/aba3ab3de51e8530b5d931f64f941f01a23e64be/RESEARCH/records/R-20261202-fr-capped-families.md). Historical source scope and residuals are retained.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-fr-capped-families.md), where it was `idea`, status `open`.
Aliases: `FR:SI-9`.

Sources recorded there:
- Foundation Register v6, Book I final stabilization return 2026-11-24 (archive sha256 f2354e6a…49ef7; REGISTER/FOUNDATION_REGISTER.json 4ed84d11…6a87, .md 8a287f48…6b22), obligation SI-9 and §9 (SI-9/member-cap); the 47 entries are identical in the Book II Phase A preparation copy (archive 2619add8…71a3)
- Version N (archive 023f045e…5e91, native manifest 554151c1…), declarations as cited; checked in CL-05: `Cascade.Standin.witness_small`
- CL-05 migration, PR #6, aba3ab3de51e8530b5d931f64f941f01a23e64be, RESEARCH/records/R-20261202-fr-capped-families.md (historical and source-qualified recovery evidence; provisional research results are not adopted)

*Migration note:* Earlier kind idea. Its central claim, the member threshold r + l - 1, is called a conjecture supported by executed rival cases, so hypothesis, conjectured; the kernel-checked witness supports only the edge cap.
