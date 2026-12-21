module
public import VersoManual
public import Mathlib.Probability.Distributions.Poisson.Basic
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.Distributions.Gamma
public import Mathlib.Probability.Moments.Covariance
public import Mathlib.Probability.Moments.Variance
public import TauCeti.Probability.Distributions.Gaussian.Moments
public import Mathlib.Probability.Distributions.Gaussian.Multivariate
public import Book.Distributions.Gaussian
public import Book.Distributions.Poisson

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "分布" =>

%%%
file := "distributions"
%%%

打开概率论命名空间：
```lean
open ProbabilityTheory
```

一些常用定义和定理：
```lean
#check poissonMeasure
```

{include 1 Book.Distributions.Poisson}

{include 1 Book.Distributions.Gaussian}
