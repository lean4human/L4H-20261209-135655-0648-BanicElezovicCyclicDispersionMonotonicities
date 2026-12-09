# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Two monotonicity questions for cyclic multinomial dispersion (Banić–Elezović, Remark 3.12)

## Original statement

    For integers \(n\geq 3\) and \(N\geq 1\), let \((X_1,\ldots,X_n)\) count the outcomes of \(N\) independent trials in which each of the \(n\) bins has probability \(1/n\). Set \(X_{n+1}=X_1\) and define the cyclic total variation and its dispersion by
    \[
    d^c=\sum_{i=1}^{n}|X_{i+1}-X_i|,\qquad
    \sigma_c(n,N)=\sqrt{\frac{\operatorname{Var}(d^c)}{N}}.
    \]
    Do both of the following inequalities hold for every such pair \((n,N)\)?
    
    1. \(\sigma_c(n+1,N)\leq \sigma_c(n,N)\).
    2. \(\sigma_c(n,N)\leq \sigma_c(n,N+1)\).

## Source or original work

    Nikola Banić and Neven Elezović, Discrete total variation under the multinomial, Part 5: cyclic total variation, arXiv:2611.14735v1 (2026). Remark 3.12 (p. 15). The model and statistic are given in §2.1, Eq. (2.2) (p. 3), §2.5 (p. 7), and Corollary 3.5 (p. 11).

## Definitions and assumptions

    The variance is taken under the uniform multinomial law. A vector of nonnegative integer counts \((k_1,\ldots,k_n)\) with sum \(N\) has probability \(N!n^{-N}/\prod_{i=1}^{n}k_i!\), and all other count vectors have probability zero. In each comparison the other parameter is held fixed and the law uses the displayed bin count and sample size. The adjacent inequalities express weak monotonicity on the integer domains.
