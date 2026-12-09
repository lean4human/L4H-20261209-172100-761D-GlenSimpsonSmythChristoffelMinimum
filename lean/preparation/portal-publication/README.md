# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Glen–Simpson–Smyth Open Problem 1 on Christoffel attainment of the Lyndon-factor minimum

## Original statement

    For a finite word $w$, let $L(w)$ be the number of distinct Lyndon factors of $w$. Write $c_{p,n}$ for the lower Christoffel word of slope $p/n$ over $\{0,1\}$ with $0<1$.
    
    Is it true that for every integer $n\ge 2$ there is an integer $p$ with $0<p<n$ and $\gcd(p,n)=1$ such that
    $$
    L(c_{p,n}) \le L(w)
    $$
    for every length-$n$ Lyndon word $w$ over any finite totally ordered alphabet?

## Source or original work

    Amy Glen, Jamie Simpson, and W. F. Smyth, Counting Lyndon Factors, arXiv:1701.00928v1, 4 January 2017. DOI 10.37236/6915. §6, Open Problem 1, p. 9, final question on minimum attainment.

## Definitions and assumptions

    A Lyndon word is a nonempty word that is strictly lexicographically smaller than each rotation obtained by moving a nonempty proper prefix to the end. A factor is a contiguous subword. Distinct factors count once each according to their letters, including single letters and the whole word when it is Lyndon.
    
    For the indicated coprime $p,n$, the letter of $c_{p,n}$ at index $0\le i<n$ is
    $$
    \left\lfloor\frac{(i+1)p}{n}\right\rfloor-\left\lfloor\frac{ip}{n}\right\rfloor.
    $$
