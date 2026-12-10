# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Ianakiev’s conjecture on odd non-unitary divisor power sums (OEIS A319927)

## Original statement

    Let $a(n)$ be OEIS A319927, the sequence of positive integers for which the sum of the squares of the odd non-unitary divisors is positive and divides the sum of the squares of all non-unitary divisors. Ianakiev conjectured that for every $n\ge 1$ and every integer $p\ge 0$, the sum of the $p$-th powers of the odd non-unitary divisors of $a(n)$ divides the sum of the $p$-th powers of all its non-unitary divisors.

## Source or original work

    Ivan N. Ianakiev, The On-Line Encyclopedia of Integer Sequences, A319927 (2 October 2018). COMMENTS, first item, beginning “Conjecture: For any nonnegative integer power p”. NAME defines the sequence and OFFSET gives the first index. PROG, PARI isok, supplies the nonzero odd square sum condition.

## Definitions and assumptions

    For $k\ge 1$, a positive divisor $d$ of $k$ is non-unitary when $\gcd(d,k/d)>1$. Write $D(k)$ for the set of these divisors and $D_{\mathrm{odd}}(k)$ for its odd elements. For $p\ge 0$ put
    
    $$S_p(k)=\sum_{d\in D(k)}d^p,\qquad O_p(k)=\sum_{d\in D_{\mathrm{odd}}(k)}d^p.$$
    
    Sequence membership means $k>0$, $O_2(k)>0$, and $O_2(k)\mid S_2(k)$. The conjecture asserts $O_p(k)\mid S_p(k)$ for each such $k$ and every $p\ge 0$.
