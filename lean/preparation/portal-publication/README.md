# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Maximum normalized volume at a fixed leading coefficient of a trinomial Ehrhart numerator

## Original statement

    For each integer $b\ge 2$, consider all lattice polytopes $P$ whose Ehrhart $h^*$-polynomial has the form
    $$
    h_P^*(t)=1+at^k+bt^{2k}
    $$
    for integers $a\ge 1$ and $k\ge 2$. The exponent $k$ and the dimension of $P$ may vary. Determine the exact maximum $M(b)$ of the normalized volume $\operatorname{vol}(P)$ over this class. Give an explicit rule for $M(b)$, prove that every such polytope satisfies $\operatorname{vol}(P)\le M(b)$, and prove that for every $b\ge 2$ some such polytope attains equality.

## Source or original work

    Akiyoshi Tsuchiya, Scott-type inequalities for trinomial h-star polynomials, arXiv preprint, version one, posted on 26 October 2026. Section Four, printed and PDF page fifteen, the discussion immediately after Example Four dot Five. Section One, page one, defines the Ehrhart numerator and normalized volume.

## Definitions and assumptions

    In coordinates of its affine lattice, a $d$-dimensional lattice polytope $P$ is the full-dimensional convex hull of finitely many points of $\mathbb{Z}^d$ in $\mathbb{R}^d$. The Ehrhart $h^*$-polynomial is defined by
    $$
    \sum_{m\ge 0}\lvert mP\cap\mathbb{Z}^d\rvert t^m = \frac{h_P^*(t)}{(1-t)^{d+1}}.
    $$
    The normalized volume is $d!$ times the Euclidean volume in these coordinates and equals $h_P^*(1)$.
