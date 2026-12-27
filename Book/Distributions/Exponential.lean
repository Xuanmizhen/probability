module
public import VersoManual
public import Mathlib.Probability.Distributions.Exponential

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "指数分布" =>

%%%
file := "exponential"
%%%

我们需要 `import` [`Mathlib.Probability.Distributions.Exponential`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/Distributions/Exponential.html)。

```lean
open ProbabilityTheory

#check exponentialPDFReal
```

累积分布函数
```lean
#check cdf_expMeasure_eq
```
