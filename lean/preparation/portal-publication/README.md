# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Godsil and McKay’s conjecture on one-row extensions of cyclic Latin rectangles with height at most one fifth of the width

## Original statement

    For a positive integer $n$ and a nonnegative integer $k$ with $5k\le n$, let $M(k,n)$ be the cyclic $k\times n$ Latin rectangle whose entry in row $i$ and column $j$ is $(i+j)\bmod n$, using zero-based labels for rows, columns, and symbols. Let $E(k,n)$ count the ways to append one row to $M(k,n)$ so that each row is a permutation of the $n$ symbols and each column has distinct entries.
    
    Define
    
    $$
    \begin{aligned}
    P(k,n)={}&\frac{k}{2n}+\frac{k(3k-1)}{6n^2}
    +\frac{k(8k^2-6k+1)}{12n^3}\\
    &+\frac{k(55k^3-70k^2+35k-8)}{60n^4},\\
    F(k,n)={}&n!\left(1-\frac{k}{n}\right)^n\exp\bigl(P(k,n)\bigr).
    \end{aligned}
    $$
    
    Does there exist a real constant $C>0$ and a natural number $N$ such that for every positive integer $n\ge N$ and every nonnegative integer $k$ with $5k\le n$, the following two bounds hold?
    
    $$
    \begin{aligned}
    F(k,n)\exp\!\left(-C\left(\frac{k}{n}\right)^5\right)&\le E(k,n),\\
    E(k,n)&\le F(k,n)\exp\!\left(C\left(\frac{k}{n}\right)^5\right).
    \end{aligned}
    $$

## Source or original work

    C. D. Godsil and Brendan D. McKay, Asymptotic Enumeration of Latin Rectangles, Journal of Combinatorial Theory, Series B 48(1) (1990), pp. 19–44. DOI 10.1016/0095-8956(90)90128-M. Printed p. 42 (PDF page 24), Conjecture A, the clause extending Theorem 7.2 on cyclic one-row extensions.

## Definitions and assumptions

    Rows, columns, and symbols are labelled. The first $k$ rows are fixed in order, and the new row is appended last. The same $C$ and $N$ must work for all eligible heights, including fixed heights. At $k=0$ the starting rectangle is empty, so $E(0,n)=n!$.
