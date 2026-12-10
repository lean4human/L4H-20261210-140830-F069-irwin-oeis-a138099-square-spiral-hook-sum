# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Irwin’s square spiral hook-sum conjecture (OEIS A138099)

## Original statement

    For $k\ge 0$ let $S(k)=\sum_{i=1}^{k}\lceil i/2\rceil$, with $S(0)=0$. A sequence $a:\mathbb{N}\to\mathbb{N}$ follows OEIS A138099 if
    $$
    a(S(k-1)+j)=j+\lfloor k/2\rfloor
    \quad\text{for } k\ge 1,\quad 1\le j\le \lceil k/2\rceil.
    $$
    
    Let $p_0=(0,0)$ in the integer grid. Walk in unit steps, cycling through west, south, east and north. Take $1,1,2,2,3,3,\ldots$ steps in the successive legs. Let $p_n$ be the position after $n$ steps. The spiral diagrams satisfy $T_0=\varnothing$ and $T_{n+1}=T_n\cup\{p_n\}$ for $n\ge 0$.
    
    In a finite cell set $D\subseteq\mathbb{Z}^2$, the hook of a cell consists of the cell itself, every occupied cell strictly to its right in its row, and every occupied cell strictly below it in its column. Let $H(D)$ be the sum of the hook lengths of all cells of $D$, so $H(\varnothing)=0$.
    
    Prove that both sequences exist and that for every pair $a,(T_n)_{n\ge 0}$ satisfying the definitions above and every integer index $n\ge 1$,
    $$
    a(n)=H(T_n)-H(T_{n-1}),
    $$
    where the difference is taken in $\mathbb{Z}$.

## Source or original work

    Benedict W. J. Irwin, OEIS A138099, revision 26, FORMULA, May 14, 2016. The entry is credited to Paul Curtz.

## Definitions and assumptions

    The value $a(0)$ is arbitrary. The horizontal coordinate increases eastward and the vertical coordinate increases southward.
