# Novelty assessment for few extra parallel classes

**22 December 2026 · Private literature review**

[Manuscript](paper/rota_small_excess.pdf) · [Proof review](REVIEW.md) · [Lean verification](VERIFICATION.md)

**Finding.** A positive linear excess allowance was already known. I found no prior result reaching the present 2% allowance for arbitrary input frequencies. The defensible contribution is a stronger numerical range, together with deterministic placement of arbitrary exceptional classes and a matching extension that preserves the chosen column bases.

## Direct comparison with Lin

Let the n input bases meet n+q parallel classes and count a class once per row that uses it. Work with the simplification on the used elements. A bound on classes allows many different original elements within a class.

| Result | Hypothesis for sufficiently large n | Comparison |
|---|---|---|
| [Y.-C. Lin, Theorem 1.1](https://hexagonmath.org/pdf/2612.01761v1) | q ≤ 10⁻⁶ n | The earlier paper already gets all n output bases. The ratio (1/50)/10⁻⁶ = 20,000 compares the two **stated excess coefficients** only. |
| [Lin, Theorem 1.2](https://hexagonmath.org/pdf/2612.01761v1) | At most 10⁻⁴ n classes appear in fewer than 0.99n rows. | This is a stronger comparison than the headline coefficient alone. Counting the frequent classes puts every such input inside the new 2% range. |
| Theorem 1.1 here | q ≤ n/50 | No frequency restriction or representability assumption. The minimum rank is existential. |

Indeed if h classes are infrequent, then 0.99n(n+q−h) ≤ n². Under Lin's second hypothesis, q/n ≤ 1/0.99−1+0.0001 < 0.010203 < 0.02. The converse fails. Section 5 constructs uniform examples with q = n/1250 additional classes appearing in half the rows. This separates the hypotheses even at 0.08%. These particular examples also have an elementary solution, so the separation alone says nothing about their difficulty.

[McGuinness, Theorem 1.2](https://arxiv.org/pdf/2107.07024#page=3) gives at least n−q³ disjoint transversal bases on n+q elements. [Montgomery and Sauermann, Theorems 1.5–1.6](https://arxiv.org/pdf/2508.05601#page=3) give asymptotic packing and covering for unrestricted inputs. The present conclusion is an exact partition in a restricted range.

## Proof contributions and shared ingredients

[Lin, §§2–3](https://hexagonmath.org/pdf/2612.01761v1#page=3) already chooses column targets, balances reciprocal weights and finishes with a dense triangle decomposition. Lin uses [Bérczi, Liu, Reis and Tarnawski, Theorem 1](https://arxiv.org/pdf/2608.13983#page=2) for balance and a permutation version of the lopsided local lemma for intermediate frequencies. The weighted equitability theorem bounds the difference between any two basis weights by the largest item weight. It is stronger than the balancing estimate needed here. The contribution to examine is the capacity and construction of the placement step.

1. Lemma 2.1 handles any specified set of up to ⌊n/16⌋ classes, including singletons. Multiple symmetric exchange balances reciprocal weights. Paired slots and list edge coloring assign the rows.
2. For q ≤ n/50, the remaining classes after that initial group occur in at least 17n/25 rows each. Successive matchings place the next classes up to 4n/25 in total, preserving all column targets. The deficit cutoff then gives the required density.
3. The 1% and 0.08% corollaries isolate routes without the matching extension. They are weaker guarantees included to explain the proof.

The graph input is prior work. [Allsop, Bowtell, Lesgourgues and Petrova, Theorem 1.3](https://arxiv.org/pdf/2609.37877#page=3) give a fractional bound below 0.769. [Barber et al., Corollary 1.6](https://arxiv.org/pdf/1603.01043#page=3) transfer it to exact decompositions with fixed slack. Juan Pablo Traverso Gianini's [fractional formalization](https://github.com/jtraverso/fractional-triangle-decompositions-tripartite/tree/d2331132eac8b9c9c1891ba14162745d567ebfdb) supplies 0.76895, and the [formalized transfer](https://github.com/jtraverso/triangle-decompositions-tripartite/tree/fd5c713e00cc03454878cdfc3acd8a7c9b0c19de) gives the needed exact theorem. See the [pinned dependencies](vendor/README.md).

[Lin's author notes for v1, 14 December 2026](https://hexagonmath.org/2612.01761v1) describe a Lean proof with the graph theorem as a hypothesis. Here the formal proof imports the graph proof. This distinction concerns verification coverage. Lin's mathematical result retains its place in the comparison.

## Search limits

Search terms included parallel classes, multiplicity, corank, density close to one, small union, rainbow bases, list edge coloring and triangle decomposition. Before submission, check later versions of Lin's paper and any optimization of its frequency constants.

The search covered arXiv titles, abstracts and full text, Hexagon's collection of Rota papers and public web results. I compared the statements and relevant proof steps of the closest sources. This is a dated assessment of public work, with no claim of priority. A recent preprint, an unpublished manuscript or a reduction from a differently stated theorem could change it. Lean checks the formal conclusions, independently of this assessment.
