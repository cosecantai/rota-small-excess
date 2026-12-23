# Rota’s Basis Conjecture with Few Extra Parallel Classes

**Cosecant AI · Private working paper · v0.1.0 · 22 December 2026**

[Read the PDF](paper/rota_small_excess.pdf) · [LaTeX](paper/rota_small_excess.tex) · [Proof review](REVIEW.md) · [Lean](RotaSmallExcess/Main.lean) · [Check results](VERIFICATION.md)

For sufficiently large rank n, the manuscript gives a full basis grid when the n prescribed bases together meet at most 1.02n parallel classes. Each occurrence stays in its input row. There is no explicit minimum rank.

The Cosecant study supplied the exceptional-label placement method and the 0.08% route. Subsequent work combined it with a stronger fractional triangle theorem and matchings for frequent labels. The paper distinguishes the 2%, 1% and 0.08% routes. The separate tiny all-ranks bound is outside this manuscript.

## What is verified

This is a private research draft of a special case of Rota’s basis conjecture. The Lean project verifies selected steps. The full result still requires review of the written argument.

| Paper | Lean declarations in `RotaSmallExcess` | Coverage |
|---|---|---|
| Lemma 3.1 | `tailDeficit`, `extendOneLabel` | Deficit bound from a decreasing sequence and a bijection for one further label given occupied-cell bounds. |
| Matching argument and Proposition 3.3 | `denseMatching`, `eliminationMatching` | Balanced perfect matchings, including the numerical elimination conditions for the 2% case. |
| Lemma 4.1 at 2% | `twoPercentCutoff` | Integer cutoff with q ≤ n/50 and both degree inequalities. The argument sums discrete lower bounds directly. |

The exchange and list-colouring argument for the initial labels, the construction of the incidence graph, its decomposition and the passage to a full grid remain in the written proof. The 1% and 0.08% alternatives have no separate Lean proof.

An additional [Python diagnostic](paper/check_cutoffs.py) tests 100,077 cutoff cases across the three routes and 90,117 dyadic slot inequalities. The finite tests are a way to find errors. They give no guarantee beyond the tested cases.

## Reproduce the checks

Use Lean and Mathlib v4.36.0 as pinned, Python 3.10 or newer, and a TeX Live installation with pdfLaTeX and latexmk. From the repository root run the following. The first command retrieves the Mathlib cache.

```sh
lake exe cache get
lake build
lake env lean Audit.lean
python3 paper/check_cutoffs.py
(cd paper && latexmk -pdf -halt-on-error rota_small_excess.tex)
```

Compare the reported dependencies and counts with [VERIFICATION.md](VERIFICATION.md). The audit covers all 5 exported theorems in the local Lean code.

## Review status

- **Done.** Manuscript, internal proof and literature review, executable diagnostics, partial Lean development and axiom audit.
- **Current.** Private circulation for review. Independent review should start with the unrestricted placement lemma and then check that the column targets remain fixed during the matching extension.
- **Remaining.** Verify novelty and every citation against current sources, obtain human mathematical review, and confirm contributors, authorship and distribution terms before any public submission.

The arguments originated in Cosecant AI research. OpenAI Codex assisted with mathematical review, writing, computation and Lean proofs. The paper describes the provenance in more detail. This repository is private. No public reuse license is granted by this release.
