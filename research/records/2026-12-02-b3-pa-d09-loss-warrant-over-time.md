---
id: 2026-12-02-b3-pa-d09-loss-warrant-over-time
kind: obligation
version: 1.0.0
state: open
author: Book III preparation (with the B3-A09 return)
origin: 'earlier register 698ba9569117: RESEARCH/records/R-20261202-b3-pa-d09-loss-warrant-over-time.md'
books: [III]
concepts: [warrant, staleness, re-observation, time, uncertainty, probability]
relations:
- {depends_on: 2026-12-02-b3-pa-c08-law-evidence-silence-which}
- {depends_on: 2026-12-02-b3-pa-d02-which-observations-suffice-separating}
migrated: true
---

# Loss of warrant over time: staleness and re-observation

What can a dated record settle after unobserved opportunities for change, and when do laws and surviving uncertainty make another observation useful? The [preparation question](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A01/preparation/Questions.md#pa-d09) distinguishes possible present conditions, quantitative uncertainty and the choice of observations that separate them.

## Possibilities and probabilities can change differently

Suppose a record says “intact at `t0`,” followed by two unobserved events that may cause irreversible breach. The field of “intact now” can remain `{yes,no}` after both events. Under one fixed probability measure on histories, nested cumulative-breach events `B1 ⊆ B2` imply nondecreasing probability, with
`P(B2) - P(B1) = P(B2 ∖ B1)`.
Strict increase requires positive probability of a first breach at the second opportunity. Perfectly correlated opportunities or zero incremental risk defeat a claim of strict increase under every probability model; independence is not needed for monotonicity.

This review analysis separates unchanged possibilities from changed weights. It is not an additional Lean theorem. Posterior probabilities after different later evidence need not be monotone even when underlying cumulative events are nested. Prediction under a fixed model differs from revising the evidence or its interpretation. Entropy and other probabilistic uncertainty measures require their own supplied probability model.

## Pointwise convergence is not uniform finite-time warrant

[A09's unobserved-decay example](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/COMMISSIONS/B3-A09/REVIEW.md) has `x_n = 2^(-n) x_0` and an identically zero reading. Each trajectory approaches zero, yet the record does not resolve the current state. With unrestricted real `x_0`, the current possible family remains the entire real line at every finite stage. With a supplied bound `|x_0| ≤ R`, it instead lies in `[-2^(-n)R, 2^(-n)R]`, eventually settling a suitable tolerance criterion.

The returned contraction theorem proves a power bound; convergence additionally needs a factor below one. Neither a fixed point estimate nor shrinking error along one trajectory shows agreement across all admitted cases. N-r2's family-relative resolution and nonemptiness conditions remain applicable. The bounded-family comparison is analytical review reasoning that makes the needed uniform premise explicit.

## Present fields and renewed observation

The broader possibilistic question remains when a dated record's present field widens, holds or narrows under lawful unobserved transitions. Loss of warrant need not mean material deterioration; dynamics can narrow possibilities, leave a selected field unchanged or make an old answer insufficient.

Re-observation compares feasible readings by the distinctions among histories still compatible with the old record, connecting [observation choice](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-d02-which-observations-suffice-separating.md), [criteria on values](https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-c02-criterion-applied-value-equality.md) and the supplied law/evidence distinction. Cost, weights and support can supply different decision information without changing the same polar field. The current provisional results clarify those boundaries without supplying a general re-observation policy.

---

*Migrated from the earlier register* (https://github.com/WillWhittakerDHP/Cascade-Development-Environment/blob/698ba9569117/RESEARCH/records/R-20261202-b3-pa-d09-loss-warrant-over-time.md), where it was `obligation`, status `open`.
Aliases: `BookIII:PA-D09`.

Sources recorded there:
- Book III preparation OPPORTUNITIES_AND_OBLIGATIONS.md, SHA-256 7cfe5b1c…100a, PA-D09; COMMISSIONS/B3-A01/preparation/Questions.md#pa-d09
- B3-A09 return 8546faa9be8b9f79b3d6de5fb8cf73017e8df4bd, COMMISSIONS/B3-A09/inquiry; COMMISSIONS/B3-A09/REVIEW.md

*Migration note:* Version 1.0.0: its current account reflects B3-A09 work over N-r2 (= 1.0.0).
