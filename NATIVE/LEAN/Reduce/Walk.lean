import Prep.Request
import Prep.Supply
import Prep.Prepare
import Prep.Validate
import Prep.Ops
import Prep.Joint

/-!
# Reduce.Walk — conservative reachability and the question-directed edge cone

A supplied link (`Prep.Supply.link`) is an *existential* route relation: two descriptions are
related when some walk of `1 … ℓ` supplied edges, **all of whose gates hold in one and the same
interpretation**, joins a blob holding the first referent to a blob holding the second.

For such a relation an edge can contribute only if it lies on a walk from a possible *source*
blob to a possible *target* blob.  This file proves the pruning rule for that fragment:

* the conservative "may be active" graph is walked by `Prep.GEdge.Walk` at the gate condition
  `fun _ => True` (gates ignored); the gated walk is the same walk at `Gate.Holds W`;
* `fwdSet` / `backSet` — blobs reachable from the sources / reaching the targets within `k`
  conservative steps (`mem_fwdSet`, `mem_backSet`);
* `cone` — the supplied edges whose source is forward-reachable within `ℓ-1` steps and whose
  target reaches a target blob within `ℓ-1` steps;
* `gwalk_cone_aux` / `gwalk_cone_iff` — **every gated walk of length ≤ ℓ from a source to a target
  uses only cone edges**, so the cone preserves the walk relation between those endpoints in
  *every* interpretation (no admissibility hypothesis is needed for this step).

Scope.  This rule is proved for the existential binary-route reading of the gated walk only.  It is
not claimed for conjunctive prerequisites, simultaneous distribution or hyperedges, which need
their own constructions.
-/

namespace Reduce
open Cascade Prep

/-! ## Backward and forward conservative reachability (computed with sharing) -/

/-- Blobs from which some blob of `T` is reachable within `k` conservative steps. -/
def backSet (n : Nat) (es : List GEdge) (T : List (Fin n)) : Nat → List (Fin n)
  | 0 => T
  | k + 1 =>
    let B := backSet n es T k
    (List.finRange n).filter (fun a =>
      decide (a ∈ B) || es.any (fun e => e.src == a.val && B.any (fun m => e.dst == m.val)))

/-- Blobs reachable from some blob of `S` within `k` conservative steps. -/
def fwdSet (n : Nat) (es : List GEdge) (S : List (Fin n)) : Nat → List (Fin n)
  | 0 => S
  | k + 1 =>
    let F := fwdSet n es S k
    (List.finRange n).filter (fun a =>
      decide (a ∈ F) || es.any (fun e => e.dst == a.val && F.any (fun m => e.src == m.val)))

theorem mem_backSet (n : Nat) (es : List GEdge) (T : List (Fin n)) :
    ∀ (k : Nat) (a : Fin n), a ∈ backSet n es T k ↔ ∃ z ∈ T, ∃ j, j ≤ k ∧ GEdge.Walk (fun _ => True) n es j a z
  | 0, a => by
    simp only [backSet]
    constructor
    · intro h; exact ⟨a, h, 0, le_refl _, GEdge.Walk.nil a⟩
    · rintro ⟨z, hz, j, hj, hw⟩
      have hj0 : j = 0 := by omega
      subst hj0
      cases hw
      exact hz
  | k + 1, a => by
    simp only [backSet, List.mem_filter, List.mem_finRange, true_and, Bool.or_eq_true,
      decide_eq_true_eq, List.any_eq_true, Bool.and_eq_true, beq_iff_eq]
    constructor
    · rintro (h | ⟨e, he, hs, m, hm, hd⟩)
      · obtain ⟨z, hz, j, hj, hw⟩ := (mem_backSet n es T k a).mp h
        exact ⟨z, hz, j, by omega, hw⟩
      · obtain ⟨z, hz, j, hj, hw⟩ := (mem_backSet n es T k m).mp hm
        exact ⟨z, hz, j + 1, by omega, GEdge.Walk.cons e he hs hd trivial hw⟩
    · rintro ⟨z, hz, j, hj, hw⟩
      cases hw with
      | nil => exact Or.inl ((mem_backSet n es T k _).mpr ⟨_, hz, 0, by omega, GEdge.Walk.nil _⟩)
      | @cons j' _ m _ e he hs hd _ hw' =>
        exact Or.inr ⟨e, he, hs, m, (mem_backSet n es T k m).mpr ⟨z, hz, j', by omega, hw'⟩, hd⟩

