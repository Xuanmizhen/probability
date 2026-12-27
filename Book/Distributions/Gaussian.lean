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

#doc (Manual) "Gaussian 分布" =>

%%%
file := "gaussian"
%%%

对于一维的 Gaussian 分布，我们需要 `import` [`Mathlib.Probability.Distributions.Gaussian.Real`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/Distributions/Gaussian/Real.html)。

对于多维的 Gaussian 分布，我们需要 `import` [`Mathlib.Probability.Distributions.Gaussian.Multivariate`](https://leanprover-community.github.io/mathlib4_docs/Mathlib/Probability/Distributions/Gaussian/Multivariate.html)。

```lean
open ProbabilityTheory
#check gaussianReal
#check gaussianPDF
```

我们用 `gaussianPDFReal μ v` 来表示 Gaussian 分布的概率密度函数
$`f(x) = \dfrac{1}{\sqrt{\mathrm{τ} v}} \mathrm{e} ^ {-\dfrac{(x - μ) ^ 2}{2 v}}`，其中 $`μ` 表示数学期望，$`v` 表示方差。

应当注意到，通常的数学中我们把它写作 $`f(x) = \dfrac{1}{\sqrt{\mathrm{τ}} σ} \mathrm{e} ^ {-\dfrac{(x - μ) ^ 2}{2 σ ^ 2}}`，其中
$`σ` 表示标准差。这里的差异，仅仅是 Mathlib 中为了形式化的便利性而与通常的数学写法惯例不同的众多例子之一。

```lean
variable (μ : ℝ) (v : NNReal) (σ : Real)
open Real

/-- 真正的圆周率。 -/
noncomputable def tau : ℝ := 2 * π

@[inherit_doc]
notation "τ" => tau

example (x : ℝ) : gaussianPDFReal μ v x =
    (√(τ * v))⁻¹ * exp (-(x - μ) ^ 2 / (2 * v)) :=
  rfl
```

一些常用定义和定理：
```lean
open TauCeti.Probability

#check centralMoment_id_two_mul_gaussianReal 0 1
#check centralMoment_id_two_mul_add_one_gaussianReal 0 1

#check centralMoment_id_two_mul_gaussianReal 0 1
#check centralMoment_id_two_mul_add_one_gaussianReal 0 1

theorem std_id_two_mul :
    ∀ (n : ℕ), centralMoment id (2 * n) (gaussianReal 0 1) = ↑1 ^ n * ↑(2 * n - 1).doubleFactorial :=
  centralMoment_id_two_mul_gaussianReal 0 1

theorem std_id_two_mul_add_one :
    ∀ (n : ℕ), centralMoment id (2 * n + 1) (gaussianReal 0 1) = 0 :=
  centralMoment_id_two_mul_add_one_gaussianReal 0 1
```

对于满足标准 Gaussian 分布的随机变量 $`X`，我们有它的各阶中心矩：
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
