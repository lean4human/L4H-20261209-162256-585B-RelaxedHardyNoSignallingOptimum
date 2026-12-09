# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Bhattacharya–Roy–Mukherjee–Rahaman Conjecture 7 on the no-signalling optimum of the relaxed multipartite Hardy test

## Original statement

    Let $N\ge 3$. Party $i$ has two inputs $u_i,v_i$ and outcomes $1,\ldots,d_i$, with $d_i\ge 2$. Fix a reference party $j$. For an input string $s$ and an outcome string $x$, let $P(x\mid s)$ be the conditional probability of $x$. Let $\mathbf{1}$ denote the all-$1$ outcome string. Write $s^{(I)}$ for the input string with $v_i$ at each $i\in I$ and $u_i$ elsewhere.
    
    Equation (9) imposes the relaxed Hardy conditions.
    
    1. The success probability is $q=P(\mathbf{1}\mid s^{(\varnothing)})>0$.
    2. For each $r$, $P(x\mid s^{(\{r\})})=0$ whenever $x_k=1$ for all $k\ne r$ and $x_r\ne d_r$.
    3. For each $i\ne j$, $P(x\mid s^{(\{i,j\})})=0$ when $x_i=d_i$, $x_j=d_j$ and $x_k=1$ for all $k\notin\{i,j\}$.
    
    For every $N$, choice of outcome counts $(d_i)_{i=1}^{N}$ and reference party $j$ as above, is the maximum of $q$ among no-signalling boxes satisfying these conditions exactly $\frac{1}{3}$? This requires a box attaining $\frac{1}{3}$ and the bound $q\le\frac{1}{3}$ for every admissible box.

## Source or original work

    Bhattacharya, Roy, Mukherjee and Rahaman, Witnessing Genuine Mutipartite Non-locality, arXiv:1507.07327v1 (2015), §III.C, Conjecture 7 (PDF p. 4). The test is Eq. (9) in §III.B (p. 3) and the probability constraints are Eqs. (11)–(12) in §III.C (p. 4).

## Definitions and assumptions

    For every input string, $P(x\mid s)\ge 0$ for all $x$ and $\sum_x P(x\mid s)=1$. For each party $p$, if $s$ and $s'$ agree at all parties except possibly $p$, then for every outcome string $x$,
    $$\sum_{a=1}^{d_p} P(x[p\leftarrow a]\mid s)=\sum_{a=1}^{d_p} P(x[p\leftarrow a]\mid s').$$
    Here $x[p\leftarrow a]$ is obtained from $x$ by putting $a$ at party $p$. This is the no-signalling constraint of Eq. (12), imposed at each party.
