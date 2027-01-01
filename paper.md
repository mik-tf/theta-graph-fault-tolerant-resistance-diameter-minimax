---
title: "Fault-Tolerant Resistance Diameter on Theta Graphs with Two Equal Branches"
description: "An exact minimax value, a sharp integer threshold and the full interval of optimal conductance splits after any single edge failure."
author: "Michaël Perreault"
date: "2027-01-01"
format: "article"
mainfont: "Latin Modern Roman"
mainfontoptions: "SmallCapsFont=Latin Modern Roman Caps"
sansfont: "Latin Modern Sans"
monofont: "Latin Modern Mono"
greekfont: "cmunrm.otf"
greekfontoptions: "BoldFont=cmunbx.otf,ItalicFont=cmunti.otf,BoldItalicFont=cmunbi.otf"
toc: false
header_footer_policy: "all"
footer: "© 2027 Michaël Perreault · CC BY 4.0"
pageof: true
date_footer: "YYYY-MM-DD"
header_title: "Fault-tolerant resistance diameter on theta graphs"
header-includes:
  - |
    ```{=latex}
    \AtBeginDocument{\hypersetup{pdfsubject={An exact minimax value, a sharp integer threshold and the full interval of optimal conductance splits after any single edge failure.}}}
    \usepackage{float}\floatplacement{figure}{H}
    \usepackage{needspace}
    \numberwithin{theorem}{section}\numberwithin{lemma}{section}
    \makeatletter\AtBeginDocument{\let\c@corollary\c@theorem\let\thecorollary\thetheorem}\makeatother
    ```
---

Michaël Perreault, ORCID 0009-0003-0017-7658, Independent researcher.

**Abstract.** Three internally disjoint paths of lengths $L,m,m$ join two poles. We allocate a unit conductance budget before an adversary removes one edge and chooses two vertices. For $L\ge 2m-1$ the smallest possible worst resistance is $(\sqrt{L(L-1)}+m)^2$. Averaging over the endpoints of the missing edges forces uniformity within each path but leaves a nondegenerate interval of optimal splits between the two shorter paths. For $L\ge 2m$ the endpoints are $(m-1)/(2m-1)$ and $m/(2m-1)$. At $L=2m-1$ the interval narrows and a quadratic determines its endpoints. For $m\le L\le 2m-2$ the same lower bound is strictly unattainable. This separation follows from actual vertex pairs, without replacing the cycle by a continuous wire.

**Keywords.** effective resistance, theta graph, network design, single-edge failure, minimax.

**MSC 2020.** 05C50 (primary), 05C40, 90C25 (secondary).

