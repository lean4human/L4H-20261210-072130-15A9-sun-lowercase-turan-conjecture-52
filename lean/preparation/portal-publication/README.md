# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Sun’s Conjecture 5.2 on strict Turán inequalities for the lowercase Apéry-like sequences

## Original statement

    Let $g_n(x)$ and $v_n(x)$ be the sequences defined by the initial values and recurrences given in the assumptions. The conjecture asserts that for every integer $n\ge 1$,
    $$
    g_n(x)^2>g_{n-1}(x)g_{n+1}(x) \qquad\text{for every real }x\le -1,
    $$
    and
    $$
    v_n(x)^2>v_{n+1}(x)v_{n-1}(x) \qquad\text{for every real }x\le -\tfrac{1}{8} .
    $$

## Source or original work

    Zhi-Hong Sun, Generalizations of the Christoffel-Darboux formula and congruences involving Apéry-like numbers, arXiv:2608.13192v1 (13 August 2026), DOI 10.48550/arXiv.2608.13192. §5, Conjecture 5.2, p. 37.

## Definitions and assumptions

    For every real $x$, the initial values are
    $$
    g_0(x)=v_0(x)=1,\qquad g_1(x)=\frac{x+1}{2},\qquad v_1(x)=x.
    $$
    For every integer $n\ge 1$, the recurrences are
    $$
    \begin{aligned}
    (n+1)^2g_{n+1}(x)&=\left(2n(n+1)+\frac{x+1}{2}\right)g_n(x)-n^2 g_{n-1}(x),\\
    (n+1)^3v_{n+1}(x)&=(2n+1)\bigl(n(n+1)+x\bigr)v_n(x)-n^3 v_{n-1}(x).
    \end{aligned}
    $$
