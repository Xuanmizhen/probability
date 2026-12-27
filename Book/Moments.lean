module
public import VersoManual
public import Mathlib.Probability.Distributions.Gaussian.Real
public import Mathlib.Probability.Distributions.Gamma
public import Mathlib.Probability.Moments.Covariance
public import Mathlib.Probability.Moments.Variance
public import TauCeti.Probability.Distributions.Gaussian.Moments
public import Mathlib.Probability.Distributions.Gaussian.Multivariate
import Mathlib.Probability.Notation

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "矩" =>

%%%
file := "moments"
%%%

```lean
open MeasureTheory ProbabilityTheory
```

```lean
variable {Ω : Type*} {m : MeasurableSpace Ω} (X : Ω → ℝ)
#check moment X 0
variable {Ω : Type*} [MeasureSpace Ω]
variable [IsProbabilityMeasure (volume : Measure Ω)]
variable {X : Ω → ℝ}
```

用 `𝔼[X]` 表示关于默认测度 `volume` 的无条件期望

```lean
example : 𝔼[X] = ∫ a, X a := rfl
```

对任意测度 `μ` 用 `μ[X]`；条件期望写作 `𝔼[X | m]`
```lean
example (μ : Measure Ω) : μ[X] = ∫ a, X a ∂μ := rfl
example (m' : MeasurableSpace Ω) : 𝔼[X | m'] = condExp m' volume X := rfl
```

`𝔼` 不是名为 `𝔼` 的函数，而是 `Mathlib.Probability.Notation` 定义的
scoped notation，需要 `open scoped ProbabilityTheory` 才能使用。
`𝔼[X]` 是关于默认测度 `volume` 的 Bochner 积分，因此要先有
`MeasureSpace` 实例；若要指定其他测度，就写成 `μ[X]`。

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

theorem std_id_two_mul :
    ∀ (n : ℕ), centralMoment id (2 * n) (gaussianReal 0 1) = ↑1 ^ n * ↑(2 * n - 1).doubleFactorial :=
  centralMoment_id_two_mul_gaussianReal 0 1

theorem std_id_two_mul_add_one :
    ∀ (n : ℕ), centralMoment id (2 * n + 1) (gaussianReal 0 1) = 0 :=
  centralMoment_id_two_mul_add_one_gaussianReal 0 1
```

对于满足标准高斯分布的随机变量 $`X`，我们有它的各阶中心矩：
```lean
theorem std_id_zero :
    centralMoment id 0 (gaussianReal 0 1) = 1 := by
  rw [std_id_two_mul 0]
  simp

theorem std_id_one :
    centralMoment id 1 (gaussianReal 0 1) = 0 := by
  rw [std_id_two_mul_add_one 0]

theorem std_id_two :
    centralMoment id 2 (gaussianReal 0 1) = 1 := by
  rw [std_id_two_mul 1]
  simp

theorem std_id_four :
    centralMoment id 4 (gaussianReal 0 1) = 3 := by
  rw [std_id_two_mul 2]
  simp

#check centralMoment_id_two_mul_gaussianReal
#check gaussianReal 0 1
#check stdGaussian ℝ
```
