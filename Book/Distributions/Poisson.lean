module
public import VersoManual
public import Mathlib.Probability.Distributions.Poisson.Basic
public import Mathlib.Probability.Distributions.Poisson.PoissonLimitThm
public import Mathlib.Probability.Moments.Covariance
public import Mathlib.Probability.Moments.Variance

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

#doc (Manual) "Poisson 分布" =>

%%%
file := "poisson"
%%%

打开概率论命名空间：
```lean
open ProbabilityTheory
```

一些常用定义和定理：
```lean
#check poissonMeasure
#check Po(3)
```

Poisson 极限定理：
```lean
#check tendsto_choose_mul_pow_of_tendsto_mul_atTop
```

# 先证 $`p_n \to 0`

引理：
```lean
#check tendsto_zero_of_tendsto_mul_atTop
```

假设
$`n p_n \to r.`

因为
$`\frac1n \to 0,`
所以

$`(n p_n)\cdot \frac1n \to r\cdot 0=0.`
而对最终所有 $`n ≥ 1`，有

$`
(n p_n)\cdot \frac1n = p_n.
`

因此

$`p_n \to 0.`

这一步后面用来处理 $`1-p_n` 的幂和分母非零问题。

## 2. 证组合数乘幂的极限

引理（$`\binom nk p_n^k \to \frac{r^k}{k!}`）：
```lean
#check tendsto_choose_mul_pow_atTop
```

证明用渐近等价：
$`\binom nk \sim \frac{n^k}{k!}.`
因此
$`
\binom nk p_n^k
\sim
\frac{n^k}{k!}(p_n)^k
=
\frac{(n p_n)^k}{k!}.
`

由假设 $`n p_n \to r`，取 $`k` 次方得


$`
(n p_n)^k \to r^k.
`

再乘以常数 $`1/k!`，得到

$`
\frac{(n p_n)^k}{k!} \to \frac{r^k}{k!}.
`

最后用渐近等价保持极限，得到

$`
\binom nk (p_n)^k \to \frac{r^k}{k!}.
`

## 3. 主定理：补上 $`(1-p_n)^{n-k}` 的极限

主定理：

```lean
#check tendsto_choose_mul_pow_of_tendsto_mul_atTop
```

要证

$`
\binom nk (p_n)^k(1-p_n)^{n-k}
\to
e^{-r}\frac{r^k}{k!}.
`

把它看成两个因子的乘积：

$`
\binom nk (p_n)^k
\cdot
(1-p_n)^{n-k}.
`

第一个因子由第 2 步已经趋于

$`
\frac{r^k}{k!}.
`

所以只需证第二个因子

$`
(1-p_n)^{n-k} \to e^{-r}.
`

证明分几步：

### 3.1 最终 $`p_n<1/2`

由第 1 步 $`p_n\to 0`，最终有

$`
p_n < \frac12.
`

因此 $`1-p_n\neq 0`，可以安全地做幂减法。

### 3.2 把 $`n-k` 次幂拆成 $`n` 次幂和 $`k` 次幂

对最终所有 $`n\ge k`，有

$`
(1-p_n)^{n-k}
=
(1-p_n)^n \cdot \bigl((1-p_n)^k\bigr)^{-1}.
`

这是因为底 $`1-p_n` 非零。

### 3.3 证 $`(1-p_n)^n \to e^{-r}`

利用标准极限：

$`
(1+x_n)^n \to e^a
\quad\text{若}\quad
n x_n \to a.
`

这里取 $`x_n=-p_n`。由假设

$`
n(-p_n)=-(n p_n)\to -r.
`

所以

$`
(1-p_n)^n \to e^{-r}.
`

### 3.4 证 $`\bigl((1-p_n)^k\bigr)^{-1}\to 1`

因为 $`p_n\to 0`，所以

$`
1-p_n\to 1.
`

于是

$`
(1-p_n)^k\to 1^k=1,
`

其逆也趋于 $`1^{-1}=1`。

因此

$`
(1-p_n)^{n-k}
=
(1-p_n)^n \cdot \bigl((1-p_n)^k\bigr)^{-1}
\to
e^{-r}\cdot 1
=
e^{-r}.
`

## 4. 合并两个极限

由第 2 步：

$`
\binom nk (p_n)^k \to \frac{r^k}{k!}.
`

由第 3 步：

$`
(1-p_n)^{n-k}\to e^{-r}.
`

乘积的极限为

$`
\frac{r^k}{k!}\cdot e^{-r}
=
e^{-r}\frac{r^k}{k!}.
`

这就证明了主定理。
总结成一句话：

证明先把目标拆成“组合数乘 $`p_n^k`”和“$`(1-p_n)^{n-k}`”两个因子；前者用组合数的渐近等价 $`\binom nk\sim n^k/k!` 和假设 $`n p_n\to r` 处理；后者先把 $`n-k` 次幂拆成 $`n` 次幂与 $`k` 次幂逆，再用标准极限 $`(1-p_n)^n\to e^{-r}`，最后相乘得到泊松项极限。