*Version 1.0.1, 2027-01-01. DOI: [10.5281/zenodo.25877128](https://doi.org/10.5281/zenodo.25877128). Preprint. CC BY 4.0.*

# Introduction {#sec.intro}

A failed edge singles out two vertices, its former endpoints. On a path between two poles these vertices become the tips of two paths attached to the surviving network. Measuring resistance between the tips counts every surviving edge of the broken path. Moving the failure along that path counts each edge equally often. This observation supplies a lower bound even when every edge has a different conductance.

Resistance distance was studied by Klein and Randić [KR93]. Ghosh, Boyd and Saberi [GBS08] optimized total effective resistance under a conductance budget and discussed the maximum over vertex pairs. Here the design must work simultaneously on a family of damaged graphs. A conductance paid for on a deleted edge cannot be reassigned. The graph family permits a direct treatment of both this loss and the equality conditions.

Ellens et al. [ESMJK11] study robustness through the sum of effective resistances over vertex pairs. Here a single pair can determine the cost. For the intact graph with even path lengths, Perreault [Per26] finds a transition at $L=m\sqrt{2}$, the Euclidean norm of the two shorter lengths. Allowing one edge to fail gives the integer cutoff $L=2m-1$ and requires no parity assumption.

## Model and result {#sec.model}

Let $G=\Theta(L,m,m)$ consist of paths $A,B,C$ of respective lengths $L,m,m$ with common endpoints $u_0,u_1$ and disjoint interiors. Throughout, $L\ge m\ge2$ are integers. An edge of conductance $c_e>0$ has resistance $1/c_e$. A zero conductance removes the edge but retains its vertices. Put
$$
 F(c)=\max_{f\in E}\max_{v,w\in V} R_{G-f,c}(v,w),
 \qquad F^*(L,m)=\min_{c\ge0,\ \sum_e c_e=1}F(c).
 \tag{1}
$$
Here $R$ is the voltage drop under unit current from $v$ to $w$. A disconnected support after any deletion gives $F=+\infty$.

```{=latex}
\begin{theorem}[Sharp threshold]\label{thm.main}
Write $s=\sqrt{L(L-1)}$ and $D=s+m$. Then
$$
F^*(L,m)=D^2 \quad\text{if }L\ge 2m-1,\qquad
F^*(L,m)>D^2 \quad\text{if }m\le L\le 2m-2.
$$
In the first case a minimizing design assigns to each edge of $A$ and to each edge of $B,C$, respectively,
$$
x^*=\frac{s}{LD},\qquad y^*=\frac{1}{2D}.
$$
Every minimizer in this regime is constant on each path. Its three edge conductances are $x^*,t/D,(1-t)/D$, where $t$ runs over a closed interval of positive length centered at $1/2$. Section 5 determines both endpoints.
\end{theorem}
```

<!-- statement
id: thm-main
label: PROVED
certificate: [results/c99_bounded.txt, results/split.txt]
-->

The proof of Theorem 1.1 occupies Sections 1 to 5.

*Proof of Theorem \ref{thm.main}.* Since each path has at least two edges, a zero edge has an internal endpoint of degree two. Deleting its other incident edge isolates that vertex. More generally, the same deletion forces all current leaving that vertex through the specified edge, so $F(c)\ge1/c_e$. Thus a finite sublevel set stays away from the boundary of the simplex. In the positive interior the resistances are continuous by the series and parallel formulas below. The equal allocation has finite cost, so compactness gives a minimizer.

![The three paths of $\Theta(7,4,4)$ and two possible failures. Hollow circles mark the endpoints of the lost edge. In either damaged graph the two intact paths form a cycle.](figures/fig1.pdf)

<!-- audio-description
Three routes share two endpoints. Open dots show the ends of the broken upper or middle route.
-->

For a cut next to a pole, one hollow endpoint would be the pole itself. Such end cuts determine the most demanding comparisons with vertices on the cycle.

# An average over missing edges {#sec.average}

Let $X,Y,Z$ be the sums of conductances on $A,B,C$, respectively. For a path of length $n$ and budget $U$, Cauchy-Schwarz gives
$$
 S=\sum_{i=1}^n\frac1{c_i}\ge\frac{n^2}{U}.
 \tag{2}
$$
Equality holds precisely when all $c_i$ coincide. Denote the three series resistances by $S_A,S_B,S_C$. With $A$ broken, the resistance between the poles is
$$
 P=\left(S_B^{-1}+S_C^{-1}\right)^{-1}\ge\frac{m^2}{Y+Z}.
 \tag{3}
$$
Both terms of the sum inside the parentheses must reach their individual upper bounds for equality. This forces uniformity on $B$ and on $C$ separately.

For a deleted edge $f$ of $A$, unit current between its former endpoints traverses the surviving pieces of $A$ in series with the pole network. An empty piece contributes zero. The tip resistance is $S_A-1/c_f+P$. Each edge survives $L-1$ times. Hence
$$
\begin{aligned}
 F(c)&\ge\frac{L-1}{L}S_A+P\\
 &\ge\frac{L(L-1)}{X}+\frac{m^2}{1-X}\\
 &=D^2+\frac{(s-DX)^2}{X(1-X)}.
\end{aligned}\tag{4}
$$
The last line is the two-term Cauchy-Schwarz inequality with its exact remainder. Equality forces $X=s/D$ and $Y+Z=m/D$. Together with (2) and (3) this gives precisely the candidate family in Theorem 1.1, with $0<t<1$. Every long-path tip pair has resistance $D^2$ throughout that family. Other pairs still require examination.

# Upper bounds after one deletion {#sec.upper}

For a cycle of total resistance $H$, two vertices cutting off an arc of resistance $r$ have resistance
$$
 h_H(r)=\frac{r(H-r)}{H}\le\frac H4,
 \qquad H^2-4r(H-r)=(H-2r)^2.
 \tag{5}
$$
The two arcs conduct in parallel. Attached paths carry no current unless they contain a terminal, by conservation from the leaves inward. For two terminals on the same attached path only the segment between them contributes. For terminals on different paths the two terminal segments add to the pole resistance. For one terminal on the cycle only one segment is added. Thus the sum of the two attached resistances plus $H/4$ bounds every pair.

At the balanced design $Lx^*+2my^*=1$. Breaking $A$ leaves a cycle of resistance $2m/y^*$, whose poles are antipodal. Equality in (5) holds there. Each such deletion therefore has diameter
$$
 \frac{L-1}{x^*}+\frac{m}{2y^*}=D^2.
 \tag{6}
$$
Breaking either short path leaves a cycle of resistance $H=L/x^*+m/y^*$. The diameter is at most
$$
 \frac{m-1}{y^*}+\frac H4
 =D\left(2(m-1)+\frac{L^2/s+2m}{4}\right).
 \tag{7}
$$
Subtracting (7) from $D^2$ and multiplying by $4/D$ gives
$$
 \frac{L(3L-4)}s-(6m-8).
 \tag{8}
$$
For $L\ge2m-1$, we have $L/s>1$ and $3L-4\ge6m-7$. The short deletions are strictly slack. This proves attainment in the first regime.

![For $m=5$ the optimum follows the circular markers from $L=9$ onward. Squares denote strict lower bounds. The right panel gives the same distinction at integer pairs with $2\le m\le10$.](figures/fig2.pdf)

<!-- audio-description
With short paths of length five the circles start at nine. The cutoff advances by two for every extra short edge.
-->

The squares mark where the estimate on the long path changes its role. To distinguish these points from the circles we must exhibit a pair whose resistance is too large.

# Why the integer threshold is sharp {#sec.short}

Failure of an upper bound alone cannot prove separation. In particular, the arc $H/2$ need not end at a vertex. We use the two tips of a broken short path instead.

Suppose a design attained $D^2$. By (4) it belongs to the candidate family. Divide every resistance by $D$ and put $T=L^2/s$. The scaled tip resistance after a failure on $B$ is
$$
 b(t)=\frac{m-1}{t}+\frac{1}{1/T+(1-t)/m}.
 \tag{9}
$$
A failure on $C$ gives $b(1-t)$. Both summands are convex functions of $t$ on $(0,1)$, since each is a positive multiple of the reciprocal of a positive affine function. Consequently
$$
 \max\{b(t),b(1-t)\}\ge b(1/2)=2(m-1)+\frac{2mT}{T+2m}.
 \tag{10}
$$

We have $s<L-1/2$ by squaring, hence $T>L+1/2$. The fraction in (10) increases with $T$. Put $U=L+1/2$. The comparison after clearing denominators reduces to
$$
\begin{aligned}
 &(2(m-1)-(L-1/2+m))(U+2m)+2mU\\
 &\qquad=(2m-2-L)(L+m)+\frac m2-\frac34.
\end{aligned}\tag{11}
$$
For $m\le L\le2m-2$ the first term on the right is nonnegative and the remainder is at least $1/4$. Thus (10) exceeds $D$, contradicting the proposed value even at $L=m=2$. Existence of a minimizer now gives strict separation.

In particular, (7) exceeds $D^2$ throughout this second regime because it bounds the balanced tip pair from above. Both sides compared in (8) are positive. For integers $L\ge m\ge2$, squaring gives
$$
 L(3L-4)^2\ge(6m-8)^2(L-1)\quad\Longleftrightarrow\quad L\ge2m-1.
 \tag{12}
$$
The left inequality in (12) says exactly that (8) is nonnegative, so the balanced upper bound changes sign relative to $D^2$ at the threshold of Theorem 1.1. Neither adjacent integer gives equality. The argument establishes a strict lower bound in the shorter regime without claiming its optimum.

# The complete set of minimizing allocations {#sec.split}

We keep the scaling by $D$. Write $n_i$ for the length of branch $i$ and let
$$
 (d_A,d_B,d_C)=(L/s,1/t,1/(1-t))
$$
be the scaled resistances per edge. When branch $i$ breaks, call the other two $j,k$. Set $a=n_jd_j$, $b=n_kd_k$, $H=a+b$, $W=(n_i-1)d_i$. Starting at the first pole, the cycle coordinates are
$$
 V_i=\{pd_j:0\le p\le n_j\}\ \cup\
 \{a+qd_k:0\le q\le n_k\},
$$
where $p,q$ are integers. Coordinates $0$ and $H$ represent the same pole. Define
$$
 E_i=\max_{r\in V_i} h_H(r),\qquad
 J_i=\max_{r,z\in V_i} h_H(|r-z|).
$$

```{=latex}
\begin{theorem}[Split test]\label{thm.split}
For $L\ge 2m-1$ the exact admissible interval consists of those $0<t<1$ for which, for each $i=A,B,C$,
$$
 W+E_i\le D,\qquad J_i\le D.
$$
Here $W$ is computed for the indicated branch.
\end{theorem}
```

<!-- statement
id: thm-split
label: PROVED
certificate: [results/c99_bounded.txt, results/split.txt]
-->

*Proof of Theorem \ref{thm.split}.* Reversing both intact paths exchanges the poles and preserves the cycle resistances. Thus $E_i$ is the maximum resistance from either pole to a cycle vertex. The two tips contribute $W+h_H(a)\le W+E_i$. Every other pair involving a pendant path contributes at most $W+E_i$ as well. An end deletion places the whole surviving path at one pole, so this bound is attained for some deletion. Cycle pairs contribute exactly $J_i$ at their maximum. This proves necessity and sufficiency.

For a fixed deletion and two distinct vertices, reciprocal effective resistance is the minimum of
$$
 \sum_{e=vw,\ e\ne f} c_e(\phi_v-\phi_w)^2
$$
over potentials taking values zero and one at the terminals. Indeed the minimizing equations are current conservation at the other vertices, and summation by parts identifies the energy with the current at unit voltage. This minimum of affine functions of $t$ is concave. Each resistance cap thus specifies a convex set of splits. Their intersection is an interval, invariant under $t\mapsto1-t$ and compact by the sublevel bound in Section 1.

At $t=1/2$ all short failures are strictly slack. For a long failure the only cycle vertex antipodal to a pole is the opposite pole. Its resistance from that pole remains exactly $m$ in scaled units for every split. All other pole-to-vertex comparisons have strict slack at balance, as does $J_A\le m<D$. By continuity of finitely many comparisons a neighborhood of $1/2$ survives. This proves both the split test and the remaining assertion of Theorem 1.1. $\square$

## The endpoints {#sec.endpoints}

By symmetry take $t\le1/2$. After a failure on $A$, the intact arcs have lengths $m/t$ and $m/(1-t)$. From a fixed pole, the last interior vertex on the longer arc has coordinate $(m-1)/t$. By (5) it has larger resistance from the starting pole than the opposite pole does exactly when its coordinate lies strictly between the two arc lengths. No earlier vertex can do so if this one does not, and the shorter arc never exceeds the pole resistance. Since $W=s$, the condition $W+E_A\le D$ is therefore equivalent on this half to
$$
 t\ge\alpha,\qquad \alpha=\frac{m-1}{2m-1}.
$$
Throughout $[\alpha,1/2]$ we also have
$$
 J_A\le\frac{m}{4t(1-t)}\le m+\frac{1}{4(m-1)}<D.
 \tag{13}
$$

A failure on $C$ is strictly slack throughout this half interval for every $L\ge2m-1$. Indeed the upper bound
$$
 W+\frac H4=\frac{m-1}{1-t}+\frac{T+m/t}{4}
$$
is convex. Its value at $\alpha$ minus its value at $1/2$ is
$-(m-1)/m+m/(4(m-1))\le0$ since $2(m-1)\ge m$. The balanced value is strictly below $D$ by (8). Only failures on $B$ remain.

```{=latex}
\begin{corollary}[Explicit split interval]\label{cor.window}
For $L\ge2m$ the set of optimal splits is exactly
$$
 \left[\frac{m-1}{2m-1},\frac{m}{2m-1}\right].
$$
\end{corollary}
```

<!-- statement
id: cor-window
label: PROVED
certificate: [results/split.txt]
-->

*Proof of Corollary \ref{cor.window}.* For a failure on $B$ and $\alpha\le t\le1/2$, we have $W=(m-1)/t\le2m-1$ and $H=T+m/(1-t)\le T+2m$. Thus $W+H/4<D$ follows from
$$
 4s-T=\frac{L(3L-4)}s>3L-4\ge6m-4.
$$
This covers every pair by Section 3. Reflection gives the other half of the interval. $\square$

```{=latex}
\begin{corollary}[First admissible length]\label{cor.first}
For $L=2m-1$ the optimal splits form $[\tau,1-\tau]$, where $\tau$ is the unique root of $b(t)=D$ in $(0,1/2)$. Moreover $\alpha<\tau<1/2$.
\end{corollary}
```

<!-- statement
id: cor-first
label: PROVED
certificate: [results/split.txt]
-->

*Proof of Corollary \ref{cor.first}.* For a failure on $B$ let $q=m/(1-t)$. On $[\alpha,1/2]$ we have $L\le q\le L+1$. Also $L<T<L+1$, since $(L+1)^2(L-1)-L^3=L^2-L-1>0$. Thus the two arc lengths differ by less than one. Every edge on either arc has scaled resistance greater than one. Even the last interior vertex of the longer arc lies strictly before the length of the shorter arc. By (5) the opposite pole is therefore the unique farthest cycle vertex from either pole. Hence $W+E_B=b(t)$, while $J_B\le H/4<(L+1)/2=m<D$.

At $t=\alpha$ we have $W=q=L$ and $T>L$, so
$$
 b(\alpha)=L+\frac{LT}{L+T}>\frac{3L}{2}>s+m=D,
$$
using $s<L-1/2$ and $2m=L+1$. At balance $b(1/2)<D$ by (7) and (8). Clearing the positive denominators in (9) gives the quadratic
$$
 (m-1-Dt)(m+T(1-t))+mTt=0.
$$
Its leading coefficient is positive, so the negative value at balance lies between its roots. The smaller root is in $(\alpha,1/2)$ and the test holds from there to balance. Reflection completes the proof. $\square$

# Verification {#sec.verify}

The proof uses no numerical estimates. For an independent check we formed the weighted Laplacian after each deletion and used $R(v,w)=Q_{vv}+Q_{ww}-2Q_{vw}$, where $Q$ is its Moore-Penrose inverse. Table 1 reports the largest short-deletion diameter minus $D^2$ at the balanced design. Each row crosses the predicted threshold.

```{=latex}
\begin{table}[H]
\centering
\caption{Signed excess at adjacent lengths, rounded to three decimals.}
\begin{tabular}{r rr rr}
\hline
$m$ & $2m-2$ & Excess & $2m-1$ & Excess\\
\hline
2 & 2 & 0.828 & 3 & $-2.378$\\
3 & 4 & 0.942 & 5 & $-4.321$\\
4 & 6 & 1.241 & 7 & $-6.222$\\
5 & 8 & 1.580 & 9 & $-8.110$\\
6 & 10 & 1.933 & 11 & $-9.994$\\
\hline
\end{tabular}
\end{table}
```

The sign change in each row is much larger than the rounding error in the long-path calculation. Figure 3 shows those errors alongside the allocation that gives equality on the long path.

![Per-edge conductances for the balanced optimum and absolute discrepancies between the long-failure formula and the Laplacian calculation. The right panel includes all 45 tested sizes, with the largest discrepancy taken over the long deletions of each graph.](figures/fig3.pdf)

<!-- audio-description
The edge conductances fall with increasing length. Long deletion errors stay below three times ten to the minus eleven.
-->

The matrix computation covers $2\le m\le6$, $m\le L\le2m+4$. No violation of (4) appeared in 10,125 additional asymmetric allocations. The exact C99 calculation covers $2\le m\le20$, $m\le L\le45$. It multiplies resistances by $s/D$, giving edge lengths $L$ and $2s$, then clears the positive cycle length. Comparing $a+bs$ with zero requires only integer signs and, for opposite signs, comparison of $a^2$ with $b^2L(L-1)$. Four deliberate changes to the stub, target, short resistance and threshold were detected.

A separate rational check verifies the split interval for $2\le m\le25$ and $2m\le L\le\max(45,2m+11)$. It checks the limiting interior vertex, (13) and both short-path bounds at the endpoints. Convexity covers the intervening splits. At the threshold the check also verifies the opposite signs bracketing the smaller root for the same 24 short lengths.

The Lean 4 library uses conductances multiplied by $D$ and resistance caps divided by $D$. Thus `mass` sums to $D$ and `minimax` converts a scaled cap $K$ back to $DK$. The model `cuts` compares tips, each tip with every cycle vertex, and all cycle pairs. These suffice by the path reduction of Section 3. The library proves the lower bound, forced long budget, balanced attainment and strict separation. For separation it uses the tangent bound $1/z\ge2v-v^2z$ on the parallel conductance $z$ at $v=2mU/(U+2m)$, together with (2) and the tangent bound on each stub sum. This gives the comparison (11) directly. The graph reduction, compactness and classification of unequal splits are proved in prose.

# Concluding remarks {#sec.concluding}

The missing edge supplies both terminals for a sharp average. Once the long-path budget is fixed, the two intact short paths contribute through their combined conductance. This accounts for the freedom to transfer budget between them. At the first integer below the threshold, the average of the two short-failure tests exceeds the long-path bound.

# Code and data {#sec.code}

The accompanying repository contains the Lean library, exact certifier, matrix checks, figures and archived outputs. The code and data are archived at https://github.com/mik-tf/theta-graph-fault-tolerant-resistance-diameter-minimax (DOI: 10.5281/zenodo.25877128).

# Acknowledgements {#sec.ack .unnumbered}

We are grateful to Arpita Ghosh, Stephen Boyd and Amin Saberi, whose formulation of conductance allocation in *Minimizing Effective Resistance of a Graph*, SIAM Review **50** [GBS08], led us to the single-edge failure problem.

# Use of AI {#sec.ai .unnumbered}

ChatGPT (OpenAI), Qwen (Alibaba) and Claude (Anthropic) were used in December 2026 to January 2027, under the author's direction, for exploratory computation, derivations, code, checks, literature search and drafting.

# References {#sec.refs .unnumbered}

- **[ESMJK11]** W. Ellens, F. M. Spieksma, P. Van Mieghem, A. Jamakovic and R. E. Kooij, *Effective graph resistance*, Linear Algebra Appl. **435** (2011), 2491-2506, https://doi.org/10.1016/j.laa.2011.02.024.

- **[GBS08]** A. Ghosh, S. Boyd and A. Saberi, *Minimizing Effective Resistance of a Graph*, SIAM Rev. **50** (2008), no. 1, 37-66, doi:10.1137/050645452.

- **[KR93]** D. J. Klein and M. Randić, *Resistance distance*, J. Math. Chem. **12** (1993), 81-95, doi:10.1007/BF01164627.

- **[Per26]** M. Perreault, *Exact Resistance Diameter Minimax and Phase Transition for Even Parallel Paths (Theta Graphs) Under a Unit Conductance Budget*, Zenodo (2026), https://doi.org/10.5281/zenodo.25837463.
