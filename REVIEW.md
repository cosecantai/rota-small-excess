# Technical review of the small-excess argument

22 December 2026 · Private working paper · AI-assisted mathematical audit

**Assessment.** The complete Lean proof establishes q ≤ n/50 as a sufficient condition for all sufficiently large ranks n. Here q counts the parallel classes met by the rows in excess of n. The graph decomposition proof is included, and the starting rank is existential. Independent human review of the mathematics and priority remains open.

| Claim | Placement | Verified minimum partite degree ratio | Slack above 0.76895 |
|---|---|---:|---:|
| Theorem 1.1, q ≤ n/50 | Lemma 2.1 and matching extension | 0.801 | 0.03205 |
| Corollary 4.2, q ≤ n/100 | Lemma 2.1 alone | 0.81 | 0.04105 |
| Corollary 4.3, q ≤ n/1250 | Lemma 2.1 alone | 0.96001 | 0.19106 |

All three use the fractional bound of Allsop, Bowtell, Lesgourgues and Petrova with the transfer of Barber et al. See the [formal checks](VERIFICATION.md).

The Cosecant study developed the last route and the common placement lemma. Its internal review accepted the implication from the prescribed graph threshold. The first two routes came from subsequent AI-assisted work. The internal verdict on the last route does not cover them. The separate all-rank argument is outside this paper.

## Checks against the written argument

1. **Occurrences and exchanges.** Restriction to the row union preserves rank. Each row uses at most one element of a given parallel class. Projection of occurrence sets preserves unions and maps their intersection inside the intersection of projections, giving the right direction of the rank inequality. Exchange is on two disjoint bases of occurrences. The targets record label sets. They do not prescribe which copy of a label a column must use.
2. **Weights and representatives.** Minimize the sum of squared basis weights. The exchange keeps the sum of two weights fixed and strictly decreases their difference in absolute value when one exceeds 2μ+1/8. If a tag exists, μ < 1/16, so each weight is strictly below 1/4 and no basis has two tags. The reciprocal weights certify Hall's condition for distinct representative columns. Each tag moves to a distinct untagged nonrepresentative column. Its source keeps its representative and the destination gains no label of frequency at least eight.
3. **Order and list colouring.** In odd round d, two requests per active label of frequency m share the available m−d columns. Each request sends weight 2/m per edge. Outgoing mass is at least one per request and incoming mass is at most four times the column load, hence at most one. Hall assigns the paired slots. Up to slot e, each column sees at most one tag or representative, at most ⌊e/2⌋ further entries with m ≥ max(8,2e), and fewer than e/2 entries with 8 ≤ m < 2e by the load bound. Thus every column position is at most the label slot. Labels prefer larger slots and columns prefer earlier positions. Stable matching removes a preferred neighbour whenever an edge loses a colour, preserving the list-size condition.
4. **Selecting the cutoff.** The strict inequality from the first failed cutoff holds even with q = 0. The integral covers the final fractional interval because the decreasing line stays nonnegative. Exact arithmetic gives endpoint slack 449/5000000 at 2%, 7521/32000000 at 1%, and 3496313/3125000000000 for the separate quadratic test at 0.08%. The first two cutoffs also have positive slack δ(1 − b) − b equal to 179/25000 and 37/320.
5. **Repeated matching.** Fix the targets as soon as Lemma 2.1 is complete. The deficit sum bounds every remaining deficit by 16q, hence the next label has m ≥ 17n/25. Each earlier label blocks at most one cell per row and column, so the same counting argument applies after every matching. The slack m/2 − 4n/25 is at least 9n/50.
6. **Completion.** With a rows and c columns removed, the lower bounds are n − k − c, n − k − a and n − d_(k+1) − a − c. Each is at least (1 − δ)N, and each matching at an elimination loses at most 2δN possible neighbours per vertex. The strict bound δ < 1/5 suffices. The graph is simple, it has equal opposite degrees at each vertex, and its three parts eventually have the same order N. Every triangle in the decomposition consumes a vacancy, an input occurrence and a target request.

## Graph inputs and prior work

The [pinned graph proofs](vendor/README.md) supply the threshold 0.76895 and exact decompositions with positive slack. The final statements need no added graph premise. [He and Cheng](https://arxiv.org/abs/2609.31758) give an alternative fractional threshold of 0.8. The earlier exact [Barber et al., Theorem 1.2(i)](https://arxiv.org/pdf/1603.01043) would already handle the 0.96001 route.

[Lin, Theorems 1.1–1.2](https://hexagonmath.org/pdf/2612.01761v1) give a linear bound and a frequency test. The [dated comparison](NOVELTY.md) discusses the strict inclusion of those hypotheses, the shared triangle method and the scope of the numerical improvement.

## Numerical diagnostics

The earlier draft used dyadic rounding. The retained exact integer tests cover that historical bound for 90,117 admissible (u, m) pairs up to m = 8192. I checked the discrete cutoff lower bound for all admissible (n, q) with 1 ≤ n ≤ 2500. The counts were 63,800 for 2%, 32,525 for 1%, and 3,752 for 0.08%. These diagnostics do not test an effective minimum rank for the triangle theorem.

To reproduce the cutoff test, let K be the largest permitted t. Use K = floor(bn) − q in the first two cases and K = floor((δn − q)/(1 + δ)) in the last. Verify that q + K ≤ δ(n − K) and that

    δ n (q + K + 1) − (1 + δ) K(K + 1)/2 ≥ q n.

The left side is the sum of non-strict lower bounds forced by failure at every candidate cutoff. Failure would make this sum strictly smaller than the actual deficit sum q n, a contradiction.

## Before external submission

- [ ] Obtain an independent human reading of the placement, fixed-target extension and graph reduction.
- [ ] Check newer versions of Lin's results and confirm all citations before submission.
- [ ] Confirm authorship, disclosures and the correspondence between the proposed release and the audited Lean sources.
