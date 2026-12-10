# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Copeland’s polynomial content conjecture for OEIS A131758

## Original statement

    For every integer $n\ge 0$, the coefficients $a(n,0),\ldots,a(n,n)$ of $P_n(t)$ are integers. Copeland conjectured that for every $n\ge 1$ the nonnegative greatest common divisor of all these coefficients equals the number of positive divisors of $n$ that are at most $\sqrt n$. In symbols,
    $$
    \gcd_{0\le m\le n}|a(n,m)|=\#\bigl\{d\in\mathbb{Z}_{>0}\colon d\mid n,\ d^2\le n\bigr\}.
    $$
    The source also writes this divisor count as $\mathrm{A060872}(n)/n$.

## Source or original work

    Tom Copeland, The On-Line Encyclopedia of Integer Sequences, A131758, archived revision 48. COMMENTS, “Conjecture for the polynomial array,” in the comment signed by Tom Copeland on 9 September 2008. The preceding two displays and FORMULA give the coefficients.

## Definitions and assumptions

    Let $n$ be a nonnegative integer and $0\le m\le n$. Use the ordinary Laguerre polynomial $L_n$ and the rational coefficient formula from A131758.
    $$
    \begin{aligned}
    L_n(x)&=\sum_{j=0}^{n}(-1)^j\binom{n}{j}\frac{x^j}{j!},\\
    a(n,m)&=(-1)^n n!\sum_{k=0}^{m}(-1)^k\binom{n+1}{k}L_n(m-k+1),\\
    P_n(t)&=\sum_{m=0}^{n}a(n,m)t^m.
    \end{aligned}
    $$
    The coefficient row includes both the degree-zero and degree-$n$ coefficients.
