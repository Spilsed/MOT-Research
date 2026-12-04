import Mot.Variance

open Finset

namespace Mot.Chain
open Mot
open Mot.Variance

noncomputable def injected (x : Grid n) (m : ℕ) (ρ : ℕ → Mass n) : ℝ :=
  ∑ p ∈ Finset.range m, ∑ k : Fin n, QAt x k * slack x (ρ (p + 1) - ρ p) k

/-- Every hinge injects strictly positive variance -/
theorem QAt_pos (x : Grid n) (hx : Sorted x) {k : Fin n} (hk : Interior k) : 0 < QAt x k := sorry

/-- The put functional is additive. -/
theorem put_sub (x : Grid n) (μ ν : Mass n) (p : ℝ) :
    put x (μ - ν) p = put x μ p - put x ν p := sorry

/-- The call functional is additive. -/
theorem call_sub (x : Grid n) (μ ν : Mass n) (p : ℝ) :
    call x (μ - ν) p = call x μ p - call x ν p := sorry

/-- The call curve of the zero measure vanishes. -/
theorem call_zero (x : Grid n) (p : ℝ) : call x 0 p = 0 := sorry

theorem put_zero (x : Grid n) (p : ℝ) : put x 0 p = 0 := sorry

/-- A signed measure with vanishing total mass and vanishing mean has the same call and put curve
at the grid points. -/
theorem call_eq_put_at (x : Grid n) (μ : Mass n) (hm : totalMass μ = 0) (hf : mean x μ = 0)
    (j : Fin n) : call x μ (x j) = put x μ (x j) := sorry

/-- Each summand of 𝒱 is non-negative as soon as the link is in convex order. -/
theorem term_nonneg (x : Grid n) (hx : Sorted x) (δ : Mass n) (hδ : ∀ k : Fin n, Interior k →
    0 ≤ put x δ (x k)) (k : Fin n) : 0 ≤ QAt x k * slack x δ k := sorry

/-- Every hinge width is non-negative: strictly positive at an interior knot, zero otherwise. -/
theorem QAt_nonneg (x : Grid n) (hx : Sorted x) (k : Fin n) : 0 ≤ QAt x k := sorry

/-- forward direction. If `α ⪯_cx β` and the
two marginals also have the same mean then the spreading intensity injected at every interior
knot is non-negative: `0 ≤ slack x (β − α) k`. The reason is that for a gap of zero mass and zero
mean the call and put curves coincide. -/
theorem slack_nonneg_of_cx {α β : Mass n} (hcx : cxBelow n x α β)
    (hmean : mean x α = mean x β) (k : Fin n) (hk : Interior k) :
    0 ≤ slack x (β - α) k := sorry

/-- A legitimate repair injects non-negative variance. On a chain whose links are all in
convex order with matched means, every summand of `injected` is non-negative,
so the injected variance of the whole chain is. -/
theorem injected_nonneg {n : ℕ} (x : Grid n) (hx : Sorted x) (m : ℕ) (ρ : ℕ → Mass n)
    (hcxs : ∀ p ∈ Finset.range m, cxBelow n x (ρ p) (ρ (p + 1)))
    (hmean : ∀ p ∈ Finset.range m, mean x (ρ p) = mean x (ρ (p + 1))) :
    0 ≤ injected x m ρ := sorry

/-- Spread converse direction. If the gap `β − α` is a non-negative combination of the
elementary spreads `bumpAt`, then `α ⪯𞁞ₓ β`: equal mass, equal mean, and dominance of every call
curve. -/
theorem cx_of_nonneg_coeffs (x : Grid n) (hx : Sorted x) (α β : Mass n) (θ : Fin n → ℝ)
    (hgap : ∀ i : Fin n, β i - α i = ∑ k : Fin n, θ k * bumpAt x k i)
    (hθ : ∀ k : Fin n, 0 ≤ θ k) : cxBelow n x α β := sorry

/-- On a chain whose consecutive marginals have equal mass and equal mean and whose links
are all in convex order, the injected variance vanishes exactly when the chain is constant. The leak at
that point is then the cost of the best single-measure (static) fit to the quoted chain. -/
theorem zeroqv_iff (x : Grid n) (hx : Sorted x) (m : ℕ) (ρ : ℕ → Mass n)
    (hmass : ∀ p ∈ Finset.range m, totalMass (ρ p) = totalMass (ρ (p + 1)))
    (hmean : ∀ p ∈ Finset.range m, mean x (ρ p) = mean x (ρ (p + 1)))
    (hcxs : ∀ p ∈ Finset.range m, ∀ k : Fin n, Interior k →
      0 ≤ put x (ρ (p + 1) - ρ p) (x k)) :
    injected x m ρ = 0 ↔ ∀ p ∈ Finset.range m, ρ p = ρ (p + 1) := sorry

end Mot.Chain
