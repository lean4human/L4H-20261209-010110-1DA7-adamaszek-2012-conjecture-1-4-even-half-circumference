# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Adamaszek’s Conjecture 1.4 on the denominator for cylinders of circumference 4n

## Original statement

    Let $P_m$ be the path on $m$ vertices and $C_{4n}$ the cycle on $4n$ vertices. For a finite graph $G$, let $Z(G)=\sum_{I}(-1)^{|I|}$, where $I$ runs over all independent vertex sets of $G$, including the empty set. This is $1-\chi(\operatorname{Ind}(G))$. Write $f_{4n}(t)=\sum_{m\geq 0}Z(P_m\mathbin{\square} C_{4n})t^m$, where $\square$ is the Cartesian graph product. For every integer $n\geq 0$, does there exist a polynomial $h_{4n}(t)$ such that
    
    $$f_{4n}(t)=\frac{h_{4n}(t)}{(1-t^2)\prod_{i=1}^{n}(1-t^{2(4n-3i)})}.$$
    
    The displayed denominator may have common factors with the numerator.

## Source or original work

    Michal Adamaszek, Hard squares on cylinders revisited, arXiv:1202.1655v2 (16 April 2012). §1, Conjecture 1.4, second formula, printed pp. 2–3. §3, p. 4, specifies the empty graphs.

## Definitions and assumptions

    $m,n$ are nonnegative integers. The source takes $P_0$ and $C_0$ to be empty graphs. An empty product equals 1. The rational expression is interpreted at the origin as a formal power series.
