import VersoManual
import Mathlib.Probability.Distributions.Poisson.Basic
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Distributions.Gamma
import Mathlib.Probability.Moments.Covariance
import Mathlib.Probability.Moments.Variance
import Mathlib.Data.Seq.Defs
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
#check variance
#check covariance
#check meas_ge_le_evariance_div_sq
#check poissonMeasure

#check Stream'  -- will be replaced by CSLib in the future

#check TauCeti.Probability.centralMoment_id_two_mul_gaussianReal 0 1
#check TauCeti.Probability.centralMoment_id_two_mul_add_one_gaussianReal 0 1

theorem std_id_two_mul : ∀ (n : ℕ), centralMoment id (2 * n) (gaussianReal 0 1) = ↑1 ^ n * ↑(2 * n - 1).doubleFactorial :=
  TauCeti.Probability.centralMoment_id_two_mul_gaussianReal 0 1

theorem std_id_two_mul_add_one : ∀ (n : ℕ), centralMoment id (2 * n + 1) (gaussianReal 0 1) = 0 :=
  TauCeti.Probability.centralMoment_id_two_mul_add_one_gaussianReal 0 1

theorem std_id_zero : centralMoment id 0 (gaussianReal 0 1) = 1 := by
  rw [std_id_two_mul 0]
  simp

theorem std_id_one : centralMoment id 1 (gaussianReal 0 1) = 0 := by
  rw [std_id_two_mul_add_one 0]

theorem std_id_two : centralMoment id 2 (gaussianReal 0 1) = 1 := by
  rw [std_id_two_mul 1]
  simp

theorem std_id_four : centralMoment id 4 (gaussianReal 0 1) = 3 := by
  rw [std_id_two_mul 2]
  simp

#check TauCeti.Probability.centralMoment_id_two_mul_gaussianReal
#check gaussianReal 0 1
#check stdGaussian ℝ
```
