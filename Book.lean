module
public import VersoManual
public import Book.Introduction
public import Book.ConditionalProbability
public import Book.Distributions
public import Book.Moments
public import Book.Appendix

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

set_option pp.rawOnError true

#doc (Manual) "Lean 中的概率论" =>

%%%
authors := ["玄米真"]
%%%

这是一本简单介绍概率论以及 [Lean](https://lean-lang.org) 中的实现的书，尚未完成。目前内容还非常粗糙，仅供参考。

实际上，作者也还在一边学习一边补充这里的内容。如果你正在系统地学习 Lean 中的概率论，目前我更推荐游戏
[Probability Game](https://lean.mathematik.uni-freiburg.de/pg/)。这个游戏并不像很多游戏那样直接在
[Lean Game Server](https://adam.math.hhu.de) 上，但是在 Lean Game Server 的网页上的 External Lean Games 部分提到了这个游戏。

[作者主站在这里](https://xuanmizhen.com)

{include 1 Book.Introduction}

{include 1 Book.ConditionalProbability}

{include 1 Book.Distributions}

{include 1 Book.Moments}

{include 1 Book.Appendix}
