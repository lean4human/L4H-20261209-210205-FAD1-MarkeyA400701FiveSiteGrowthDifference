# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Markey’s OEIS A400701 five-site lattice growth conjecture

## Original statement

    Let $a(n)$ be the five-site lattice count and $v_{p,q}(n)$ the fixed-radius circle vertex count defined below. Prove that for every pair of distinct points $p,q$ in the Euclidean plane and every natural number $n>1$,
    $$
    a(n)=v_{p,q}(n)+4n+7.
    $$

## Source or original work

    OEIS A400701, internal revision 31 dated 25 October 2026, third %F entry. The conjecture has no separate signature or date. The %A field credits Aidan Markey on 3 October 2026, and the TrureTuring dossier attributes the conjecture to Markey and records it in revision 30.

## Definitions and assumptions

    In axial coordinates each site of the triangular lattice has six neighbors, given by the displacements $(1,0),(0,1),(1,-1),(-1,0),(0,-1),(-1,1)$. The initial occupied set is $\{(0,0),(1,0),(2,0),(3,0),(4,0)\}$. At each step retain all occupied sites and simultaneously add every site with at least two occupied neighbors. The total after $n$ steps is $a(n)$ (OEIS A400701).
    
    For the circle process, start with $\{p,q\}$. At every step draw circles of radius $\lVert p-q\rVert$ centered at all current vertices. Adjoin all intersections of circles with distinct centers simultaneously, retaining the current vertices. The total number of distinct vertices after $n$ steps is $v_{p,q}(n)$ (OEIS A374338). Both processes use the same iteration index, with $n=0$ denoting the initial configuration.
