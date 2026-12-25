import Audit

/-!
Control (must fail to elaborate): a pair on a one-constructor type, where Lean generates none (a tag read is wrong there).
The substitution audit must reject it (`Audit.pairDefect`, `#audit_compiler_substitutions_here`).
-/
namespace CtorIdxControl

set_option genCtorIdx false in
inductive W where | mk (n : Nat)
unsafe def W.ctorIdx._impl : W → Nat := fun x => getObjTagNat x
@[implemented_by W.ctorIdx._impl] def W.ctorIdx : W → Nat := fun _ => 0
example : W.ctorIdx (.mk 5) = 0 := rfl

end CtorIdxControl

#audit_compiler_substitutions_here
