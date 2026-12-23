# Rota’s Basis Conjecture with Few Extra Parallel Classes

**A 2% allowance for extra parallel classes in sufficiently large rank, formally verified in Lean 4.**

Let $n$ bases of a rank-$n$ matroid meet $n+q$ parallel classes in total.
[Theorem 1.1](paper/rota_small_excess.pdf#page=1) gives an ordering of each
basis so that all $n$ columns are bases whenever $q \le n/50$ and $n$ is
sufficiently large. The same starting rank works for all matroids and
inputs. The proof gives no numerical value for it.

> **Why the targets matter.** Suppose two labels each occur just once,
> both in the same row. If a proposed column requests both labels, they
> would need the same cell. The placement lemma chooses the column bases
> and places the exceptional labels together to prevent such conflicts.

| Resource | Link |
|---|---|
| Paper | [Rota’s Basis Conjecture with Few Extra Parallel Classes](paper/rota_small_excess.pdf) · [LaTeX source](paper/rota_small_excess.tex) |
| Lean 4 / Mathlib proof | [`RotaSmallExcess.rotaSmallExcess`](RotaSmallExcess/Full.lean#L64) |
| Placement-only corollaries | [`RotaSmallExcess.onePercent`](RotaSmallExcess/Full.lean#L75) · [`RotaSmallExcess.eightBasisPoints`](RotaSmallExcess/Full.lean#L86) |
| Frequency condition | [`RotaSmallExcess.frequencyCriterion`](RotaSmallExcess/Full.lean#L97) |
| Reproduction | [Ancillary files](paper/README.txt) · [Finite checks](scripts/checks.py) · [Verification record](VERIFICATION.md) |
| Private prerelease | [v0.2.0](https://github.com/cosecantai/rota-small-excess/releases/tag/v0.2.0) |

## From exceptional classes to a full grid

[The placement lemma](paper/rota_small_excess.pdf#page=2) handles any
$\lfloor n/16\rfloor$ classes. Choose the least frequent ones first.
Then every remaining class occurs in at least $17n/25$ rows, so matchings
can place further classes without changing the column targets.

The remaining task is a triangle decomposition. Each triangle specifies a
row, a column and a label. It fills one vacancy, uses one input occurrence
and satisfies one request. The [formal proof of the graph theorem](vendor/README.md)
is included in the repository.

## Related results

[Lin, Theorems 1.1 and 1.2](https://hexagonmath.org/pdf/2612.01761v1)
established a linear excess bound and a separate frequency criterion.
[Section 5](paper/rota_small_excess.pdf#page=7) compares both hypotheses
with the 2% bound. The two approaches share the choice of target bases,
reciprocal weights and the final triangle decomposition. Here the placement
step uses paired slots and list edge coloring, followed by a matching extension.

The other papers in this series cover
[rectangular rainbow bases](https://github.com/cosecantai/rota-rectangular) and
[high-girth matroids](https://github.com/cosecantai/rota-high-girth).

## The theorem (`RotaSmallExcess/Full.lean`)

```lean
theorem rotaSmallExcess :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ {E : Type*} (M : Matroid E) (B : Fin n → Set E),
      M.eRank = n → (∀ i, M.IsBase (B i)) →
      50 * ((fun x => M.closure {x}) '' (⋃ i, B i)).ncard ≤ 51*n →
      ∃ f : Fin n → Fin n → E,
        (∀ i, Function.Injective (f i) ∧ Set.range (f i) = B i) ∧
        (∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range (fun i => f i j)))
```

The image under `fun x => M.closure {x}` counts distinct parallel classes
among used elements. All these elements are nonloops. The inequality
$50(n+q) \le 51n$ is precisely $q \le n/50$. Each row and each column of
the resulting array is injective.

[Corollaries 4.2 and 4.3](paper/rota_small_excess.pdf#page=7) obtain
1% and 0.08% using the placement lemma alone for the exceptional classes.
[Full.lean](RotaSmallExcess/Full.lean#L97) also proves the implication from
Lin's frequency condition.

```lean
theorem onePercent :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ {E : Type*} (M : Matroid E) (B : Fin n → Set E),
      M.eRank = n → (∀ i, M.IsBase (B i)) →
      100 * ((fun x => M.closure {x}) '' (⋃ i, B i)).ncard ≤ 101*n →
      ∃ f : Fin n → Fin n → E,
        (∀ i, Function.Injective (f i) ∧ Set.range (f i) = B i) ∧
        (∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range (fun i => f i j)))

theorem eightBasisPoints :
    ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ {E : Type*} (M : Matroid E) (B : Fin n → Set E),
      M.eRank = n → (∀ i, M.IsBase (B i)) →
      1250 * ((fun x => M.closure {x}) '' (⋃ i, B i)).ncard ≤ 1251*n →
      ∃ f : Fin n → Fin n → E,
        (∀ i, Function.Injective (f i) ∧ Set.range (f i) = B i) ∧
        (∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range (fun i => f i j)))
```

## Status

* Lean `v4.36.0` and Mathlib `v4.36.0`.
* The Lean sources contain no `sorry`, `admit`, `native_decide` or user-declared `axiom`.
* [Audit.lean](Audit.lean) checks the final statements and the axiom dependencies of 85
  declarations. The only axioms reported are `propext`, `Classical.choice` and `Quot.sound`.
* Lean's kernel replay passed for 184 modules. Lean checks the 2% theorem, both
  placement-only corollaries and the frequency implication. The imported graph proof is
  included in the audit, with 163 third-party modules in the kernel replay.
* The revised paper, [proof review](REVIEW.md) and [literature comparison](NOVELTY.md)
  are ready for independent review. The current focus is
  the placement lemma, fixed column targets and graph reduction.
* Priority and contributor approval remain open.

## Layout

| Step | Lean development |
|---|---|
| Simplify labels and lift permutations | [Theorem](RotaSmallExcess/Theorem.lean) proves independence of the labels within each row, passes to a matroid on the classes and restores the original entries. |
| Multiple symmetric exchange | [Allocation](RotaSmallExcess/Allocation.lean) and [Exchange](RotaSmallExcess/Exchange.lean) prove finite rank allocation and the exchange argument for two possibly overlapping bases. |
| Placement of arbitrary exceptional labels | [Balance](RotaSmallExcess/Balance.lean), [Placement](RotaSmallExcess/Placement.lean), [Slots](RotaSmallExcess/Slots.lean) and [Colour](RotaSmallExcess/Colour.lean) prove Lemma 2.1, including load balancing, tag transfers, slot assignment, deferred acceptance and list colouring. |
| Selection and extension | [Main](RotaSmallExcess/Main.lean), [Order](RotaSmallExcess/Order.lean) and [Incidence](RotaSmallExcess/Incidence.lean) sort deficits, prove the 2% cutoff by integer sums and extend the placement one matching at a time with the same targets. |
| Completion | [Grid](RotaSmallExcess/Grid.lean) and [Triangles](RotaSmallExcess/Triangles.lean) build the residual graph, establish local balance, eliminate surplus rows and columns using matchings, and combine all triangles into a full grid. |
| Triangle theorem and final statement | [Adapter](RotaSmallExcess/Adapter.lean) constructs a simple tripartite graph on the active vertices and turns its triangle decomposition into incidence counts. [Statements](RotaSmallExcess/Statements.lean) and [Full](RotaSmallExcess/Full.lean) combine the proofs for arbitrary input bases as sets. |

## Differences from the paper’s proofs

The paper compares a decreasing affine function with its integral.
[Cutoff.lean](RotaSmallExcess/Cutoff.lean) proves the corresponding bound
with finite sums. [Full.lean](RotaSmallExcess/Full.lean) uses one proved
graph theorem for all three excess bounds, including the 0.08% case where
the paper also gives an alternative based on an earlier exact theorem.

The [fractional theorem](https://arxiv.org/abs/2609.37877) and the
[transfer to exact decompositions](https://arxiv.org/abs/1603.01043)
enter through Juan Pablo Traverso Gianini’s
[Lean formalization](https://github.com/jtraverso/triangle-decompositions-tripartite).
The checked fractional threshold is 0.76895. The 2% proof needs 0.801,
leaving 0.03205 of slack. [Adapter.lean](RotaSmallExcess/Adapter.lean)
converts the graph decomposition into the incidence counts for the grid.

## Building

Install [elan](https://github.com/leanprover/elan) and Git. From the repository root, run

```sh
lake exe cache get
lake build
```

To run the axiom audit and kernel replay as well, use Python 3.10 or later.

```sh
python3 scripts/verify.py
```

[The verification script](scripts/verify.py) builds the project, runs [Audit.lean](Audit.lean)
and calls [Replay.lean](scripts/Replay.lean) in dependency order. The
[ancillary guide](paper/README.txt) lists the exact statements and checks.

To run the finite diagnostics and rebuild the paper with TeX Live, run

```sh
python3 scripts/checks.py
(cd paper && latexmk -pdf -halt-on-error rota_small_excess.tex)
```

An additional [Python diagnostic](scripts/checks.py) tests 100,077 cutoff cases across
the three routes and 90,117 dyadic slot inequalities from the earlier draft. The
finite tests are a way to find errors. They give no guarantee beyond the tested cases.

## License

The arguments originated in Cosecant AI research. OpenAI Codex assisted with
mathematical review, writing, computation and Lean proofs. The paper describes the
provenance in more detail. This repository and paper remain private. The third-party
proofs in [vendor/](vendor/README.md) retain their own licenses.
No public reuse license is granted for the original work.
