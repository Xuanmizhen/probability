module
public import VersoManual
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "附录" =>

%%%
file := "appendix"
%%%

对于实数 $`s ∈ ℝ^+`，$`Γ(s) = \int_0^∞ t ^ {s - 1} e ^ {-t} \mathrm{d} t`。

```lean
open Real

example {s : ℝ} (hs : 0 < s) :
    Gamma s = ∫ t in Set.Ioi 0, t ^ (s - 1) * exp (-t) := by
  conv => rhs; arg 2; ext t; rw [mul_comm]
  exact Gamma_eq_integral hs
```

实 Gamma 函数是阶乘的一般化，即 $`Γ(n + 1) = n!`。
```lean
example : ∀ (n : ℕ), Gamma (n + 1) = n.factorial :=
  Gamma_nat_eq_factorial
```

```lean
#check Gamma_one
#check Gamma_add_one
```
