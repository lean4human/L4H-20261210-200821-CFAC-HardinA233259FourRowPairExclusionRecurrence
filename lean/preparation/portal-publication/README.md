# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Hardin’s recurrence for four-row six-colour arrays with antidiagonal exclusions (OEIS A233259)

## Original statement

    Does the array count satisfy the following empirical recurrence for every integer $n>8$?
    
    $$a(n)=160a(n-1)-6144a(n-2)+86016a(n-3)-393216a(n-4).$$

## Source or original work

    R. H. Hardin, The On-Line Encyclopedia of Integer Sequences, A233259 (entry dated 6 December 2013). OEIS A233259, NAME, OFFSET (1,1) and FORMULA, which reads “Empirical: a(n) = 160*a(n-1) -6144*a(n-2) +86016*a(n-3) -393216*a(n-4) for n>8.”

## Definitions and assumptions

    For each positive integer $n$, let $a(n)$ be the number of functions
    $$A:\{0,1,2,3\}\times\{0,\ldots,n-1\}\to\{0,1,2,3,4,5\}$$
    satisfying the following conditions.
    
    - $A(0,0)=0$.
    - For each horizontal pair of cells $(r,j),(r,j+1)$ with $0\le r<4$ and $0\le j<n-1$, and each antidiagonal pair $(r,j+1),(r+1,j)$ with $0\le r<3$ and $0\le j<n-1$, the two entries differ and their sum is different from $5$.
    - Strict row-major order compares cell ranks $rn+j$. Every occurrence of $2$, $3$ or $4$ has an earlier occurrence of $1$, and every occurrence of $3$ has an earlier occurrence of $2$. Colours may be absent.
    
    Count each array satisfying these conditions once. The sequence starts at width $1$. The recurrence is an equality over the integers.
