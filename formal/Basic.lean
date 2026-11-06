import Mathlib

open BigOperators Finset

namespace Mot

/-! # Grids and measures -/

/-- A grid of prices. -/
abbrev Grid (n : ℕ) := Fin n → ℝ

/-- Masses on a fixed grid.  Positivity and unit mass are carried as
hypotheses rather than baked into a subtype. -/
abbrev Mass (n : ℕ) := Fin n → ℝ

/-- `μ` is a probability measure: non-negative masses summing to one. -/
def IsProb (μ : Mass n) : Prop := (∀ i, 0 ≤ μ i) ∧ ∑ i, μ i = 1

/-- The mean (forward) of `μ` on the grid `x`. -/
def mean (x : Grid n) (μ : Mass n) : ℝ := ∑ i, x i * μ i

/-- A grid is sorted when its prices are strictly increasing. -/
def Sorted (x : Grid n) : Prop := StrictMono x

/-! # Distances -/

/-- Total variation in our convention: Σᵢ |νᵢ − μᵢ|. -/
def tv (μ ν : Mass n) : ℝ := ∑ i, |ν i - μ i|

@[simp] theorem tv_nonneg (μ ν : Mass n) : 0 ≤ tv μ ν := sorry

/-- One atom of a signed difference is dominated by the total variation -/
theorem atom_le_tv {n : ℕ} (μ ν : Mass n) (i : Fin n) : |ν i - μ i| ≤ tv μ ν := sorry

/-- Every index of `Fin 2` is one of the two literals, in a form that `subst` can use. -/
lemma fin2_cases (k : Fin 2) : k = ⟨0, by decide⟩ ∨ k = ⟨1, by decide⟩ := sorry

/-- Two measures of equal total mass coincide exactly when their distance
vanishes. -/
theorem tv_eq_zero_iff {μ ν : Mass n} (hmass : ∑ i, μ i = ∑ i, ν i) :
    tv μ ν = 0 ↔ μ = ν := sorry

/-- The total mass of a measure, written separately because the repair problem
keeps it fixed. -/
def totalMass (μ : Mass n) : ℝ := ∑ i, μ i

