# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Flórez–Junes–Ramírez Conjecture 1 on cubic lattice paths in the xz-plane

## Original statement

    Flórez, Junes, and Ramírez conjectured that for every integer $k\ge 1$, the number of paths in $C_3^+(k)$ lying entirely in the $xz$-plane satisfies
    
    $$
    \#\{P\in C_3^+(k):P\subseteq \{y=0\}\}
    =\sum_{i=1}^{k+1}\frac{\binom{2i}{i}\binom{k}{i-1}}{i+1}.
    $$
    
    Prove or disprove this universal equality.

## Source or original work

    Rigoberto Flórez, Leandro Junes, José L. Ramírez, “Further Results on Paths in an n-Dimensional Cubic Lattice,” Journal of Integer Sequences 21 (2018), Article 18.1.2. §6, Conjecture 1, p. 23, with Table 4, first row, p. 24. The definition of C₃⁺(k) is in §2, p. 3.

## Definitions and assumptions

    A path starts at $p_0=(0,0,0)$ and takes $k$ unit steps in $\mathbb{Z}^3$, each in one of the directions $\pm e_1,\pm e_2,\pm e_3$. Write $p_r=(x_r,y_r,z_r)$ for its vertex after $r$ steps. It belongs to $C_3^+(k)$ exactly when $z_r\ge 0$ for every $1\le r\le k$ and $z_k=0$. It is contained in the $xz$-plane if $y_r=0$ for every $0\le r\le k$. Paths are counted as ordered step sequences.
