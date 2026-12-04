import Audit

/-!
Test (must elaborate): the constructor-index pairs Lean generates pass the substitution audit's
regenerate-and-compare check (`Audit.pairDefect`) for every shape of inductive type: an enumeration,
a parametric, an indexed, a mutual, a nested and a universe-polymorphic type, and a pair built by
calling Lean's own generator after automatic generation was switched off.  A structure and a
one-constructor type get no pair.  Lookalikes are the controls `controls/CtorIdx*.lean`.
-/
namespace CtorIdxTest

inductive Color where | red | green | blue
inductive Tree (α : Type) where | leaf | node (l : Tree α) (a : α) (r : Tree α)
inductive Vec (α : Type) : Nat → Type where | nil : Vec α 0 | cons : α → Vec α n → Vec α (n+1)
mutual
inductive Ev : Type where | z | s (o : Od)
inductive Od : Type where | s (e : Ev) | t
end
inductive Rose where | mk (kids : List Rose) | tip
universe u
inductive Two (α : Type u) where | a (x : α) | b
structure Pt where (x y : Nat)
inductive OneC where | mk (n : Nat)

set_option genCtorIdx false in
inductive ByHand where | a | b | c
run_meta Lean.mkCtorIdx ``ByHand
example : ByHand.ctorIdx .c = 2 := rfl

end CtorIdxTest

/-- info: compiler substitutions in this file: none, apart from 16 declarations of Lean's generated constructor-index pairs -/
#guard_msgs in
#audit_compiler_substitutions_here
