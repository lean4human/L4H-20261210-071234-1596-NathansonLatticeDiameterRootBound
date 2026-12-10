# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Nathanson’s Problem 3 on an exact root bound for lattice diameters

## Original statement

    For integers $h,k\ge 2$ and $n\ge 1$, let
    $$
    \mathcal R_{\mathbb Z}(h,k)=\{\,|hA| \mid A\subseteq\mathbb Z,\ |A|=k\,\}.
    $$
    Let $N(h,k)$ and $N_n(h,k)$ be the least positive integers $D$ that satisfy the first and second equalities below, respectively.
    
    $$
    \begin{aligned}
    \mathcal R_{\mathbb Z}(h,k)
      &= \{\,|hA| \mid A\subseteq[0,D]\cap\mathbb Z,\ |A|=k\,\},\\
    \mathcal R_{\mathbb Z}(h,k)
      &= \{\,|hA| \mid A\subseteq[0,D]^n\cap\mathbb Z^n,\ |A|=k\,\}.
    \end{aligned}
    $$
    
    Prove or disprove that for all such $h,k,n$,
    $$
    N_n(h,k)\le N(h,k)^{1/n}.
    $$

## Source or original work

    Melvyn B. Nathanson, A problem on sumset sizes of sets of lattice points, arXiv:2607.20571v1 (2026), DOI 10.48550/arXiv.2607.20571. Problem 3, printed and PDF p. 3.

## Definitions and assumptions

    The ordinary sumset $hA$ consists of the sums of exactly $h$ elements of $A$, with repetitions allowed. The interval and cube include both endpoints in each coordinate, and addition in $\mathbb Z^n$ is coordinatewise. The minimum in each definition is taken over bounds that realize the entire range. The right-hand side of the proposed inequality is the exact real $n$th root.