theorem mem_fwdSet (n : Nat) (es : List GEdge) (S : List (Fin n)) :
    ∀ (k : Nat) (a : Fin n), a ∈ fwdSet n es S k ↔ ∃ s ∈ S, ∃ j, j ≤ k ∧ GEdge.Walk (fun _ => True) n es j s a
  | 0, a => by
    simp only [fwdSet]
    constructor
    · intro h; exact ⟨a, h, 0, le_refl _, GEdge.Walk.nil a⟩
    · rintro ⟨s, hs, j, hj, hw⟩
      have hj0 : j = 0 := by omega
      subst hj0
      cases hw
      exact hs
  | k + 1, a => by
    simp only [fwdSet, List.mem_filter, List.mem_finRange, true_and, Bool.or_eq_true,
      decide_eq_true_eq, List.any_eq_true, Bool.and_eq_true, beq_iff_eq]
    constructor
    · rintro (h | ⟨e, he, hd, m, hm, hs⟩)
      · obtain ⟨s, hs, j, hj, hw⟩ := (mem_fwdSet n es S k a).mp h
        exact ⟨s, hs, j, by omega, hw⟩
      · obtain ⟨s, hs', j, hj, hw⟩ := (mem_fwdSet n es S k m).mp hm
        exact ⟨s, hs', j + 1, by omega, GEdge.Walk.snoc he hd trivial hw hs⟩
    · rintro ⟨s, hs, j, hj, hw⟩
      by_cases hjk : j ≤ k
      · exact Or.inl ((mem_fwdSet n es S k a).mpr ⟨s, hs, j, hjk, hw⟩)
      · have hj' : j = k + 1 := by omega
        subst hj'
        obtain ⟨m, e, he, hw', hs', hd', _⟩ := GEdge.Walk.unsnoc k hw
        exact Or.inr ⟨e, he, hd', m, (mem_fwdSet n es S k m).mpr ⟨s, hs, k, le_refl _, hw'⟩, hs'⟩

/-! ## The cone -/

/-- An edge is in the cone of `(F, B)` if its source is in `F` and its target in `B`. -/
def inCone (n : Nat) (F B : List (Fin n)) (e : GEdge) : Bool :=
  F.any (fun m => e.src == m.val) && B.any (fun m => e.dst == m.val)

/-- **The question-directed edge cone**: supplied edges whose source is conservatively reachable
from a source blob within `ℓ-1` steps and whose target conservatively reaches a target blob
within `ℓ-1` steps.  `fwdSet` and `backSet` are each computed once. -/
def cone (n : Nat) (es : List GEdge) (S T : List (Fin n)) (ℓ : Nat) : List GEdge :=
  let F := fwdSet n es S (ℓ - 1)
  let B := backSet n es T (ℓ - 1)
  es.filter (inCone n F B)

theorem cone_sub (n : Nat) (es : List GEdge) (S T : List (Fin n)) (ℓ : Nat) :
    ∀ e ∈ cone n es S T ℓ, e ∈ es := fun _ he => (List.mem_filter.mp he).1

/-- Core of the pruning theorem: a gated walk from a blob reached in `i` conservative steps from
a source, ending at a target, of length `k` with `i + k ≤ ℓ`, uses only cone edges. -/
theorem gwalk_cone_aux {W : World} {n : Nat} {es : List GEdge} {S T : List (Fin n)} {ℓ : Nat} :
    ∀ {k : Nat} {m z : Fin n}, GEdge.Walk (Gate.Holds W) n es k m z → z ∈ T →
      ∀ (i : Nat), (∃ s ∈ S, GEdge.Walk (fun _ => True) n es i s m) → i + k ≤ ℓ →
      GEdge.Walk (Gate.Holds W) n (cone n es S T ℓ) k m z := by
  intro k m z h
  induction h with
  | nil a => intro _ _ _ _; exact GEdge.Walk.nil a
  | @cons k' a m' z' e he hs hd hg hw ih =>
    intro hz i ⟨s, hsS, hsw⟩ hik
    have hF : a ∈ fwdSet n es S (ℓ - 1) :=
      (mem_fwdSet n es S (ℓ - 1) a).mpr ⟨s, hsS, i, by omega, hsw⟩
    have hB : m' ∈ backSet n es T (ℓ - 1) :=
      (mem_backSet n es T (ℓ - 1) m').mpr ⟨_, hz, k', by omega, hw.imp fun _ _ _ => trivial⟩
    have hin : e ∈ cone n es S T ℓ := by
      simp only [cone, List.mem_filter]
      refine ⟨he, ?_⟩
      simp only [inCone, Bool.and_eq_true, List.any_eq_true, beq_iff_eq]
      exact ⟨⟨a, hF, hs⟩, ⟨m', hB, hd⟩⟩
    exact GEdge.Walk.cons e hin hs hd hg
      (ih hz (i + 1) ⟨s, hsS, GEdge.Walk.snoc he hd trivial hsw hs⟩ (by omega))

/-- **Cone pruning preserves gated walks between sources and targets** (every interpretation). -/
theorem gwalk_cone_iff {W : World} {n : Nat} {es : List GEdge} {S T : List (Fin n)} {ℓ k : Nat}
    {a z : Fin n} (ha : a ∈ S) (hz : z ∈ T) (hk : k ≤ ℓ) :
    GEdge.Walk (Gate.Holds W) n (cone n es S T ℓ) k a z ↔ GEdge.Walk (Gate.Holds W) n es k a z :=
  ⟨GEdge.Walk.mono (cone_sub n es S T ℓ),
   fun h => gwalk_cone_aux h hz 0 ⟨a, ha, GEdge.Walk.nil a⟩ (by omega)⟩

end Reduce
