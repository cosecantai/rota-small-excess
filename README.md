# Rota’s Basis Conjecture with Few Extra Parallel Classes

**A 2% allowance for extra parallel classes in sufficiently large rank, formally verified in Lean 4.**

Let $n$ bases of a rank-$n$ matroid meet at most $1.02n$ parallel classes in total. For all sufficiently large $n$, the bases can be permuted within their rows so that every column is a basis. Each occurrence is used exactly once. The proof gives no explicit starting rank.

[Lin](https://hexagonmath.org/pdf/2612.01761v1) proved an earlier linear bound. The 2% result uses paired slots to place exceptional classes, extends the placement by matchings and fills the remaining cells using a triangle decomposition.

| Resource | Link |
|---|---|
| Paper | [Read the PDF](paper/rota_small_excess.pdf) · [LaTeX source](paper/rota_small_excess.tex) |
| Theorem 1.1 · 2% excess | [`RotaSmallExcess.rotaSmallExcess`](RotaSmallExcess/Full.lean#L64) |
| Corollary 4.2 · 1% excess | [`RotaSmallExcess.onePercent`](RotaSmallExcess/Full.lean#L75) |
| Corollary 4.3 · 0.08% excess | [`RotaSmallExcess.eightBasisPoints`](RotaSmallExcess/Full.lean#L86) |
| Section 5 · Frequency condition | [`RotaSmallExcess.frequencyCriterion`](RotaSmallExcess/Full.lean#L97) |
| Verification | [Lean audit](Audit.lean) · [Build and kernel checks](VERIFICATION.md) |
| Review | [Proof review](REVIEW.md) · [Prior work and novelty](NOVELTY.md) |
| Private prerelease | [v0.2.0](https://github.com/cosecantai/rota-small-excess/releases/tag/v0.2.0) · Cosecant AI · 22 December 2026 |

**Related papers** · [Rectangular rainbow bases](https://github.com/cosecantai/rota-rectangular) · [High-girth matroids](https://github.com/cosecantai/rota-high-girth)

## What is verified

**Theorem 1.1 is verified end to end.** [`rotaSmallExcess`](RotaSmallExcess/Full.lean) proves the 2% result for all sufficiently large ranks. Its only axioms are Lean’s standard `propext`, `Classical.choice` and `Quot.sound`. The revised paper explains the full verification, including the graph input.

The theorem gives a single starting rank N for all matroids on arbitrary ground types. For n ≥ N it takes an arbitrary rank-n matroid M and n input bases. It counts the distinct singleton closures among used elements, which represent parallel classes since a basis contains no loops. The bound is 50 times the count ≤ 51n. It produces an n × n array. Every row lists its input basis without repetition. Every column lists a basis of M without repetition. No explicit minimum rank is computed.

| Step | Lean development |
|---|---|
| Simplify labels and lift permutations | [Theorem](RotaSmallExcess/Theorem.lean) proves independence of the labels within each row, passes to a matroid on the classes and restores the original entries. |
| Multiple symmetric exchange | [Allocation](RotaSmallExcess/Allocation.lean) and [Exchange](RotaSmallExcess/Exchange.lean) prove finite rank allocation and the exchange argument for two possibly overlapping bases. |
| Placement of arbitrary exceptional labels | [Balance](RotaSmallExcess/Balance.lean), [Placement](RotaSmallExcess/Placement.lean), [Slots](RotaSmallExcess/Slots.lean) and [Colour](RotaSmallExcess/Colour.lean) prove Lemma 2.1, including load balancing, tag transfers, slot assignment, deferred acceptance and list colouring. |
| Selection and extension | [Main](RotaSmallExcess/Main.lean), [Order](RotaSmallExcess/Order.lean) and [Incidence](RotaSmallExcess/Incidence.lean) sort deficits, prove the 2% cutoff by integer sums and extend the placement one matching at a time with the same targets. |
| Completion | [Grid](RotaSmallExcess/Grid.lean) and [Triangles](RotaSmallExcess/Triangles.lean) build the residual graph, establish local balance, eliminate surplus rows and columns using matchings, and combine all triangles into a full grid. |
| Triangle theorem and final statement | [Adapter](RotaSmallExcess/Adapter.lean) constructs a simple tripartite graph on the active vertices and turns its triangle decomposition into incidence counts. [Statements](RotaSmallExcess/Statements.lean) and [Full](RotaSmallExcess/Full.lean) combine the proofs for arbitrary input bases as sets. |

The [vendored libraries](vendor/README.md) supply the graph theorem. The Lean proof uses the stronger fractional result of [Allsop, Bowtell, Lesgourgues and Petrova](https://arxiv.org/abs/2609.37877) and the [Barber et al. transfer](https://arxiv.org/abs/1603.01043), via [Juan Pablo Traverso Gianini’s Lean formalization](https://github.com/jtraverso/triangle-decompositions-tripartite). The [vendored proof](vendor/BKLOT/Thm11.lean) of `BKLOT.cor16_ablp` gives an exact decomposition for sufficiently large graphs with minimum partite degree ratio above 769/1000 − 1/20000 by any fixed positive amount. Choosing the slack to reach 801/1000 supplies the input in [Triangles](RotaSmallExcess/Triangles.lean). There is no assumption of the external theorem in `rotaSmallExcess`. The paper also explains how the He–Cheng fractional theorem would provide an alternative route.

### Details of the formal proof

The Lean proof minimizes the sum of squared basis weights. An exchange preserves the sum of the two changed weights and makes both strictly smaller than the larger of their two old weights, which strictly decreases this potential.

Slot assignment in the paper and Lean uses pairs of slots. After odd slot d, each exceptional label of frequency m ≥ max(8, 2(d+1)) requests two distinct columns for slots d+1 and d+2. Each has at least m−d remaining columns. Give each request weight 2/m. The total available weight per request is at least one, and the column load bound of 1/4 keeps total incoming weight at most one. Hall gives the two slots in a single matching. For any slot e ≥ 1, the tags and all exceptional labels with m ≥ max(8, 2e) collectively use at most ⌊e/2⌋+1 positions through e in each column. Fewer than e/2 other exceptional labels with m ≥ 8 can occur there, by the same load bound. Hence at most e requests have slot at most e, which suffices for list colouring.

The [rounding lemma](RotaSmallExcess/Rounding.lean) from the paper is also verified separately. It treats each edge as an item to allocate to one endpoint. Allocation at the left endpoint pays for an unselected edge, and allocation at the right pays for a selected edge. The proof then trims the selection to the exact left demands.

The [general frequency test](RotaSmallExcess/FrequencyTest.lean) keeps all existing placements. The [general cutoff](RotaSmallExcess/Cutoff.lean) sums a decreasing affine function at integer endpoints. Its 1% and 0.08% specializations feed the [two placement-only proofs](RotaSmallExcess/Routes.lean), with required graph densities 81% and 96.001% respectively. These prove `onePercent` and `eightBasisPoints` independently of the 2% cutoff. Both use the same formalized transfer theorem. [Frequency](RotaSmallExcess/Frequency.lean) proves the Section 5 implication from the low-frequency count to the 2% hypothesis, applied by `frequencyCriterion`. Literature and novelty claims are outside the formal proof.

An additional [Python diagnostic](paper/check_cutoffs.py) tests 100,077 cutoff cases across the three routes and 90,117 dyadic slot inequalities from the earlier draft. The finite tests are a way to find errors. They give no guarantee beyond the tested cases.

## Reproduce the checks

With the pinned Lean and Mathlib v4.36.0 and Python 3.10 or newer, run these commands from the repository root. The cache command is for initial setup.

```sh
lake exe cache get
python3 scripts/verify.py
```

[verify.py](scripts/verify.py) builds the proof, runs [Audit.lean](Audit.lean), rejects unexpected axiom dependencies and rechecks each local module with Lean’s kernel. [Replay.lean](scripts/Replay.lean) loads the library dependencies once and replays the project declarations in import order. This uses the same Lean kernel as the build.

Optional finite diagnostics and PDF generation use Python and TeX Live with pdfLaTeX and latexmk.

```sh
python3 paper/check_cutoffs.py
(cd paper && latexmk -pdf -halt-on-error rota_small_excess.tex)
```

The recorded results are in [VERIFICATION.md](VERIFICATION.md). The audit covers all 84 exported theorems in `RotaSmallExcess/`, plus `BKLOT.cor16_ablp`. The audit file independently states all four final goals without project definitions.

## Review status

- **Done.** Internal review, finite diagnostics, end-to-end Lean verification of Theorem 1.1, both placement-only corollaries and the frequency implication, revised manuscript and PDF, and [literature comparison](NOVELTY.md) dated 22 December 2026.
- **Current.** Private prerelease `v0.2.0` includes the proofs from [`3995924`](https://github.com/cosecantai/rota-small-excess/commit/3995924) and the revised manuscript. The formal proof includes the graph theorem used to complete the grid. The [earlier prerelease](https://github.com/cosecantai/rota-small-excess/releases/tag/v0.1.0) preserves the partial verification.
- **Remaining.** Review the exceptional-label placement and check that each extension preserves the column targets. Obtain independent human review of the mathematics and priority, then confirm citations, contributors, authorship and distribution terms before submission.

The arguments originated in Cosecant AI research. OpenAI Codex assisted with mathematical review, writing, computation and Lean proofs. The paper describes the provenance in more detail. This repository and paper remain private. The third-party proofs in `vendor/` retain their own licenses.
