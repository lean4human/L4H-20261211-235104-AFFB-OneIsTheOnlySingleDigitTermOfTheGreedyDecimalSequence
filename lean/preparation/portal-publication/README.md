# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is one the only single-digit term of OEIS A359482?

## Original statement

    Let $D(x)$ be the decimal digit string of a positive integer $x$, written without leading zeros. The sequence A359482 starts with $a(1)=1$. For each integer $n\ge 1$, let $a(n+1)$ be the least positive integer $y$ outside $\{a(1),\ldots,a(n)\}$ for which $D(a(n)+y)$ occurs as a contiguous substring of the string formed by appending $D(y)$ to $D(a(n))$.
    
    Prove that the initial $1$ is the only single-digit term. Equivalently, $a(1)=1$ and
    $$
    \forall n\in\mathbb{N},\quad n\ge 2 \implies a(n)\ge 10.
    $$

## Source or original work

    Maximilian F. Hasler, first part of the conjecture in his comment of July 3, 2023, in the Comments section of OEIS entry A359482. Eric Angelini and Hans Havermann are credited for the sequence.

## Definitions and assumptions

    The sequence is indexed from one and has distinct positive integer terms. Digits are read from most significant to least significant, and concatenation puts the current term first.
