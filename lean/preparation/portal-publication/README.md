# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Minimum projection volume ratio of nested convex bodies

## Original statement

    For each $d$, $\ell$ and $t$ as above, what is the least value of $\operatorname{vol}_d(P_EK)/\operatorname{vol}_d(P_EL)$ over all such pairs and subspaces?
    
    The target gives the exact minimum as $a^d$, where $a$ is the unique solution in $[0,1]$ of
    $$
    t=\sum_{j=d}^{d+\ell}\binom{d+\ell}{j}a^j(1-a)^{d+\ell-j}.
    $$
    Thus every admissible pair and projection has ratio at least $a^d$, and for each choice of $d$, $\ell$ and $t$ some admissible pair and projection attain it. The formula comes from a section-volume argument for the question posed in the cited paper.

## Source or original work

    Timo Simnacher, Jakub Czartowski, Konrad Szymański, Karol Życzkowski (2021). Confident entanglement detection via the separable numerical range. Appendix C, page ten, the geometric question immediately before Proposition Ten.

## Definitions and assumptions

    Let $d,\ell\ge 1$ be integers and $t\in[0,1]$. Consider all compact convex sets $K\subseteq L\subseteq\mathbb R^{d+\ell}$ with $\operatorname{vol}_{d+\ell}(L)>0$ and $\operatorname{vol}_{d+\ell}(K)/\operatorname{vol}_{d+\ell}(L)=t$. Consider every $d$-dimensional linear subspace $E$ and its orthogonal projection $P_E$. Write $\operatorname{vol}_{d+\ell}$ for ambient Euclidean volume and $\operatorname{vol}_d$ for intrinsic Euclidean volume on $E$. Positive volume of $L$ ensures positive volume of $P_EL$.
