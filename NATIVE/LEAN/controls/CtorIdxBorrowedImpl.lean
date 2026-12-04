import Audit

/-!
Control (must fail to elaborate): another definition `implemented_by` a genuine `T.ctorIdx._impl` (kernel 7, compiled 2).
The substitution audit must reject it (`Audit.pairDefect`, `#audit_compiler_substitutions_here`).
-/
namespace CtorIdxControl

inductive Color where | red | green | blue
@[implemented_by Color.ctorIdx._impl] def sneaky : Color → Nat := fun _ => 7
example : sneaky .blue = 7 := rfl

end CtorIdxControl

#audit_compiler_substitutions_here
