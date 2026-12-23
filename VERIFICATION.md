# Verification record · v0.1.0

[Paper](paper/rota_small_excess.pdf) · [Coverage by theorem](README.md#what-is-verified) · [Review](REVIEW.md)

Lean 4.36.0 and Mathlib v4.36.0, revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. A local build succeeded. The checks below refer only to the listed declarations. A conditional theorem can have a clean axiom report while still requiring mathematical hypotheses.

## Lean output

Run `lake build` and then `lake env lean Audit.lean`. The source is in [RotaSmallExcess/Main.lean](RotaSmallExcess/Main.lean).

```text
'RotaSmallExcess.denseMatching' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.extendOneLabel' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.tailDeficit' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.twoPercentCutoff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.eliminationMatching' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Finite diagnostics

Run `python3 paper/check_cutoffs.py` with assertions enabled.

```text
q <= n/50: 63800 cases
q <= n/100: 32525 cases
q <= n/1250: 3752 cases
Dyadic slot bound: 90117 cases
```

See the [technical review](REVIEW.md) for the design and limits of these checks. The manuscript and Lean code cover different parts of the argument.
