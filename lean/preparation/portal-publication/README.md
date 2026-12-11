# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Stacking a losing hook over a losing CRIM partition (Conjecture 8)

## Original statement

    For every hook $\Gamma_{r,c}$ and every nonempty integer partition $\lambda$, if both $\Gamma_{r,c}$ and $\lambda$ are losing positions in normal-play CRIM and the stack $\Gamma_{r,c}\triangleleft\lambda$ is defined, then $\Gamma_{r,c}\triangleleft\lambda$ is losing.

## Source or original work

    Ina Bašić, Eric Gottlieb, and Matjaž Krnc. “CRIM: A Natural Game on Integer Partitions.” arXiv 2606.16828v1, 15 June 2026. DOI 10.48550/arXiv.2606.16828. Section 5.1, Stacking partitions, Conjecture 8, printed page 19.

## Definitions and assumptions

    The parts of a nonempty partition $\lambda=[\lambda_1,\ldots,\lambda_h]$ are positive integers in weakly decreasing order. The hook $\Gamma_{r,c}=[c,1^{r-1}]$ has $r$ rows and $c$ columns, where $r,c\ge 1$ and the exponent counts the trailing ones.
    
    The hook has Durfee length $1$. The stack with the hook on the left is defined exactly when $h\le r-1$ and $c\ge 1+\lambda_1$. It is then $$\Gamma_{r,c}\triangleleft\lambda=[c,\lambda_1+1,\ldots,\lambda_h+1,\underbrace{1,\ldots,1}_{r-1-h}],$$where the final block is omitted if $r-1-h=0$.
    
    In CRIM a move deletes any one row or any one column of the Young diagram and rejoins the remaining parts. In normal play the player with no legal move loses. A position is losing when the player to move loses with optimal play.
