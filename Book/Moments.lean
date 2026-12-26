module
public import VersoManual
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.Distributions.Gamma
public import Mathlib.Probability.Moments.Covariance
public import Mathlib.Probability.Moments.Variance
public import TauCeti.Probability.Distributions.Gaussian.Moments
public import Mathlib.Probability.Distributions.Gaussian.Multivariate

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "矩" =>

%%%
file := "moments"
%%%

打开概率论命名空间：
```lean
open ProbabilityTheory
```

```lean
#check moment_zero
```
一阶原点矩就是数学期望：
```lean
open MeasureTheory
variable {Ω : Type*} {m : MeasurableSpace Ω}

example (X : Ω → ℝ) (μ : Measure Ω) : moment X 1 μ = μ[X] :=
  moment_one X μ
```

二阶矩：
```lean
#check variance    -- 方差
#check covariance  -- 协方差
```
Chebyshev 不等式：
```lean
#check meas_ge_le_evariance_div_sq
#check meas_ge_le_variance_div_sq
```

一些常用定义和定理：
```lean
open TauCeti.Probability

#check centralMoment_id_two_mul_gaussianReal 0 1
#check centralMoment_id_two_mul_add_one_gaussianReal 0 1

theorem std_id_two_mul : ∀ (n : ℕ), centralMoment id (2 * n) (gaussianReal 0 1) = ↑1 ^ n * ↑(2 * n - 1).doubleFactorial :=
  centralMoment_id_two_mul_gaussianReal 0 1

theorem std_id_two_mul_add_one : ∀ (n : ℕ), centralMoment id (2 * n + 1) (gaussianReal 0 1) = 0 :=
  centralMoment_id_two_mul_add_one_gaussianReal 0 1
```

对于满足标准高斯分布的随机变量 $`X`，我们有它的各阶中心矩：
```lean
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

#check centralMoment_id_two_mul_gaussianReal
#check gaussianReal 0 1
#check stdGaussian ℝ
```
