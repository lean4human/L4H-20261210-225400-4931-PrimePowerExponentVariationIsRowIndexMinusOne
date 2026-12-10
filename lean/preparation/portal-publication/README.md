# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    De Vlieger’s conjecture on the total variation of prime-power exponent rows

## Original statement

    Let $p_k$ be the $k$th prime, starting with $p_1=2$. For each positive integer $n$, generate the row by the recurrence
    
    $$T(n,1)=n,\qquad T(n,k)=\left\lfloor \log_{p_k}\!\left(p_{k-1}^{\,T(n,k-1)}\right)\right\rfloor\quad(k\ge 2).$$
    
    The row consists of the terms before the first zero. Write $L_n$ for the number of retained terms and set
    
    $$S_n=\sum_{k=1}^{L_n-1}\bigl|T(n,k+1)-T(n,k)\bigr|.$$
    
    Prove that $n-S_n=1$ for every positive integer $n$.

## Source or original work

    Michael De Vlieger, OEIS A347285. COMMENTS, conjecture dated August 27, 2021. The row is defined in NAME and FORMULA.

## Definitions and assumptions

    The row index is positive. A one-term row has empty sum $S_n=0$. Evaluate $n-S_n$ in $\mathbb{Z}$. The OEIS convention for row zero is $T(0,1)=0$.
