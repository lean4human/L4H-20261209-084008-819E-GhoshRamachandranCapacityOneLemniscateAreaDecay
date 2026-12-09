# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ghosh–Ramachandran’s capacity-one lemniscate area decay question

## Original statement

    For every nonempty compact set $K\subset\mathbb C$ with logarithmic capacity $\operatorname{cap}(K)=1$, is the minimal unit-lemniscate area $A_n(K)$ always of one of the following two orders as $n\to\infty$?
    $$
    A_n(K)=\Theta(1/n)\qquad\text{or}\qquad A_n(K)=\Theta(1/\log n).
    $$
    Here $\Theta$ means upper and lower bounds by positive constant multiples of the indicated sequence for all sufficiently large integer degrees. The choice of order and the constants may depend on $K$.

## Source or original work

    Subhajit Ghosh and Koushik Ramachandran, “A note on the Erdős minimal area problem,” arXiv:2604.03036v3 (27 August 2026), DOI 10.1090/proc/17897. §4, p. 10, opening paragraph, final sentence (“It will be interesting to determine whether … or whether other rates are possible”). §1, p. 1, opening definitions and equations (1)–(2) for minimal area and logarithmic capacity.

## Definitions and assumptions

    For each integer $n\ge 1$, let $P_n(K)$ be the monic complex polynomials of degree $n$ with every zero in $K$, counting multiplicities. For $p\in P_n(K)$ write $\Lambda_p=\{z\in\mathbb C:|p(z)|<1\}$ and let $m$ denote planar Lebesgue measure. Define
    $$
    A_n(K)=\inf_{p\in P_n(K)}m(\Lambda_p).
    $$
    Use the equivalence of logarithmic capacity and transfinite diameter. For integers $s\ge 2$ put
    $$
    d_s(K)=\left(\sup_{(a_1,\ldots,a_s)\in K^s}\prod_{1\le i<j\le s}|a_i-a_j|\right)^{2/(s(s-1))}.
    $$
    The capacity-one hypothesis is $\lim_{s\to\infty}d_s(K)=1$. The logarithm in the rate is natural.
