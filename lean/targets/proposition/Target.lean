import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Asymptotics.Lemmas
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.MeasureTheory.Measure.Lebesgue.Complex
import Mathlib.Order.Interval.Finset.Fin

open scoped BigOperators ENNReal Topology
open Filter Asymptotics

/-- The product of distances over unordered pairs of entries in a tuple. -/
noncomputable def GhoshRamachandranCapacityOne.vandermonde {s : ℕ}
    (a : Fin s → ℂ) : ℝ :=
  ∏ i : Fin s, ∏ j ∈ Finset.Ioi i, ‖a i - a j‖

/-- The finite-point diameter, used at `s ≥ 2` in the limit. -/
noncomputable def GhoshRamachandranCapacityOne.pointDiameter (K : Set ℂ) (s : ℕ) : ℝ :=
  (⨆ a : {a : Fin s → ℂ // ∀ i, a i ∈ K}, GhoshRamachandranCapacityOne.vandermonde a.1) ^
    ((2 : ℝ) / (s * (s - 1) : ℝ))

/-- Logarithmic capacity one, expressed by the transfinite diameter. -/
def GhoshRamachandranCapacityOne.TransfiniteDiameterOne (K : Set ℂ) : Prop :=
  Filter.Tendsto (GhoshRamachandranCapacityOne.pointDiameter K) Filter.atTop (nhds 1)

/-- The monic degree-`n` polynomials whose complex roots lie in `K`. -/
def GhoshRamachandranCapacityOne.InP (K : Set ℂ) (n : ℕ) (p : Polynomial ℂ) : Prop :=
  p.Monic ∧ p.natDegree = n ∧ ∀ z : ℂ, p.IsRoot z → z ∈ K

/-- Planar Lebesgue measure of the strict unit lemniscate. -/
noncomputable def GhoshRamachandranCapacityOne.lemniscateArea (p : Polynomial ℂ) : ℝ≥0∞ :=
  MeasureTheory.volume {z : ℂ | ‖p.eval z‖ < 1}

/-- The infimum of unit-lemniscate areas at a fixed degree. -/
noncomputable def GhoshRamachandranCapacityOne.minimalArea (K : Set ℂ) (n : ℕ) : ℝ≥0∞ :=
  ⨅ (p : Polynomial ℂ) (_ : GhoshRamachandranCapacityOne.InP K n p),
    GhoshRamachandranCapacityOne.lemniscateArea p

/-- The two proposed asymptotic orders in Ghosh–Ramachandran, §4, p. 10. -/
def wishpool_target_prop : Prop :=
  ∀ K : Set ℂ, IsCompact K → K.Nonempty →
    GhoshRamachandranCapacityOne.TransfiniteDiameterOne K →
    (fun n : ℕ => (GhoshRamachandranCapacityOne.minimalArea K n).toReal) =Θ[Filter.atTop]
      (fun n : ℕ => 1 / (n : ℝ)) ∨
    (fun n : ℕ => (GhoshRamachandranCapacityOne.minimalArea K n).toReal) =Θ[Filter.atTop]
      (fun n : ℕ => 1 / Real.log n)
