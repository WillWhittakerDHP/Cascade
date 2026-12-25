import Audit

/-!
Control (must fail to elaborate): a genuine tag-reading `_impl` behind a `ctorIdx` whose kernel value is 0 (kernel 0, compiled 2).
The substitution audit must reject it (`Audit.pairDefect`, `#audit_compiler_substitutions_here`).
-/
namespace CtorIdxControl

set_option genCtorIdx false in
inductive C where | a | b | c
unsafe def C.ctorIdx._impl : C → Nat := fun x => getObjTagNat x
@[implemented_by C.ctorIdx._impl] def C.ctorIdx : C → Nat := fun _ => 0
example : C.ctorIdx .c = 0 := rfl

end CtorIdxControl

#audit_compiler_substitutions_here
