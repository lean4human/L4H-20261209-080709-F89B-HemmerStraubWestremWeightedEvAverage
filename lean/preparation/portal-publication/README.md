# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hemmer–Straub–Westrem Conjecture 6.1 on weighted Ev character averages

## Original statement

    For a partition $\lambda\vdash n$, let $m_j$ be the multiplicity of its part $j$ and let $z_\lambda=\prod_{j=1}^n j^{m_j}m_j!$. Form the multiset $\operatorname{Ev}(\lambda)$ by independently replacing each occurrence of a part $a$ by $2a$ or by two parts $(a,a)$, then sorting the parts. Count coincident outcomes with multiplicity. Let $R_3(2n)$ be the set of partitions of $2n$ into at most three parts, each even. Here $\ell(\rho)$ is the number of parts of $\rho$, and $\chi^\mu_\rho$ is the irreducible character of the symmetric group $S_{2n}$ indexed by $\mu$, evaluated at cycle type $\rho$.
    
    For every integer $n\ge 1$, prove the two equalities
    
    $$
    \sum_{\lambda\vdash n}\frac{1}{z_\lambda}
    \sum_{\rho\in\operatorname{Ev}(\lambda)}\sum_{\mu\in R_3(2n)}
    (-1)^{\ell(\rho)}\chi^\mu_\rho
    =
    \sum_{\lambda\vdash n}\frac{1}{z_\lambda}
    \sum_{\rho\in\operatorname{Ev}(\lambda)}\chi^{(n,n)}_\rho
    =
    \begin{cases}
    \binom{n/2+2}{2},& n\text{ even},\\
    0,& n\text{ odd}.
    \end{cases}
    $$

## Source or original work

    David J. Hemmer, Armin Straub, and Karlee J. Westrem, New Identities in the Character Table of Symmetric Groups involving Riordan Numbers, arXiv:2509.02796v1 (2025). §6, p. 12, Conjecture 6.1, equation (6.1).

## Definitions and assumptions

    The outer sums range over all partitions of the same positive integer $n$. The sign uses the number of parts of the resulting cycle type. The Lean target evaluates the characters by the three-variable Frobenius coefficient formula (Lemma 3.1 and equation (5.2)), with $\mu$ padded with zeros to length three and $(n,n)$ represented by $(n,n,0)$. The cycle lists can be used before sorting because the power-sum product is invariant under reordering. The averages take values in $\mathbb Q$.
