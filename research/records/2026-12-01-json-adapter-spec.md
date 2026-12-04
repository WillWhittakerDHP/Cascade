---
id: 2026-12-01-json-adapter-spec
kind: obligation
version: N
state: open
author: CL-02 Lab return (MATH_RETURN O-4)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261201-json-adapter-spec.md'
concepts: [adapter, json, parser, execution]
migrated: true
---

# Specify which JSON number and key forms N's adapter intends to accept

N's CLI accepts `3e0`, `0.3e1`, `-0` as naturals, rejects `3.0`; duplicate keys are last-wins; `2^70` bearer indices are accepted. N documents the adapter as unverified syntax. A future adapter specification (or N repair) must decide which forms are intended before any claim relies on adapter behaviour. The Lab treats N's parser as the authority meanwhile.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261201-json-adapter-spec.md), where it was `obligation`, status `open`.
Aliases: `CL-02:O-4`.

Sources recorded there:
- CascadeLab/docs/MATH_RETURN.md O-4 (repository commit 7947b53; Lab 1.0.0 manifest 4789a058…)
