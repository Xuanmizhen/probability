import VersoManual
import Mathlib.Probability.Distributions.Poisson.Basic
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Distributions.Gamma
import Mathlib.Probability.Moments.Covariance
import Mathlib.Probability.Moments.Variance
import TauCeti.Probability.Distributions.Gaussian.Moments
import Mathlib.Probability.Distributions.Gaussian.Multivariate
import Book.Distributions.Gaussian
import Book.Distributions.Poisson

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "分布" =>

打开概率论命名空间：
```lean
open ProbabilityTheory
```

一些常用定义和定理：
```lean
#check poissonMeasure

#check TauCeti.Probability.centralMoment_id_two_mul_gaussianReal 0 1
#check TauCeti.Probability.centralMoment_id_two_mul_add_one_gaussianReal 0 1
```

{include 1 Book.Distributions.Poisson}
{include 1 Book.Distributions.Gaussian}
