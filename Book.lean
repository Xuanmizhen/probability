import VersoManual
import Book.Introduction
import Book.Distributions
import Book.Moments
import Book.Gaussian
import Book.Appendix

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

set_option pp.rawOnError true

#doc (Manual) "Lean 中的概率论与数理统计" =>

%%%
authors := ["玄米真"]
%%%

这是一本简单介绍概率论与数理统计以及 Lean 中的实现的书，尚未完成。目前内容还非常粗糙，仅供参考。

{include 1 Book.Introduction}

{include 1 Book.Distributions}

{include 1 Book.Moments}

{include 1 Book.Gaussian}

{include 1 Book.Appendix}
