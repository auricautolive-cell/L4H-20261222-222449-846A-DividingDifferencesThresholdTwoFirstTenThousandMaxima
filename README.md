# The maximum set size in the threshold two problem of Erdős through ten thousand

## Original statement

For a positive integer $n$, let $a(n)$ be the largest size of a subset $S$ of $\{1,\ldots,n\}$ such that for every $x,y\in S$ with $y-x\ge2$, the difference $y-x$ does not divide $y$. For every integer $1\le n\le10000$,
$$a(n)=\left\lceil\frac n2\right\rceil+\left\lceil\frac{\lfloor\log_2 n\rfloor}{2}\right\rceil.$$

## Source or original work

Seiichi Manyama reports this range and supplies the table in the OEIS. The construction is due to Paul Erdős. Earlier computations covered shorter intervals.

## Definitions and assumptions

Consecutive elements are allowed. There is no requirement to keep all odd numbers. The logarithm has base $2$. Take its floor before dividing by $2$ and rounding up.

[Portal preparation and Lean input](lean/preparation/portal-publication/README.md)

## Original paper

Largest sets avoiding differences that divide the larger element at threshold two

https://raw.githubusercontent.com/oeis/oeisdata/40ecb6c02197ffb0e02d362bfb872bcc77d8399b/seq/A403/A403639.seq

Paper 6b2acebea14114b4401be538 / 3 / root

SHA-256: a90bc9e7cad4db8880cd871bff3dd4544fa3fbfc08dab30ff53900ff85f89014

OEIS A403639, revision seventeen, lines 5, 7 and 10, finite range in the parenthesis and linked table

%N A403639 Maximum size of a subset S of {1,...,n} such that y - x does not divide y whenever x, y are in S and y - x >= 2.
%C A403639 This is the extremal function considered in Erdős Problem 635 (case t = 2).
%H A403639 Seiichi Manyama, <a href="/A403639/b403639.txt">Table of n, a(n) for n = 1..10000</a>
%H A403639 Thomas F. Bloom, <a href="https://www.erdosproblems.com/635">Erdős Problem 635</a>, Erdős Problems.
%F A403639 a(n) >= ceiling(n/2) + ceiling(A000523(n)/2).
%F A403639 Conjecture: a(n) = ceiling(n/2) + ceiling(A000523(n)/2) (holds for n <= 10000).
