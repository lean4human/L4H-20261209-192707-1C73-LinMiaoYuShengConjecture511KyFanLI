# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Unique maximizers of the Ky Fan 2- and 3-norms of graph LI-matrices (Lin–Miao–Yu–Sheng Conjecture 5.11)

## Original statement

    For each admissible pair $(n,m)$ and each $k\in\{2,3\}$, the conjecture asserts that every graph $G$ under the stated assumptions satisfies
    $$
    \|LI(G)\|_{F_k}\le \|LI(G_{m,n})\|_{F_k},
    $$
    with equality if and only if $G$ is isomorphic to $G_{m,n}$. Thus the conjecture asserts a unique maximizer up to isomorphism separately for each of the two norms.

## Source or original work

    Zhen Lin, Lianying Miao, Guanglong Yu and Han Sheng. On the Ky Fan k-norm of the LI-matrix of graphs. arXiv:2012.11162v2, 25 May 2022. arXiv:2012.11162v2, §5, Conjecture 5.11, printed and PDF p. 20. The definitions of the LI-matrix and its Ky Fan k-norm are in §1, p. 3. The comparison graph is described in §2, p. 4, and drawn in Figure 2.1 on p. 6.

## Definitions and assumptions

    Let $n$ and $m$ be natural numbers with $n\le m\le 2n-3$, and let $G$ be a connected simple undirected graph with $n$ vertices and $m$ edges. Its adjacency and degree matrices are $A(G)$ and $D(G)$, and $LI(G)=D(G)-A(G)-\frac{2m}{n}I_n$. Write $\|M\|_{F_k}=\sum_{i=1}^k\sigma_i(M)$ for the Ky Fan $k$-norm, with singular values in nonincreasing order and counted with multiplicity.
    
    Construct $G_{m,n}$ on vertices $0,\ldots,n-1$ by joining vertex $0$ to every other vertex and adding the edges $\{1,j\}$ for $2\le j\le m-n+2$. This gives $m-n+1$ triangles sharing the edge $\{0,1\}$ and $2n-m-3$ pendant vertices attached to vertex $0$, as required by the stated vertex and edge counts and Figure 2.1.
