# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Joshi and Rust’s Conjecture 3.19 on the First Longest Monochromatic Progressions at Fibonacci Differences

## Original statement

    Let $F_0=0$, $F_1=1$ and $F_{m+2}=F_{m+1}+F_m$. Let $f=010010100100101\ldots$ be the zero-indexed Fibonacci word, the fixed point of the substitution $0\mapsto01$, $1\mapsto0$.
    
    For each positive integer $d$, let $A(d)$ be the greatest positive integer $\ell$ such that $f_j=f_{j+d}=\cdots=f_{j+(\ell-1)d}$ for some $j\ge0$, allowing either symbol. Let $i(d)$ be the least $j\ge0$ at which a progression of length $A(d)$ starts.
    
    Prove or disprove that for every integer $n\ge1$,
    $$i(F_{2n+1})=F_{2n+3}-2,\qquad i(F_{2n})=F_{4n}-1.$$

## Source or original work

    §3.4.2, p. 12, Conjecture 3.19 of arXiv:2501.05830v2. Definitions 2.2–2.5 fix the progression conventions, §3.4.1 fixes the Fibonacci numbering, and Joshi’s comment on OEIS A364648 of 25 January 2025 specifies n ≥ 1.

## Definitions and assumptions

    $n$ is a positive integer. Word positions start at zero, and both symbols are allowed in the maximum and in the least-start search. By Corollary 4.9, the maximum length is finite and attained at the Fibonacci differences in the statement.
