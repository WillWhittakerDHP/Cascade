import Cascade.Pipeline
import Prep.Request

/-!
# Cascade.Extension — the verified interface for extension vocabulary

An extension (any consumer of the core) may introduce vocabulary (location / zone, system
membership, operating time, state, behaviour under a law, …) **without** the core pretending to
know its physical meaning.
It does so by supplying a `Vocab` item:

* `Sem` — the extension's own meaning of the predicate, over an interpretation and the
  argument descriptions (any `Prop`; the library does not inspect it);
* `translate` — a reference formula for the predicate;
* `correct` — **proof obligation**: for every input, interpretation, law list and environment,
  the meaning of the translation is the extension's meaning;
* `sizeBound`, `size_le` — **cost obligation**: a proved bound on the size of the translation
  in terms of the input.  (No free-standing cost number: `size_le` is a theorem about the
  actual `translate` function.)

Formulas mixing reference syntax and extension atoms are **request formulas** (`Prep.RFml`): an
extension atom is an open relation slot `slot i args` whose name `i` is the position of its item in
the vocabulary table `V : List Vocab`.  The table is one way of giving a request's slots a meaning:
it is a slot interpretation (`Vocab.interp V`, each item's own `Sem`; false at a name with no item)
together with a compile function (`Vocab.compile V I`, each item's `translate`; `ff` at a name with
no item) that is exact at every slot (`Vocab.compile_exact`, from the items' `correct`).  So the
meaning of an extended formula is `Prep.rsem (Vocab.interp V)`, its elaboration into reference
syntax is `Prep.elabR (Vocab.compile V I)`, and the elaborated question (`Vocab.question`) is
answered by the **same** reference evaluator `Cascade.Reference.run`.  `elab_correct` (the case of
`Prep.elabR_correct` whose hypothesis the table discharges) and `Reference.run_ext_eq` give the
end-to-end statement for extended questions, with answer `Prep.rSemanticAnswer (Vocab.interp V)`;
`defs_conservative` says that adding vocabulary changes no old answer (it does not touch the input);
`constraint_monotone` says what a *world-restricting* supplied law can do (only remove possible
answers), and `Cascade.filter_changes_answer` shows it can change answers, so it must be represented
as a separate operation on the input.
-/

namespace Cascade
open Prep

/-- Size of a reference formula. -/
def Fml.size : Fml → Nat
  | .not p => p.size + 1
  | .and p q => p.size + q.size + 1
  | .or p q => p.size + q.size + 1
  | .allQ k p => k.size + p.size + 1
  | .someQ k p => k.size + p.size + 1
  | .law _ args => args.length + 1
  | _ => 1

/-- Size of an input, for cost obligations. -/
def Input.size (I : Input) : Nat :=
  I.nDesc + (I.cands.map List.length).sum + I.org.n + I.reports.length +
    (I.constraints.map Fml.size).sum + (I.laws.map (fun l => l.body.size)).sum

/-- An extension vocabulary item with its proof and cost obligations. -/
structure Vocab where
  arity : Nat
  Sem : Input → World → List Nat → Prop
  translate : Input → List Tm → Fml
  correct : ∀ (I : Input) (W : World) (L : List Law) (env : List Nat) (args : List Tm),
    fsem I W L env (translate I args) ↔ Sem I W (args.map (Tm.eval env))
  sizeBound : Nat → Nat → Nat
  size_le : ∀ (I : Input) (args : List Tm), (translate I args).size ≤ sizeBound I.size args.length

variable (V : List Vocab)

/-- The slot interpretation of a vocabulary table: slot `i` means what item `i` says it means (its own
`Sem`); a slot that names no item is false. -/
def Vocab.interp : SlotInterp := fun i => match V[i]? with
  | some v => v.Sem
  | none => fun _ _ _ => False

/-- The compile function of a vocabulary table on an input: slot `i` becomes item `i`'s translation;
a slot that names no item becomes `ff`. -/
def Vocab.compile (I : Input) (i : Nat) (args : List Tm) : Fml := match V[i]? with
  | some v => v.translate I args
  | none => .ff

/-- The table's compile function is exact for the table's interpretation at every slot: each item's
proof obligation `correct`, and `ff` for a slot that names no item. -/
theorem Vocab.compile_exact (I : Input) (W : World) (L : List Law) (env : List Nat) (i : Nat)
    (args : List Tm) :
    fsem I W L env (Vocab.compile V I i args) ↔ Vocab.interp V i I W (args.map (Tm.eval env)) := by
  unfold Vocab.compile Vocab.interp
  cases V[i]? with
  | some v => exact v.correct I W L env args
  | none => show fsem I W L env .ff ↔ False; rw [fsem]

/-- **Elaboration is exact**: `Prep.elabR_correct`, its hypothesis discharged at every slot by
`Vocab.compile_exact`. -/
theorem elab_correct (I : Input) (W : World) (L : List Law) (env : List Nat) (x : RFml) :
    fsem I W L env (elabR (Vocab.compile V I) x) ↔ rsem (Vocab.interp V) I W L env x :=
  elabR_correct (Vocab.interp V) (Vocab.compile V I) I W L x
    (fun p _ env => Vocab.compile_exact V I W L env p.1 p.2) env

/-- The reference question a vocabulary table makes of a request on an input. -/
def Vocab.question (I : Input) (r : Request) : Question :=
  ⟨elabR (Vocab.compile V I) r.presup, elabR (Vocab.compile V I) r.body⟩

/-- In every interpretation, the elaborated question has the answer the request has under the table's
own meanings. -/
theorem Vocab.question_answer (I : Input) (r : Request) (W : World) :
    answerOf I (Vocab.question V I r) W = rAnswerOf (Vocab.interp V) I r W := by
  unfold rAnswerOf answerOf Vocab.question
  have h1 := elab_correct V I W I.laws [] r.presup
  have h2 := elab_correct V I W I.laws [] r.body
  by_cases a : rsem (Vocab.interp V) I W I.laws [] r.presup <;>
    by_cases b : rsem (Vocab.interp V) I W I.laws [] r.body <;> simp [a, b, h1, h2]

/-- **End-to-end for extension questions**: the same reference evaluator, run on the elaborated
question, returns the request's semantic answer under the extension's own meanings. -/
theorem Reference.run_ext_eq (I : Input) (r : Request) (hwf : I.checkWF = true)
    (hq : I.checkQ (Vocab.question V I r) = true) :
    Reference.run I (.polar (Vocab.question V I r)) none =
      .verdict (rSemanticAnswer (Vocab.interp V) I r) := by
  rw [Reference.run_eq_semanticAnswer I _ hwf hq, semanticAnswer, rSemanticAnswer, possSem]
  have e : answerOf I (Vocab.question V I r) = rAnswerOf (Vocab.interp V) I r :=
    funext (Vocab.question_answer V I r)
  unfold PossibleAns RPossible
  rw [e]

/-- Adding vocabulary is conservative: an old question elaborates to itself. -/
theorem defs_conservative (I : Input) (q : Question) :
    Vocab.question V I ⟨.base q.presup, .base q.body⟩ = q := rfl

theorem fsem_withConstraints (I : Input) (cs : List Fml) (W : World) (L : List Law)
    (env : List Nat) (φ : Fml) : fsem { I with constraints := cs } W L env φ ↔ fsem I W L env φ :=
  fsem_congr I { I with constraints := cs } rfl rfl W L env φ

theorem answerOf_withConstraints (I : Input) (cs : List Fml) (q : Question) (W : World) :
    answerOf { I with constraints := cs } q W = answerOf I q W := by
  unfold answerOf
  have h1 := fsem_withConstraints I cs W I.laws [] q.presup
  have h2 := fsem_withConstraints I cs W I.laws [] q.body
  by_cases a : fsem I W I.laws [] q.presup <;> by_cases b : fsem I W I.laws [] q.body <;>
    simp_all

/-- A world-restricting supplied law (an added constraint) can only remove possible
answers. -/
theorem constraint_monotone (I : Input) (c : Fml) (q : Question) (a : Ans)
    (h : PossibleAns { I with constraints := c :: I.constraints } q a) : PossibleAns I q a := by
  obtain ⟨W, hW, hans⟩ := h
  refine ⟨W, ⟨hW.dom, hW.exist, fun c' hc' =>
    (fsem_withConstraints I _ W _ _ c').mp (hW.cons c' (List.mem_cons_of_mem _ hc')), hW.rep⟩, ?_⟩
  rw [← answerOf_withConstraints I (c :: I.constraints)]; exact hans

/-! ## Two extension items used through the same evaluator -/

theorem fsem_orFold {α : Type} (I W L env) (f : α → Fml) : ∀ (l : List α),
    fsem I W L env ((l.map f).foldr Fml.or .ff) ↔ ∃ x ∈ l, fsem I W L env (f x)
  | [] => by simp only [List.map_nil, List.foldr_nil, List.not_mem_nil, false_and, exists_false,
      iff_false]; rw [fsem]; exact id
  | x :: l => by
    simp only [List.map_cons, List.foldr_cons, List.mem_cons, exists_eq_or_imp]
    rw [fsem_or, fsem_orFold I W L env f l]

theorem size_orFold {α : Type} (f : α → Fml) (hf : ∀ x, (f x).size ≤ k) : ∀ (l : List α),
    ((l.map f).foldr Fml.or .ff).size ≤ (k + 1) * l.length + 1
  | [] => by simp [Fml.size]
  | x :: l => by
    simp only [List.map_cons, List.foldr_cons, Fml.size, List.length_cons]
    have := size_orFold f hf l; have := hf x; nlinarith

/-- **Extension qualification (example): zones.** The extension supplies a zone table
`zoneOf : List (bearer × zone)`; the reference language only receives the proved translation. -/
def zoneVocab (zoneOf : List (Nat × Nat)) (z : Nat) : Vocab where
  arity := 1
  Sem := fun _ W args => ∃ b, W.ref (args.headD 0) = some b ∧ (b, z) ∈ zoneOf
  translate := fun _ args =>
    ((zoneOf.filter (fun p => p.2 == z)).map (fun p => Fml.refIs (args.headD (.d 0)) p.1)).foldr
      Fml.or .ff
  correct := by
    intro I W L env args
    have hhd : (args.map (Tm.eval env)).headD 0 = (args.headD (.d 0)).eval env := by
      cases args <;> rfl
    rw [hhd, fsem_orFold]
    simp only [List.mem_filter, beq_iff_eq]
    constructor
    · rintro ⟨⟨b, z'⟩, ⟨hm, rfl⟩, h⟩; rw [fsem] at h; exact ⟨b, h, hm⟩
    · rintro ⟨b, h, hm⟩; exact ⟨(b, z), ⟨hm, rfl⟩, by rw [fsem]; exact h⟩
  sizeBound := fun _ _ => 2 * zoneOf.length + 1
  size_le := by
    intro I args
    have := size_orFold (k := 1) (fun p : Nat × Nat => Fml.refIs (args.headD (.d 0)) p.1)
      (fun _ => le_refl _) (zoneOf.filter (fun p => p.2 == z))
    have hl := List.length_filter_le (fun p : Nat × Nat => p.2 == z) zoneOf
    show _ ≤ 2 * zoneOf.length + 1
    omega

/-- **Extension behavioural law (example).** The extension supplies a response law `f` of
two bearer attributes (e.g. "responds under load", physically meaningful only under an
interpretation supplied from outside the core).
The reference language receives the proved translation into attribute atoms; participation is untouched. -/
def lawVocab (a1 a2 : Nat) (f : Bool → Bool → Bool) : Vocab where
  arity := 1
  Sem := fun _ W args => ∃ b, W.ref (args.headD 0) = some b ∧ f (W.val a1 b) (W.val a2 b) = true
  translate := fun _ args =>
    let t := args.headD (.d 0)
    (([(false, false), (false, true), (true, false), (true, true)].filter
      (fun p => f p.1 p.2)).map (fun p => Fml.and (.attrIs a1 t p.1) (.attrIs a2 t p.2))).foldr
        Fml.or .ff
  correct := by
    intro I W L env args
    have hhd : (args.map (Tm.eval env)).headD 0 = (args.headD (.d 0)).eval env := by
      cases args <;> rfl
    simp only
    rw [hhd, fsem_orFold]
    simp only [List.mem_filter]
    constructor
    · rintro ⟨⟨x, y⟩, ⟨_, hf⟩, h⟩
      rw [fsem_and, fsem, fsem] at h
      obtain ⟨⟨b, hb, hx⟩, ⟨b', hb', hy⟩⟩ := h
      rw [hb] at hb'; cases hb'
      exact ⟨b, hb, by rw [hx, hy]; exact hf⟩
    · rintro ⟨b, hb, hf⟩
      refine ⟨(W.val a1 b, W.val a2 b), ⟨?_, hf⟩, ?_⟩
      · cases W.val a1 b <;> cases W.val a2 b <;> simp
      · rw [fsem_and, fsem, fsem]; exact ⟨⟨b, hb, rfl⟩, ⟨b, hb, rfl⟩⟩
  sizeBound := fun _ _ => 17
  size_le := by
    intro I args
    have := size_orFold (k := 3)
      (fun p : Bool × Bool => Fml.and (.attrIs a1 (args.headD (.d 0)) p.1)
        (.attrIs a2 (args.headD (.d 0)) p.2)) (fun _ => by simp [Fml.size])
      ([(false, false), (false, true), (true, false), (true, true)].filter (fun p => f p.1 p.2))
    have hl := List.length_filter_le (fun p : Bool × Bool => f p.1 p.2)
      [(false, false), (false, true), (true, false), (true, true)]
    simp only [List.length_cons, List.length_nil] at hl
    show _ ≤ 17
    dsimp only
    omega

end Cascade
