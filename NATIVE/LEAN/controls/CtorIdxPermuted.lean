import Audit

/-!
Control (must fail to elaborate): constructor indices permuted in `ctorIdx` (kernel 0, compiled 2).
The substitution audit must reject it (`Audit.pairDefect`, `#audit_compiler_substitutions_here`).
-/
namespace CtorIdxControl

set_option genCtorIdx false in
inductive C where | a | b | c
unsafe def C.ctorIdx._impl : C → Nat := fun x => getObjTagNat x
@[implemented_by C.ctorIdx._impl] def C.ctorIdx : C → Nat := fun x => C.casesOn (motive := fun _ => Nat) x (nat_lit 2) (nat_lit 1) (nat_lit 0)
example : C.ctorIdx .c = 0 := rfl

end CtorIdxControl

#audit_compiler_substitutions_here
