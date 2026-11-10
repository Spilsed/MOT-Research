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

/-! # Call curves and the convex order -/

/-- The call curve `p ↦ Σ_i (p − x_i)⁺ μ_i`, with `t⁺ := max t 0`. -/
def call (x : Grid n) (μ : Mass n) (p : ℝ) : ℝ := ∑ i, max (p - x i) 0 * μ i

/-- The put curve `p ↦ Σ_i (x_i − p)⁺ μ_i`. -/
def put (x : Grid n) (μ : Mass n) (p : ℝ) : ℝ := ∑ i, max (x i - p) 0 * μ i

/-- Call curves are convex and increasing in the strike. -/
theorem call_mono (x : Grid n) (μ : Mass n) {p q : ℝ} (hpq : p ≤ q)
    (hμ : IsProb μ) : call x μ p ≤ call x μ q := sorry

/-- On a probability measure the call curve determines the put curve by
put-call parity. -/
theorem put_eq_call_add_mean_sub (x : Grid n) (μ : Mass n) (p : ℝ)
    (hmass : totalMass μ = 1) :
    put x μ p = call x μ p + mean x μ - p := sorry

/-- Put-call parity for an unnormalised grid measure. -/
theorem put_eq_call_add_total_sub (x : Grid n) (μ : Mass n) (p : ℝ) :
    put x μ p = call x μ p + mean x μ - p * totalMass μ := sorry

/-! # The convex order -/

/-- μ⪯𞁞ₓν on a common grid: equal total mass and pointwise no larger call
curves.  For probability measures this is equivalent to equality of means plus
dominance of the call curves (`Order.cx_iff_call`). -/
def cxBelow (n : ℕ) (x : Grid n) (μ ν : Mass n) : Prop :=
  totalMass μ = totalMass ν ∧ ∀ p : ℝ, call x μ p ≤ call x ν p

/-- Call dominance pins the mass only one way. If the two call curves of
`μ` and `ν` are ordered pointwise and the means agree, then comparing them at a
strike above the whole grid gives `totalMass μ ≤ totalMass ν`. -/
theorem cx_mass_le_of_call (x : Grid n) (μ ν : Mass n)
    (hmean : mean x μ = mean x ν) (hcall : ∀ p, call x μ p ≤ call x ν p) :
    totalMass μ ≤ totalMass ν := sorry

/-- The single point of `Fin 1`. -/
def onePt : Fin 1 := ⟨0, by omega⟩

@[simp] theorem sum_Fin_one (f : Fin 1 → ℝ) : ∑ i, f i = f onePt := sorry

/-- On the one-point grid: the prices, and the two measures `δ₀`, `2 • δ₀`. -/
def xOne : Grid 1 := fun _ => 0
def muOne : Mass 1 := fun _ => 1
def nuOne : Mass 1 := fun _ => 2

/-- The mass hypothesis in `cxBelow` is genuine extra structure: equal means and
pointwise dominated call curves do **not** force equal mass.  On the one-point
grid, `muOne = δ₀` and `nuOne = 2 • δ₀` have the same mean and ordered call
curves but masses `1` and `2`. -/
theorem mean_one_eq : mean xOne muOne = mean xOne nuOne := sorry

theorem call_one_le : ∀ p, call xOne muOne p ≤ call xOne nuOne p := sorry

theorem mass_one_ne : totalMass muOne ≠ totalMass nuOne := sorry

theorem mass_not_determined : ∃ (x : Grid 1) (μ ν : Mass 1),
    mean x μ = mean x ν ∧ (∀ p, call x μ p ≤ call x ν p) ∧ totalMass μ ≠ totalMass ν := sorry

end Mot
