# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Edge-set submodularity of the spectral degree exponent

## Original statement

    Let $G$ and $H$ be simple undirected unweighted graphs on the same finite vertex set $V$. Let $U$ and $I$ be the graphs on $V$ with edge sets $E(G)\cup E(H)$ and $E(G)\cap E(H)$, respectively. For each $K\in\{G,H,U,I\}$, assume that $K$ is nonregular and has a finite spectral degree exponent $q_K\ge 2$. This exponent satisfies
    
    $$
    \lambda_1(K)=\left(\frac{1}{|V|}\sum_{v\in V}d_K(v)^{q_K}\right)^{1/q_K},
    $$
    
    where $d_K(v)$ is the degree of $v$ and $\lambda_1(K)$ is the largest eigenvalue of the adjacency matrix of $K$.
    
    Does the submodular inequality
    
    $$
    q_U+q_I\le q_G+q_H
    $$
    
    hold for every such choice of $V$, $G$, $H$, and exponents?

## Source or original work

    Massimo A. Achterberg and Piet Van Mieghem, The spectral degree exponent of a graph, arXiv:2502.01815v1 (2025). DOI 10.48550/arXiv.2502.01815. §7, p. 15, final paragraph.

## Definitions and assumptions

    Each of the four graphs is nonregular and has a spectral degree exponent in $[2,\infty)$. The vertex set $V$ is shared by all four graphs, and isolated vertices are allowed.
