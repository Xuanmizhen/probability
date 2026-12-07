import VersoManual
import Mathlib.Probability.Distributions.Poisson.Basic
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Distributions.Gamma
import Mathlib.Probability.Moments.Covariance
import Mathlib.Probability.Moments.Variance
import TauCeti.Probability.Distributions.Gaussian.Moments
import Mathlib.Probability.Distributions.Gaussian.Multivariate

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "分布" =>

打开概率论命名空间：
```lean
open ProbabilityTheory
```

一些常用定义和定理：
```lean
#check meas_ge_le_evariance_div_sq
#check poissonMeasure

#check TauCeti.Probability.centralMoment_id_two_mul_gaussianReal 0 1
#check TauCeti.Probability.centralMoment_id_two_mul_add_one_gaussianReal 0 1

theorem std_id_two_mul : ∀ (n : ℕ), centralMoment id (2 * n) (gaussianReal 0 1) = ↑1 ^ n * ↑(2 * n - 1).doubleFactorial :=
  TauCeti.Probability.centralMoment_id_two_mul_gaussianReal 0 1

theorem std_id_two_mul_add_one : ∀ (n : ℕ), centralMoment id (2 * n + 1) (gaussianReal 0 1) = 0 :=
  TauCeti.Probability.centralMoment_id_two_mul_add_one_gaussianReal 0 1
```
