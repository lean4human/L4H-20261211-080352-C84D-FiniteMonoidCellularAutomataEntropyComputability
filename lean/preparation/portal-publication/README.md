# Lean4Human publication

**Status: preparing**

The portal freezes the statement below and registers the exact [Lean target](../../targets/proposition/Target.lean). The [Mathesis worksheet](../../PROPOSITION.md) describes source review and admission.

## Title

    Is topological entropy computable for cellular automata over finite monoids?

## Original statement

    For every integer dimension $D\ge 1$, does there exist an algorithm which, given an arbitrary finite monoid by its multiplication table and a unital monoid cellular automaton by its finite neighborhood and local rule, computes the topological entropy of its global map on the full shift?
    
    More precisely, write $H(F)\in[0,+\infty]$ for the entropy of the global map. For each fixed dimension the algorithm must work uniformly for all finite monoids, all their unital monoid cellular automata and all nonnegative integer precision parameters $p$. Its output is either the symbol $+\infty$, which must agree exactly with infinite entropy, or a nonnegative integer $m$ satisfying
    
    $$H(F)<+\infty,\qquad\left|H(F)-\frac{m}{2^p}\right|\le 2^{-p}.$$
    
    The computability conjecture includes the one-dimensional case in Table One. That table also asks for an exact formula in dimension one. The precise form of such a formula is left open in the source.

## Source or original work

    Niccolò Castronuovo, Alberto Dennunzio, Jarkko Kari and Luciano Margara. Topological Entropy of Group Cellular Automata is Effectively Computable. arXiv:2611.16746v1, November 12, 2026. Table One, monoid row, computability column, printed page thirty-one. Section Nine, first research direction, printed pages thirty-one and thirty-two.

## Definitions and assumptions

    Let $A$ be any nonempty finite monoid with identity $1_A$. The configuration space is the entire product $X=A^{\mathbb Z^D}$, with each factor discrete and with componentwise multiplication. The automaton is a continuous shift-commuting map $F:X\to X$ preserving multiplication and the identity configuration: $F(xy)=F(x)F(y)$ and $F(1_X)=1_X$. Equivalently, its finite presentation is a list of distinct vectors $v_1,\dots,v_k\in\mathbb Z^D$ and a monoid homomorphism $f:A^k\to A$ such that
    
    $$F(x)_z=f(x_{z+v_1},\dots,x_{z+v_k}).$$
    
    All such neighborhoods and rules are allowed, with no commutativity, invertibility, surjectivity or mixing hypothesis. The local rule can be specified by its full table or by the tables of the maps $h_j(a)=f(1_A,\dots,1_A,a,1_A,\dots,1_A)$, where $a$ appears in position $j$. The latter tables determine the full rule since $f(a_1,\dots,a_k)=h_1(a_1)\cdots h_k(a_k)$. The input may label the alphabet by the integers from zero through its cardinality minus one, and each signed lattice coordinate may be encoded by a pair of nonnegative integers giving its positive and negative parts.
    
    For $w,t\ge 0$, let $N_F(w,t)$ count the distinct traces $(F^j(x)|_{[-w,w]^D})_{0\le j\le t}$ as $x$ ranges over $X$. The entropy is the full topological entropy in the sense of Section Three and Proposition Three,
    
    $$H(F)=\lim_{w\to\infty}\lim_{t\to\infty}\frac{\log N_F(w,t)}{t}.$$
    
    The numerical convention used here is an exact infinite-value flag and dyadic approximations to finite values. The requested algorithm is total on the finite encodings, with correctness required on valid input records.
