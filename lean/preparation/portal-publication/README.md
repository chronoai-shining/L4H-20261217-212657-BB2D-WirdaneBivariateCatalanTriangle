# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Wirdane’s bivariate Catalan triangle identity

## Original statement

    Prove that for every integer $n\ge 1$ and $0\le k\le n$, the following identity holds in $\mathbb{N}[q,p]$.
    
    $$
    C_{n,k}(q,p)=\sum_{\pi\in S'_{n,k}(312)}q^{\operatorname{inv}(\pi)}p^{\operatorname{coinv}(\pi)}.
    $$

## Source or original work

    Wirdane Youssouf, Combinatorial Study of the q-Catalan Triangle and Its Generalizations, arXiv 2605.14682v1, 14 May 2026. Section 5, Conjecture 5.4, p. 7, and Section 9, item (1), p. 9.

## Definitions and assumptions

    A permutation of $\{1,\ldots,n\}$ avoids $312$ if there are no $a<b<c$ with $\pi_b<\pi_c<\pi_a$. By Definition 3.1, $S'_{n,k}(312)$ consists of the $312$-avoiding permutations whose maximum $n$ occurs at a position at most $k+1$. An inversion is a pair $a<b$ with $\pi_a>\pi_b$. Set $\operatorname{coinv}(\pi)=\binom n2-\operatorname{inv}(\pi)$.
    
    In Definition 5.1, the initial entries are $C_{0,0}(q,p)=1$ and $C_{n,0}(q,p)=q^{\binom n2}$ for $n\ge 1$. For $1\le k<n$ the recurrence is
    
    $$
    C_{n,k}(q,p)=C_{n,k-1}(q,p)+q^{n-k-1}p^k C_{n-1,k}(q,p).
    $$
    
    Use zero for $k>n$. At $k=n\ge 1$, use $C_{n,n}(q,p)=C_{n,n-1}(q,p)$, the diagonal convention of Remark 2.3 applied to Definition 5.1.
