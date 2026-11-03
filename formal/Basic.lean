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
