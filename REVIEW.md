# Technical review of the small-excess argument

22 December 2026 · Private working paper · AI-assisted mathematical audit

**Assessment.** The proposed proof gives the bound q ≤ n/50 for sufficiently large rank n, subject to the cited triangle decomposition results. I found no unresolved mathematical gap in this reduction. Independent human review and a final priority check remain open. The proof gives no explicit first rank. Here q is the number of parallel classes met by the rows minus n.

| Claim | Placement | Graph input |
|---|---|---|
| Theorem 1.1, q ≤ n/50 | Lemma 2.1 and the matching extension | He–Cheng and Barber et al. |
| Corollary 4.2, q ≤ n/100 | Lemma 2.1 alone | He–Cheng and Barber et al. |
| Corollary 4.3, q ≤ n/1250 | Lemma 2.1 alone | Barber et al., Theorem 1.2(i) |

The Cosecant study developed the last route and the common placement lemma. Its internal review accepted the implication from the prescribed graph threshold. The first two routes came from subsequent AI-assisted work. The internal verdict on the last route does not cover them. The separate all-rank argument is outside this paper.

## Checks against the written argument

1. **Occurrences and exchanges.** Restriction to the row union preserves rank. Each row uses at most one element of a given parallel class. Projection of occurrence sets preserves unions and maps their intersection inside the intersection of projections, giving the right direction of the rank inequality. Exchange is on two disjoint bases of occurrences. The targets record label sets. They do not prescribe which copy of a label a column must use.
2. **Weights and representatives.** When a tag exists, the average weight is strictly below 1/16. The maximum is then strictly below 1/4, forbidding two tags of weight 1/8 in a basis. Rounding uses integer capacity one for the representatives. Each tag move pairs a representative column with a separate untagged nonrepresentative. The source keeps its representative. A destination may increase in total weight, but its weight from labels of multiplicity at least eight cannot increase. This latter bound suffices.
3. **Order and list colouring.** For a block starting at the power of two u, the label demand on its remaining edges is at most (2u − 1)/m per edge. Rounding preserves that label's total request and enforces capacity u/2 for this block. The geometric sum bounds the column position by the label slot, even for a truncated block. Labels prefer larger slots. Columns prefer earlier edges. The stable matching step removes one or more preferred neighbours at every surviving edge that loses a colour. This gives distinct rows at each column and uses every prescribed row for each label.
4. **Selecting the cutoff.** The strict inequality from the first failed cutoff holds even with q = 0. The integral covers the final fractional interval because the decreasing line stays nonnegative. Exact arithmetic gives endpoint slack 449/5000000 at 2%, 7521/32000000 at 1%, and 3496313/3125000000000 for the separate quadratic test at 0.08%. The first two cutoffs also have positive slack δ(1 − b) − b equal to 179/25000 and 37/320.
5. **Repeated matching.** Fix the targets as soon as Lemma 2.1 is complete. The deficit sum bounds every remaining deficit by 16q, hence the next label has m ≥ 17n/25. Each earlier label blocks at most one cell per row and column, so the same counting argument applies after every matching. The slack m/2 − 4n/25 is at least 9n/50.
6. **Completion.** With a rows and c columns removed, the lower bounds are n − k − c, n − k − a and n − d_(k+1) − a − c. Each is at least (1 − δ)N, and each matching at an elimination loses at most 2δN possible neighbours per vertex. The strict bound δ < 1/5 suffices. The graph is simple, it has equal opposite degrees at each vertex, and its three parts eventually have the same order N. Every triangle in the decomposition consumes a vacancy, an input occurrence and a target request.

## External results and novelty

- [He and Cheng, Theorem 1.1](https://arxiv.org/html/2609.31758) concerns all locally balanced tripartite graphs of equal part size with minimum partite degree at least 4N/5. It gives a fractional decomposition. Its proof uses a dual normalization by minimum-cost perfect matching and bounds the total off-matching load by one. I checked the stated threshold and the routing inequalities. This preprint remains an external dependency.
- [Barber, Kühn, Lo, Osthus and Taylor, Corollary 1.6 and Theorem 1.2(i)](https://arxiv.org/html/1603.01043v2) respectively upgrade the fractional threshold with fixed positive slack and supply the older exact threshold. The slacks used here are 0.001, 0.01 and 0.00001. I checked the local balance and degree definitions and their application. The external decomposition theorem is cited without re-proving it.
- [Lin, Theorems 1.1 and 1.2](https://hexagonmath.org/pdf/2612.01761v1) already gives a linear excess bound and a stronger frequency criterion. The same residual triangle idea applies here. Section 5 of the manuscript proves inclusion of the frequency hypothesis, gives an explicit separation and spells out how changing just one frequency threshold in Lin's proof improves his numerical bound. Avoid using the ratio of stated constants as a proxy for novelty. The main methodological claim concerns placement at arbitrary frequencies using exchange, slot ordering and list colouring.
- [McGuinness](https://doi.org/10.1016/j.aam.2023.102593) gives n − q³ disjoint bases under the related ground-size bound. [Montgomery and Sauermann](https://arxiv.org/abs/2508.05601) obtain an asymptotic packing for general inputs. Here all n output bases are obtained for restricted inputs.
- Searches using the terms *parallel classes*, *short union*, *density close to one*, *corank*, *multiplicity* and *rainbow bases* located no matching 2% theorem. This is a limited literature search. Before submission check updated versions and citation trails, especially variants of bipartite list edge colouring and any subsequent optimization of Lin's proof.

## Numerical diagnostics

In addition to the symbolic proofs, exact integer tests covered the dyadic bound for 90,117 admissible (u, m) pairs up to m = 8192. I checked the discrete cutoff lower bound for all admissible (n, q) with 1 ≤ n ≤ 2500. The counts were 63,800 for 2%, 32,525 for 1%, and 3,752 for 0.08%. These diagnostics do not test an effective minimum rank for the triangle theorem.

To reproduce the cutoff test, let K be the largest permitted t. Use K = floor(bn) − q in the first two cases and K = floor((δn − q)/(1 + δ)) in the last. Verify that q + K ≤ δ(n − K) and that

    δ n (q + K + 1) − (1 + δ) K(K + 1)/2 ≥ q n.

The left side is the sum of non-strict lower bounds forced by failure at every candidate cutoff. Failure would make this sum strictly smaller than the actual deficit sum q n, a contradiction.

## Before external submission

- [ ] Obtain a human reading of the complete placement and completion proof, including the external hypotheses.
- [ ] Repeat the novelty check, verify all citations and decide whether the optional Lin threshold comparison merits inclusion.
- [ ] Confirm authorship, disclosures and exact code coverage against the pinned release. A formal proof of cutoff and matching lemmas alone leaves the basis-grid theorem dependent on the manuscript.
