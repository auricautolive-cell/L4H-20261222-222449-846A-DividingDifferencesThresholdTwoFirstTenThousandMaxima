# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    The maximum set size in the threshold two problem of Erdős through ten thousand

## Original statement

    For a positive integer $n$, let $a(n)$ be the largest size of a subset $S$ of $\{1,\ldots,n\}$ such that for every $x,y\in S$ with $y-x\ge2$, the difference $y-x$ does not divide $y$. For every integer $1\le n\le10000$,
    $$a(n)=\left\lceil\frac n2\right\rceil+\left\lceil\frac{\lfloor\log_2 n\rfloor}{2}\right\rceil.$$

## Source or original work

    Seiichi Manyama reports this range and supplies the table in the OEIS. The construction is due to Paul Erdős. Earlier computations covered shorter intervals.

## Definitions and assumptions

    Consecutive elements are allowed. There is no requirement to keep all odd numbers. The logarithm has base $2$. Take its floor before dividing by $2$ and rounding up.
