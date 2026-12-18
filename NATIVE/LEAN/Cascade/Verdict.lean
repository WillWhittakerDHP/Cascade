/-!
# Cascade.Verdict — answers, possible-answer sets, semantic verdicts, procedure outcomes

* `Ans` — the answer to a *polar question with a presupposition*: `yes`, `no`, or
  `inapplicable` (the presupposition fails in that interpretation).  `inapplicable` is an
  answer value of one interpretation; it is **not** "false" and not "no admissible world".
* `Poss` — which answers occur over the admissible family (three Booleans).
* `Verdict` — the *semantic* classification of a `Poss`: `noAdmissible` (empty family, a
  guard, never an answer), `determined a`, or `underdetermined p` (≥ 2 answers occur).
  `Verdict.ofPoss` classifies; `Verdict.toPoss` reads the possible answers back (`Verdict.toPoss_ofPoss`).
* `Verdict.ofPossible` — the verdict of a set of answers (a predicate of answers): the one
  definition of a declarative verdict, taken at the possible answers of the question at hand.
  `Poss.ofPossible` is the `Poss` of the set, which it classifies; the core's `possSem` and the
  general language's `Question.poss` are that `Poss` at their possible answers.
* `Outcome` — what a *procedure* returned: a verdict, or `unsupported` / `exhausted`, which
  carry no semantic claim (distinct constructors from `verdict`).
-/

namespace Cascade

inductive Ans where
  | yes
  | no
  | inapplicable
  deriving DecidableEq, Repr, Inhabited

/-- Numeric code of an answer (the ground output variable ranges over `[0,1,2]`). -/
def Ans.code : Ans → Nat
  | .yes => 0
  | .no => 1
  | .inapplicable => 2

theorem Ans.code_injective {a b : Ans} (h : a.code = b.code) : a = b := by
  cases a <;> cases b <;> simp_all [Ans.code]

/-- Which answers are possible. -/
structure Poss where
  yes : Bool
  no : Bool
  inap : Bool
  deriving DecidableEq, Repr, Inhabited

/-- Joining possible-answer sets. -/
def Poss.join (p q : Poss) : Poss := ⟨p.yes || q.yes, p.no || q.no, p.inap || q.inap⟩

def Poss.has (p : Poss) : Ans → Bool
  | .yes => p.yes
  | .no => p.no
  | .inapplicable => p.inap

/-- Semantic guarded verdict. -/
inductive Verdict where
  | noAdmissible
  | determined (a : Ans)
  | underdetermined (p : Poss)
  deriving DecidableEq, Repr, Inhabited

/-- Classification of a possible-answer set. -/
def Verdict.ofPoss (p : Poss) : Verdict :=
  match p.yes, p.no, p.inap with
  | false, false, false => .noAdmissible
  | true, false, false => .determined .yes
  | false, true, false => .determined .no
  | false, false, true => .determined .inapplicable
  | _, _, _ => .underdetermined p

theorem Verdict.ofPoss_noAdmissible_iff (p : Poss) :
    Verdict.ofPoss p = .noAdmissible ↔ (p.yes = false ∧ p.no = false ∧ p.inap = false) := by
  rcases p with ⟨_ | _, _ | _, _ | _⟩ <;> simp [Verdict.ofPoss]

theorem Ans.forall_iff {P : Ans → Prop} : (∀ b, P b) ↔ P .yes ∧ P .no ∧ P .inapplicable :=
  ⟨fun h => ⟨h _, h _, h _⟩, fun ⟨h1, h2, h3⟩ b => by cases b <;> assumption⟩

theorem Verdict.ofPoss_determined_iff (p : Poss) (a : Ans) :
    Verdict.ofPoss p = .determined a ↔ (∀ b, p.has b = true ↔ b = a) := by
  rw [Ans.forall_iff]
  rcases p with ⟨_ | _, _ | _, _ | _⟩ <;> cases a <;> simp [Verdict.ofPoss, Poss.has]

/-- The possible answers a verdict records (verdicts are lossless). -/
def Verdict.toPoss : Verdict → Poss
  | .noAdmissible => ⟨false, false, false⟩
  | .determined .yes => ⟨true, false, false⟩
  | .determined .no => ⟨false, true, false⟩
  | .determined .inapplicable => ⟨false, false, true⟩
  | .underdetermined p => p

theorem Verdict.toPoss_ofPoss (p : Poss) : (Verdict.ofPoss p).toPoss = p := by
  rcases p with ⟨_ | _, _ | _, _ | _⟩ <;> rfl

theorem Poss.has_join (p q : Poss) (a : Ans) : (Poss.join p q).has a = (p.has a || q.has a) := by
  cases a <;> rfl

/-! ## The verdict of a set of answers -/

open Classical in
/-- **Which of the three answers a set of answers holds**, the set given as a predicate: the `Poss`
that records it.  This is the one place the three memberships are decided; `Verdict.ofPossible`
classifies it. -/
noncomputable def Poss.ofPossible (P : Ans → Prop) : Poss :=
  ⟨decide (P .yes), decide (P .no), decide (P .inapplicable)⟩

/-- The `Poss` of a set of answers records exactly its members. -/
theorem Poss.ofPossible_has (P : Ans → Prop) (a : Ans) : (Poss.ofPossible P).has a = true ↔ P a := by
  cases a <;> simp [Poss.ofPossible, Poss.has]

/-- **The verdict of a set of answers**, the set given as a predicate (for a set `F` of Mathlib,
`Verdict.ofPossible (· ∈ F)`): the classification of which of the three answers it holds of.  A declarative verdict is this definition at the set of possible
answers of the question, the answers some member of the admissible family gives: `noAdmissible`
when the set is empty (`Verdict.ofPossible_noAdmissible_iff`), `determined a` when it is `{a}`
(`Verdict.ofPossible_determined_iff`), and otherwise `underdetermined`, recording exactly the set
(`Verdict.toPoss_ofPossible_has`, `Verdict.ofPossible_inj`). -/
noncomputable def Verdict.ofPossible (P : Ans → Prop) : Verdict :=
  Verdict.ofPoss (Poss.ofPossible P)

