# Verification record · private manuscript revision

[Paper](paper/rota_small_excess.pdf) · [Coverage by theorem](README.md#what-is-verified) · [Review](REVIEW.md) · [Literature comparison](NOVELTY.md)

Lean 4.36.0 and Mathlib v4.36.0, revision `fc4f59e577feb1a4956671bc04ac18aaaf8cd842`. A local build succeeded. The checks below refer only to the listed declarations. A conditional theorem can have a clean axiom report while still requiring mathematical hypotheses.

## Reproducible verification

Run `python3 scripts/verify.py` after the initial Mathlib cache setup described in the [README](README.md). The build passed. The audit permits only `propext`, `Classical.choice` and `Quot.sound` and rejects missing or unexpected reports. The script also requires all final theorem names to appear in the audit.

The [kernel replay](scripts/Replay.lean) succeeded for all 184 modules, including 163 third-party proof modules. It starts from the imported libraries, checks that no project module was preloaded, rejects local axiom declarations and uses `Lean.Kernel.Environment.replay` on each module in dependency order. This additional check uses Lean’s own kernel. It assumes the installed toolchain and library environment. The [source manifest](vendor/README.md) pins the four imported repositories and lists the two files ported to Lean 4.36.0.

## Lean output

Run `lake build` and then `lake env lean Audit.lean`. The conclusion [`rotaSmallExcess`](RotaSmallExcess/Full.lean) has no unproved graph, placement, or other mathematical premises. [Audit.lean](Audit.lean) also type-checks it against an independently stated goal in terms of Mathlib’s `Matroid`, finite sets of rows and singleton closures. The `#print axioms` checks include the graph theorem `BKLOT.cor16_ablp` and the public theorems in `RotaSmallExcess/`. The external source tree may emit linter or deprecation warnings on Lean 4.36.0. See the [proof map](README.md#what-is-verified) for the construction and its use in the revised paper.

```text
'RotaSmallExcess.Adapter.convertThreshold' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaAllocation.Partition.sum_card' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaAllocation.select' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaAllocation.occRank_cast' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaAllocation.occRank_law' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaAllocation.selectBases' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Family.trade' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.massBounds' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Family.total' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.balance' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.colourRequests' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.realCutoff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.onePercentCutoff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.earlierCutoff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.multipleExchange' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.rareImpliesTwoPercent' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.frequencyTest' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.densityOfCor16' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.externalDensity' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.thresholdOfCor16' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.rotaSmallExcess' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.onePercent' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.eightBasisPoints' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.frequencyCriterion' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.vacantRow' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.vacantCol' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.freeRow' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.freeCol' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.merge' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.extend' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.balanced' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.read' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.completeAt' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.Placed.complete' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.bit_true' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.bit_false' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.bit_le' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_sum' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_one' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_ext' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_mono' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_subtype' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_singleton' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_of_unique' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_not' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_union' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_split' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_remove' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_exchange' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_type' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_degree' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_uniq' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.matching' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.denseMatching' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.extendOneLabel' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.tailDeficit' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.twoPercentCutoff' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.eliminationMatching' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_early' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.sortDeficits' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.extendPrefix' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.goodTargets' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.placement' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.twoPercent' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.roundEdges' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.onePercentViaPlacement' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.earlierViaPlacement' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.weightedHall' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.weight_pos' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.weight_mul' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.placeReady' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.setGridFromLabels' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.setsOfThreshold' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.num_encard' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.labelGrid' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.replaceParallel' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.injectiveClasses' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.liftGrid' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.smallExcess' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.eliminateX' depends on axioms: [propext, Classical.choice, Quot.sound]
'RotaSmallExcess.reduceToEqualParts' depends on axioms: [propext, Classical.choice, Quot.sound]
'BKLOT.cor16_ablp' depends on axioms: [propext, Classical.choice, Quot.sound]
```

## Finite diagnostics

Run `python3 paper/check_cutoffs.py` with assertions enabled.

```text
q <= n/50: 63800 cases
q <= n/100: 32525 cases
q <= n/1250: 3752 cases
Dyadic slot bound: 90117 cases
```

The dyadic diagnostic covers an earlier draft. The paired-slot proof used in the current paper is verified in Lean.

See the [technical review](REVIEW.md) for the design and limits of these checks. The revised manuscript uses the proof sources from `3995924` without changes to the Lean project. The audit checks the stated formal results. It does not assess historical priority, every illustrative example or the prose of the manuscript.
