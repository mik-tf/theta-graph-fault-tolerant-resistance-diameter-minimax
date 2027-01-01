# Provenance Record

- Version: 1.0
- Date: 2027-01-01
- Author model family: ChatGPT (OpenAI)

Michaël Perreault directed the project. ChatGPT (gpt-6.3-astra) drafted the argument, manuscripts, figures, formalization and verification programs. The initial long-path estimate suggested checking whether the short budgets were forced. The finite cycle test shows why they are free locally. The independent referee supplied the sufficient bounds for the explicit interval and conjectured the endpoint at the first admissible length. The revision proves that conjecture by comparing the two arc lengths. Qwen (Alibaba) performed the writing and visual review in a context separate from its priority audit.

Independent referee model family: Claude (Anthropic) (claude-opus-5-5-high)

The report dated 2027-01-01 found no mathematical errors in the original manuscript and recommended minor revisions.

## Unformalized-Prose Lemma Inventory

1. Checked by Claude (Anthropic). Network reduction (cited, KR93). Conservation forces all tip current along a pendant path. On a cycle, the two arcs conduct in parallel. The Lean model starts from these series and parallel expressions.
2. Checked by Claude (Anthropic). Existence and scaling (new application of the series rule). Finite sublevels bound each conductance away from zero. Multiplying all conductances by D divides each effective resistance by D.
3. Checked by Claude (Anthropic). Equality and split test (new). Equality in the series bounds fixes every edge within a path. Reversal interchanges cycle poles. The Dirichlet energy minimum is concave in the split, so the finite constraints define an interval. Strict slack away from pole pairs gives positive length.
4. Checked by Claude (Anthropic). The squared integer criterion (new) follows by applying the balanced short-deletion upper bound to the actual tip pair and comparing positive quantities.

5. Explicit interval, Corollary 5.2 (new). Claude (Anthropic) supplied the proof for L >= 2m in Section 3(a) of the report. Claude (Anthropic) checked the revised convexity argument in round 2.
6. Threshold root, Corollary 5.3 (new). Claude (Anthropic) checked numerical examples for m from 2 to 25 in Section 3(b). Claude (Anthropic) independently verified the new proof in round 2. The surviving arcs differ by less than one, so no interior vertex competes with the opposite pole.

## Prior work and scope

[Klein and Randić](https://doi.org/10.1007/BF01164627) develop resistance distance. [Ghosh, Boyd and Saberi](https://doi.org/10.1137/050645452) study a fixed network, primarily optimizing total resistance. Their discussion of a maximum over pairs gives a convex objective. The extra maximum over failures here requires a common allocation on the original network. The derivation averages the endpoint pairs of deleted edges and separately controls the surviving cycles. [Ellens et al.](https://doi.org/10.1016/j.laa.2011.02.024) consider the sum over pairs. The [intact even-path paper](https://doi.org/10.5281/zenodo.25837463) and its [code](https://github.com/mik-tf/theta-graph-resistance-diameter-minimax) treat a fixed network. No claim of priority follows from these comparisons.

## Cross-Family Adversarial Priority Audit

Priority auditor model family: Qwen (Alibaba)

On 2026-12-30 a separate Qwen4-35B-A3B session checked proof bodies and intermediate estimates in two adjacent works. It compared the intact even-path theorem in *Exact Resistance Diameter Minimax and Phase Transition for Even Parallel Paths (Theta Graphs) Under a Unit Conductance Budget* with the deletion problem. The intact proof tests branch midpoints and compares the longest length with the Euclidean norm of the others. Substitution gives a transition at L equal to m times the square root of two. It gives neither the integer cutoff nor the failed-edge tip test.

In [Ghosh, Boyd and Saberi](https://stanford.edu/~boyd/papers/pdf/eff_res.pdf), equation (33) bounds suboptimality of total resistance. The maximum-pair extension uses convexity on a fixed graph. Neither argument gives the common optimal split after an arbitrary edge deletion. This comparison found no direct implication from those results. It does not establish global priority or certify the mathematics.
