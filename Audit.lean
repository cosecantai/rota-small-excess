import RotaSmallExcess

-- Check all public theorems in the source modules.
#print axioms RotaSmallExcess.Adapter.convertThreshold
#print axioms RotaAllocation.Partition.sum_card
#print axioms RotaAllocation.select
#print axioms RotaAllocation.occRank_cast
#print axioms RotaAllocation.occRank_law
#print axioms RotaAllocation.selectBases
#print axioms RotaSmallExcess.Family.trade
#print axioms RotaSmallExcess.massBounds
#print axioms RotaSmallExcess.Family.total
#print axioms RotaSmallExcess.balance
#print axioms RotaSmallExcess.colourRequests
#print axioms RotaSmallExcess.realCutoff
#print axioms RotaSmallExcess.onePercentCutoff
#print axioms RotaSmallExcess.earlierCutoff
#print axioms RotaSmallExcess.multipleExchange
#print axioms RotaSmallExcess.rareImpliesTwoPercent
#print axioms RotaSmallExcess.Placed.frequencyTest
#print axioms RotaSmallExcess.densityOfCor16
#print axioms RotaSmallExcess.externalDensity
#print axioms RotaSmallExcess.thresholdOfCor16
#print axioms RotaSmallExcess.rotaSmallExcess
#print axioms RotaSmallExcess.onePercent
#print axioms RotaSmallExcess.eightBasisPoints
#print axioms RotaSmallExcess.frequencyCriterion
#print axioms RotaSmallExcess.Placed.vacantRow
#print axioms RotaSmallExcess.Placed.vacantCol
#print axioms RotaSmallExcess.Placed.freeRow
#print axioms RotaSmallExcess.Placed.freeCol
#print axioms RotaSmallExcess.Placed.merge
#print axioms RotaSmallExcess.Placed.extend
#print axioms RotaSmallExcess.Placed.balanced
#print axioms RotaSmallExcess.Placed.read
#print axioms RotaSmallExcess.Placed.completeAt
#print axioms RotaSmallExcess.Placed.complete
#print axioms RotaSmallExcess.bit_true
#print axioms RotaSmallExcess.bit_false
#print axioms RotaSmallExcess.bit_le
#print axioms RotaSmallExcess.num_sum
#print axioms RotaSmallExcess.num_zero
#print axioms RotaSmallExcess.num_one
#print axioms RotaSmallExcess.num_bound
#print axioms RotaSmallExcess.num_ext
#print axioms RotaSmallExcess.num_mono
#print axioms RotaSmallExcess.num_pos
#print axioms RotaSmallExcess.num_subtype
#print axioms RotaSmallExcess.num_singleton
#print axioms RotaSmallExcess.num_of_unique
#print axioms RotaSmallExcess.num_not
#print axioms RotaSmallExcess.num_union
#print axioms RotaSmallExcess.num_split
#print axioms RotaSmallExcess.num_remove
#print axioms RotaSmallExcess.num_exchange
#print axioms RotaSmallExcess.num_type
#print axioms RotaSmallExcess.num_degree
#print axioms RotaSmallExcess.num_uniq
#print axioms RotaSmallExcess.matching
#print axioms RotaSmallExcess.denseMatching
#print axioms RotaSmallExcess.extendOneLabel
#print axioms RotaSmallExcess.tailDeficit
#print axioms RotaSmallExcess.twoPercentCutoff
#print axioms RotaSmallExcess.eliminationMatching
#print axioms RotaSmallExcess.num_early
#print axioms RotaSmallExcess.sortDeficits
#print axioms RotaSmallExcess.extendPrefix
#print axioms RotaSmallExcess.goodTargets
#print axioms RotaSmallExcess.placement
#print axioms RotaSmallExcess.twoPercent
#print axioms RotaSmallExcess.roundEdges
#print axioms RotaSmallExcess.onePercentViaPlacement
#print axioms RotaSmallExcess.earlierViaPlacement
#print axioms RotaSmallExcess.weightedHall
#print axioms RotaSmallExcess.weight_pos
#print axioms RotaSmallExcess.weight_mul
#print axioms RotaSmallExcess.placeReady
#print axioms RotaSmallExcess.setGridFromLabels
#print axioms RotaSmallExcess.setsOfThreshold
#print axioms RotaSmallExcess.num_encard
#print axioms RotaSmallExcess.labelGrid
#print axioms RotaSmallExcess.replaceParallel
#print axioms RotaSmallExcess.injectiveClasses
#print axioms RotaSmallExcess.liftGrid
#print axioms RotaSmallExcess.smallExcess
#print axioms RotaSmallExcess.eliminateX
#print axioms RotaSmallExcess.reduceToEqualParts
#print axioms BKLOT.cor16_ablp

-- Independent check of the full mathematical signature.
example : ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ {E : Type*} (M : Matroid E) (B : Fin n → Set E),
    M.eRank = n → (∀ i, M.IsBase (B i)) →
    50 * ((fun x => M.closure {x}) '' (⋃ i, B i)).ncard ≤ 51 * n →
    ∃ f : Fin n → Fin n → E,
      (∀ i, Function.Injective (f i) ∧ Set.range (f i) = B i) ∧
      (∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range (fun i => f i j))) :=
  RotaSmallExcess.rotaSmallExcess

-- The two placement-only corollaries.
example : ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ {E : Type*} (M : Matroid E) (B : Fin n → Set E),
    M.eRank = n → (∀ i, M.IsBase (B i)) →
    100 * ((fun x => M.closure {x}) '' (⋃ i, B i)).ncard ≤ 101 * n →
    ∃ f : Fin n → Fin n → E,
      (∀ i, Function.Injective (f i) ∧ Set.range (f i) = B i) ∧
      (∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range (fun i => f i j))) :=
  RotaSmallExcess.onePercent

example : ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ {E : Type*} (M : Matroid E) (B : Fin n → Set E),
    M.eRank = n → (∀ i, M.IsBase (B i)) →
    1250 * ((fun x => M.closure {x}) '' (⋃ i, B i)).ncard ≤ 1251 * n →
    ∃ f : Fin n → Fin n → E,
      (∀ i, Function.Injective (f i) ∧ Set.range (f i) = B i) ∧
      (∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range (fun i => f i j))) :=
  RotaSmallExcess.eightBasisPoints

-- The low-frequency hypothesis, expanded into an explicit class count.
example : ∃ N : ℕ, ∀ n : ℕ, N ≤ n → ∀ {E : Type*} (M : Matroid E) (B : Fin n → Set E),
    M.eRank = n → (∀ i, M.IsBase (B i)) →
    10000 * {z ∈ (fun x => M.closure {x}) '' (⋃ i, B i) |
      100 * {i | z ∈ (fun x => M.closure {x}) '' B i}.ncard < 99 * n}.ncard ≤ n →
    ∃ f : Fin n → Fin n → E,
      (∀ i, Function.Injective (f i) ∧ Set.range (f i) = B i) ∧
      (∀ j, Function.Injective (fun i => f i j) ∧ M.IsBase (Set.range (fun i => f i j))) :=
  RotaSmallExcess.frequencyCriterion
