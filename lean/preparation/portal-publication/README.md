# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Gallai’s Path Decomposition Conjecture

## Original statement

    Can every finite connected simple graph $G$ on $n$ vertices be decomposed into at most $\lceil n/2\rceil$ simple paths? The conjecture asks for paths $P_1,\ldots,P_k$ in $G$ with $k\leq \lceil n/2\rceil$ and the following edge partition.
    
    $$E(G)=\bigsqcup_{i=1}^{k} E(P_i)$$
    
    Each path has no repeated vertices. Distinct paths may share vertices, and every edge of the graph must occur in exactly one path. An edge cover by paths can use an edge more than once. A vertex cover by paths only requires the vertices to be covered. A decomposition into paths and cycles also permits cycles as pieces.

## Source or original work

    Paul Erdős, Some unsolved problems in graph theory and combinatorial analysis, Combinatorial Mathematics and its Applications (Proceedings of the 1969 Oxford conference), 1971, pp. 97–109. Problem 11, printed p. 101 (PDF p. 5), paragraph beginning “Gallai and I considered the following further problems.” Erdős attributes the question jointly to himself and Tibor Gallai. Erdős Problems #583 records the same edge-partition question.

## Definitions and assumptions

    $G$ is a finite connected simple undirected graph, with $n=|V(G)|$. Simplicity excludes loops and parallel edges.
