import Mathlib
import Mot.Basic

open BigOperators Finset

namespace Mot.Order

variable {n : ℕ} {x : Grid n}

/-- **Below every atom** the curve vanishes: if `q ≤ x i` for all `i` then
`call x μ q = 0` (no atom is in the money).  -/
theorem call_of_below_all (q : ℝ) (μ : Mass n) (hq : ∀ i : Fin n, q ≤ x i) :
    call x μ q = 0 := sorry

/-- **Above every atom** the same affine formula holds: if `x i ≤ q` for all `i`
then `call x μ q = q · totalMass μ − mean x μ`. -/
theorem call_of_above_all (q : ℝ) (μ : Mass n) (hq : ∀ i : Fin n, x i ≤ q) :
    call x μ q = q * totalMass μ - mean x μ := sorry

/-- **Slope of a curve between consecutive atoms** (the local step of
`lem:calltest`).  Between consecutive grid points `x j` and `x (j+1)` the curve
of `μ` is affine with slope `Σ_{i ≤ j} μ i`, the mass accumulated at or below
the left endpoint: `call x μ p = call x μ (x j) + (p − x j) · Σ_{i ≤ j} μ i`. -/
theorem call_slope (hx : Sorted x) {j : Fin n} (hj : j.val + 1 < n) {p : ℝ}
    (hp : x j ≤ p) (hp' : p ≤ x ⟨j.val + 1, hj⟩) (μ : Mass n) :
    call x μ p = call x μ (x j) + (p - x j) * ∑ i ∈ Finset.univ.filter (fun i => i ≤ j), μ i := sorry

/-- For measures `ρ, σ` on a finite ordered grid with equal total mass and equal mean,
convex order is equivalent to the curve inequality at the interior atoms only
(the indices that are neither cheapest nor dearest).  Rigorously:

`cxBelow n x ρ σ ↔ ∀ k, k.val ≠ 0 ∧ k.val + 1 ≠ n → call x ρ (x k) ≤ call x σ (x k)`.

The endpoint values coincide (`call_of_below_all`, `call_of_above_all`), and
between consecutive atoms the difference of curves is affine with a slope that
does not depend on the strike, so its maximum on each interval is attained at an
atom. -/
theorem call_test (hx : Sorted x) (ρ σ : Mass n)
    (hm : totalMass ρ = totalMass σ) (hf : mean x ρ = mean x σ) :
    cxBelow n x ρ σ ↔ ∀ k : Fin n, k.val ≠ 0 ∧ k.val + 1 ≠ n →
      call x ρ (x k) ≤ call x σ (x k) := sorry
end Mot.Order
