import VersoManual
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "附录" =>

Gamma 函数在 Mathlib 中定义如下：
```lean
#print Complex.Gamma
#print Real.Gamma
```

实 Gamma 函数是阶乘的一般化，即 $`Γ(n + 1) = n!`。
```lean
open Real
example : ∀ (n : ℕ), Gamma (n + 1) = n.factorial :=
  Gamma_nat_eq_factorial
```

```lean
#check Gamma_one
#check Gamma_add_one
```
