module
public import VersoManual
public import Mathlib.Probability.ConditionalProbability

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "条件概率" =>

%%%
file := "conditionalprobability"
%%%

打开概率论命名空间：
```lean
open ProbabilityTheory
```

Bayes 定理
```lean
#check cond_eq_inv_mul_cond_mul
```