/-- The answers the verdict of a set records are the members of the set. -/
theorem Verdict.toPoss_ofPossible_has (P : Ans → Prop) (a : Ans) :
    (Verdict.ofPossible P).toPoss.has a = true ↔ P a := by
  rw [Verdict.ofPossible, Verdict.toPoss_ofPoss, Poss.ofPossible_has]

/-- The verdict of a set of answers is computed from any `Poss` that records the set exactly. -/
theorem Verdict.ofPossible_eq_ofPoss {P : Ans → Prop} {p : Poss} (h : ∀ a, p.has a = true ↔ P a) :
    Verdict.ofPossible P = Verdict.ofPoss p := by
  have h1 := h .yes; have h2 := h .no; have h3 := h .inapplicable
  rcases p with ⟨y, n, i⟩
  simp only [Poss.has] at h1 h2 h3
  unfold Verdict.ofPossible Poss.ofPossible
  congr 1
  simp only [Poss.mk.injEq]
  refine ⟨?_, ?_, ?_⟩
  · cases y <;> simp_all
  · cases n <;> simp_all
  · cases i <;> simp_all

/-- `noAdmissible` means exactly: the set of answers is empty. -/
theorem Verdict.ofPossible_noAdmissible_iff {P : Ans → Prop} :
    Verdict.ofPossible P = .noAdmissible ↔ ∀ a, ¬ P a := by
  rw [Verdict.ofPossible, Poss.ofPossible, Verdict.ofPoss_noAdmissible_iff, Ans.forall_iff]
  simp only [decide_eq_false_iff_not]

/-- `determined a` means exactly: the set of answers is `{a}`. -/
theorem Verdict.ofPossible_determined_iff {P : Ans → Prop} {a : Ans} :
    Verdict.ofPossible P = .determined a ↔ ∀ b, P b ↔ b = a := by
  rw [Verdict.ofPossible, Poss.ofPossible, Verdict.ofPoss_determined_iff]
  simp only [Ans.forall_iff, Poss.has, decide_eq_true_eq]

/-- An underdetermined verdict records exactly the set of answers. -/
theorem Verdict.ofPossible_underdetermined {P : Ans → Prop} {p : Poss}
    (h : Verdict.ofPossible P = .underdetermined p) (a : Ans) : p.has a = true ↔ P a := by
  rw [← Verdict.toPoss_ofPossible_has P a, h]
  rfl

/-- **Over a family**: the answers `ans` gives over the admitted members `adm`.  `noAdmissible`
means exactly that no member is admitted. -/
theorem Verdict.ofPossible_exists_noAdmissible_iff {M : Sort u} {adm : M → Prop} {ans : M → Ans} :
    Verdict.ofPossible (fun a => ∃ m, adm m ∧ ans m = a) = .noAdmissible ↔ ¬ ∃ m, adm m := by
  rw [Verdict.ofPossible_noAdmissible_iff]
  exact ⟨fun h ⟨m, hm⟩ => h _ ⟨m, hm, rfl⟩, fun h _ ⟨m, hm, _⟩ => h ⟨m, hm⟩⟩

/-- **Over a family**: `determined a` means exactly that some member is admitted and every
admitted member answers `a`. -/
theorem Verdict.ofPossible_exists_determined_iff {M : Sort u} {adm : M → Prop} {ans : M → Ans}
    {a : Ans} :
    Verdict.ofPossible (fun a => ∃ m, adm m ∧ ans m = a) = .determined a ↔
      (∃ m, adm m) ∧ ∀ m, adm m → ans m = a := by
  rw [Verdict.ofPossible_determined_iff]
  constructor
  · intro h
    obtain ⟨m, hm, _⟩ := (h a).2 rfl
    exact ⟨⟨m, hm⟩, fun m' hm' => (h _).1 ⟨m', hm', rfl⟩⟩
  · rintro ⟨⟨m0, hm0⟩, hall⟩ b
    exact ⟨fun ⟨m, hm, e⟩ => e ▸ hall m hm, fun e => e ▸ ⟨m0, hm0, hall m0 hm0⟩⟩

/-- **A verdict determines its set of answers, and conversely**: `Verdict.ofPoss` forgets
nothing. -/
theorem Verdict.ofPossible_inj {P Q : Ans → Prop} :
    Verdict.ofPossible P = Verdict.ofPossible Q ↔ ∀ a, P a ↔ Q a := by
  constructor
  · intro h a
    rw [← Verdict.toPoss_ofPossible_has P a, h, Verdict.toPoss_ofPossible_has]
  · intro h
    have : P = Q := funext fun a => propext (h a)
    rw [this]

/-- Why the procedure declined to answer. -/
inductive Reason where
  /-- the input is not well formed (`checkWF` fails) -/
  | malformed (what : String)
  /-- the input is well formed but the question uses vocabulary outside it: an unbound variable, an
  undeclared description, a structural name out of range, or a call of an unsupplied law -/
  | outOfScope (what : String)
  /-- the question is of a kind this procedure does not decide -/
  | unsupportedQuestion (what : String)
  deriving DecidableEq, Repr, Inhabited

/-- What a procedure returns: a verdict, or a refusal with its reason. -/
inductive Outcome where
  | verdict (v : Verdict)
  | unsupported (r : Reason)
  | exhausted (stateBudget : Nat) (atStep : Nat)
  deriving DecidableEq, Repr, Inhabited

end Cascade
