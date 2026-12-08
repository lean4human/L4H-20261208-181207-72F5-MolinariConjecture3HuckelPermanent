# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Molinari’s Conjecture 3 on Hückel permanents of honeycomb triangles and trapezia

## Original statement

    Prove or disprove the two assertions of Conjecture 3 for all sizes and independent row weights.
    
    - For every $n\ge 0$, $\operatorname{per} H_n(\mathbf{x},\mathbf{y})=\det H_n(\mathbf{x},\mathbf{y})$.
    - For every $0\le k\le n$, $\operatorname{per} H_{k,n}(\mathbf{x},\mathbf{y})=\det H_{k,n}(\mathbf{x},\mathbf{y})$.
    
    The second assertion implies the first by taking $k=0$, since $H_{0,n}=H_n$.

## Source or original work

    Luca Guido Molinari. Graphene nanocones and Pascal matrices – some determinantal conjectures –. arXiv:2206.14428v2, 21 August 2022. §6, Conjecture 3, p. 10.

## Definitions and assumptions

    Let $n$ be a nonnegative integer. The triangle has source rows $m=0,\ldots,n$ with $2m+1$ sites in row $m$, numbered from $0$ to $2m$. The two sequences of row weights $(x_m)$ and $(y_m)$ are independent free parameters. Complex weights include the Bloch boundary factors from the paper, and real weights are allowed. The Lean target states the algebraic identity over any commutative ring.
    
    In $H_n$, the row-$0$ diagonal block is the single entry $x_0+y_0$. For each $m>0$, the diagonal block $T_m$ has $1$ at $(i,j)$ when $|i-j|=1$, $y_m$ at $(0,2m)$, $x_m$ at $(2m,0)$, and zero elsewhere. For $1\le m\le n$, the block from matrix row $m$ to column $m-1$ is $R_m$, with $1$ at $(2a+1,2a)$ for $0\le a<m$ and zero elsewhere. The opposite block is $R_m^{\mathsf T}$. All other blocks are zero.
    
    For $0\le k\le n$, $H_{k,n}$ is the principal submatrix on source rows $k,\ldots,n$. It deletes the first $k^2$ matrix rows and columns of $H_n$ and has size $(n+1)^2-k^2$. The retained weights keep their source row labels.
