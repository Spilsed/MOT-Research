import Mathlib
import Mot.Basic
import Mot.Order

namespace Mot.Variance

open BigOperators Finset

/-- Plain arithmetic helper: `omega` cannot see through `Fin` atoms, so the predecessor
witness is proved for bare naturals. -/
private theorem sub_one_lt {m n : ℕ} (hm : 0 < m) (hn : m < n) : m - 1 < n := sorry

/-- The predecessor atom of an interior index. -/
def prev (n : ℕ) (k : Fin n) (hk₀ : 0 < k.val) : Fin n :=
  ⟨k.val - 1, sub_one_lt hk₀ k.isLt⟩

/-- The successor atom of an interior index. -/
def next (n : ℕ) (k : Fin n) (hk₁ : k.val + 1 < n) : Fin n := ⟨k.val + 1, hk₁⟩

@[simp] theorem prev_val (n : ℕ) (k : Fin n) (hk₀ : 0 < k.val) : (prev n k hk₀).val = k.val - 1 := sorry

@[simp] theorem next_val (n : ℕ) (k : Fin n) (hk₁ : k.val + 1 < n) : (next n k hk₁).val = k.val + 1 := sorry

theorem prev_lt (n : ℕ) (k : Fin n) (hk₀ : 0 < k.val) : prev n k hk₀ < k := sorry

theorem lt_next (n : ℕ) (k : Fin n) (hk₁ : k.val + 1 < n) : k < next n k hk₁ := sorry

theorem prev_lt_next (n : ℕ) (k : Fin n) (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) :
    prev n k hk₀ < next n k hk₁ := sorry

/-- The bump at an interior atom of a strictly increasing grid. Off the three atoms `x_{k−1}, x_k, x_{k+1}` it is zero. -/
noncomputable def bump (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) : Mass n :=
  fun i =>
    if i.val + 1 = k.val then 1 / (x k - x i)
    else if i.val = k.val then -(1 / (x k - x (prev n k hk₀)) + 1 / (x (next n k hk₁) - x k))
    else if k.val + 1 = i.val then 1 / (x i - x k)
    else 0

theorem bump_prev (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) :
    bump x hk₀ hk₁ (prev n k hk₀) = 1 / (x k - x (prev n k hk₀)) := sorry

theorem bump_mid (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) :
    bump x hk₀ hk₁ k = -(1 / (x k - x (prev n k hk₀)) + 1 / (x (next n k hk₁) - x k)) := sorry

theorem bump_next (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) :
    bump x hk₀ hk₁ (next n k hk₁) = 1 / (x (next n k hk₁) - x k) := sorry

theorem bump_off (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) {i : Fin n}
    (h1 : i ≠ prev n k hk₀) (h2 : i ≠ k) (h3 : i ≠ next n k hk₁) : bump x hk₀ hk₁ i = 0 := sorry

/-- **The bump is supported on three consecutive atoms**, pointwise: pairing it
with a test function `f` at the index `i` selects one of the three coefficients of eq:bump and
vanishes off `{x_{k−1}, x_k, x_{k+1}}`.  This is the support decomposition behind `sum_bump`. -/
theorem bump_support_ite (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n)
    (f : Fin n → ℝ) (i : Fin n) :
    f i * bump x hk₀ hk₁ i
      = (if i = prev n k hk₀ then f (prev n k hk₀) / (x k - x (prev n k hk₀)) else 0)
        + (if i = k then f k * -(1 / (x k - x (prev n k hk₀))
            + 1 / (x (next n k hk₁) - x k)) else 0)
        + (if i = next n k hk₁ then f (next n k hk₁) / (x (next n k hk₁) - x k) else 0) := sorry

/-- **Pairing the bump with a test function**: the bump at the interior
atom k is the three-atom signed measure eq:bump, so for every `f : Fin n → ℝ`
`Σ_i f i · bump⁽ᵏ⁾(x_i)` is the three-term expression below.  Every moment identity in this
section is an instance (`f = 1` for the mass, `f = x` for the mean, `f = x²` for `Q_k`,
`f i = (x_i − x_j)⁺` for the call curve). -/
theorem sum_bump (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n)
    (f : Fin n → ℝ) :
    ∑ i, f i * bump x hk₀ hk₁ i
      = f (prev n k hk₀) / (x k - x (prev n k hk₀))
        + f k * -(1 / (x k - x (prev n k hk₀)) + 1 / (x (next n k hk₁) - x k))
        + f (next n k hk₁) / (x (next n k hk₁) - x k) := sorry

/-- The two gap denominators of a strictly increasing grid are nonzero. -/
private theorem gap_ne (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n)
    (hx : Sorted x) : x k - x (prev n k hk₀) ≠ 0 ∧ x (next n k hk₁) - x k ≠ 0 := sorry

/-- **The bump has total mass zero**: `Σ_x bump⁽ᵏ⁾(x) = 1/h_{k−1}
− (1/h_{k−1} + 1/h_k) + 1/h_k = 0`. -/
theorem bump_totalMass (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n)
    (hx : Sorted x) : totalMass (bump x hk₀ hk₁) = 0 := sorry

/-- **The bump preserves the mean**: `Σ_x x · bump⁽ᵏ⁾(x) = 0`, i.e.
`x_k` is the weighted average of its two neighbours. -/
theorem bump_mean (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n)
    (hx : Sorted x) : mean x (bump x hk₀ hk₁) = 0 := sorry

/-- **The quantity injected by the bump at k**:
`Q_k = Σ_x x² · bump⁽ᵏ⁾(x)`, the quadratic variation a unit of spreading at knot k costs. -/
noncomputable def Q (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) : ℝ :=
  ∑ i, (x i)^2 * bump x hk₀ hk₁ i

/-- **thm:variance**: the injected quantity of the bump at k is the width of the two adjacent
gaps, `Q_k = h_{k−1} + h_k = x_{k+1} − x_{k−1}`. -/
theorem Q_eq_gap (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n)
    (hx : Sorted x) : Q x hk₀ hk₁ = x (next n k hk₁) - x (prev n k hk₀) := sorry

/-- `Q_k > 0`: every hinge injects strictly positive variance, which is why a
negative convex-order slack certifies that no martingale coupling exists. -/
theorem Q_pos (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n)
    (hx : Sorted x) : 0 < Q x hk₀ hk₁ := sorry

/-- **The bumps are the coordinate vectors of the call curve**:
`C_{bump⁽ᵏ⁾}(x_j) = δ_{kj}`.  With this repository's conventions the paper's call curve is
`Mot.put x μ (x j)` (`Mot.call` is the put-shaped functional), so this reads
`put x (bump x ·· ) (x j) = if j = k then 1 else 0`: the bumps are dual to the interior-atom
call-curve coordinates used by `Mot.Order.call_test`. -/
theorem bump_curve (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n)
    (hx : Sorted x) (j : Fin n) : put x (bump x hk₀ hk₁) (x j) = if j = k then 1 else 0 := sorry

/-- **eq:qv**: the quadratic variation injected by a martingale
coupling depends only on the two marginals, not on the coupling.  `q i j` is the mass sent from
atom `i` to atom `j`; `hrow`/`hcol` say its marginals are `α`/`β` and `hmg` is the martingale
condition (the conditional mean of the destination is the source). -/
theorem qv_of_martingale (x : Grid n) (α β : Mass n) (q : Fin n → Fin n → ℝ)
    (hrow : ∀ i, ∑ j, q i j = α i)
    (hcol : ∀ j, ∑ i, q i j = β j)
    (hmg : ∀ i, ∑ j, q i j * x j = x i * α i) :
    ∑ i, ∑ j, q i j * (x j - x i)^2 = ∑ i, (x i)^2 * (β i - α i) := sorry

/-- An index that is neither the first nor the last atom. -/
def Interior (k : Fin n) : Prop := 0 < k.val ∧ k.val + 1 < n

instance (k : Fin n) : Decidable (Interior k) :=
  inferInstanceAs (Decidable (0 < k.val ∧ k.val + 1 < n))

theorem eq_zero_of_curve (x : Grid n) (hx : Sorted x) (d : Mass n)
    (hm : totalMass d = 0) (hf : mean x d = 0)
    (hc : ∀ k : Fin n, Interior k → put x d (x k) = 0) : d = 0 := sorry

theorem eq_of_eq_curve (x : Grid n) (hx : Sorted x) (ρ σ : Mass n)
    (hm : totalMass ρ = totalMass σ) (hf : mean x ρ = mean x σ)
    (hc : ∀ k : Fin n, Interior k → put x ρ (x k) = put x σ (x k)) : ρ = σ := sorry

/-- `bumpAt x k` is the interior bump at atom `k`, and `0` when `k` is an endpoint, so that a
combination of bumps can be summed over all of `Fin n`. -/
noncomputable def bumpAt (x : Grid n) (k : Fin n) : Mass n :=
  if h : Interior k then bump x h.1 h.2 else 0

theorem bumpAt_eq (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) :
    bumpAt x k = bump x hk₀ hk₁ := sorry

theorem bumpAt_of_not_interior (x : Grid n) {k : Fin n} (hk : ¬ Interior k) : bumpAt x k = 0 := sorry

theorem sum_bumpAt (x : Grid n) (hx : Sorted x) (k : Fin n) : ∑ i, bumpAt x k i = 0 := sorry

theorem mean_bumpAt (x : Grid n) (hx : Sorted x) (k : Fin n) :
    ∑ i, x i * bumpAt x k i = 0 := sorry

theorem sum_max_bumpAt (x : Grid n) (hx : Sorted x) {k j : Fin n} (hk : Interior k) :
    ∑ i, max (x i - x j) 0 * bumpAt x k i = if j = k then (1 : ℝ) else 0 := sorry

theorem sum_max_bumpAt_of_not_interior (x : Grid n) {k j : Fin n}
    (hk : ¬ Interior k) : ∑ i, max (x i - x j) 0 * bumpAt x k i = 0 := sorry

/-- `QAt x k` is the injected quantity of the bump at `k`, zero at the endpoints. -/
noncomputable def QAt (x : Grid n) (k : Fin n) : ℝ := ∑ i, (x i)^2 * bumpAt x k i

theorem QAt_eq (x : Grid n) {k : Fin n} (hk₀ : 0 < k.val) (hk₁ : k.val + 1 < n) :
    QAt x k = Q x hk₀ hk₁ := sorry

/-- **The convex-order slack** `θ_k` of a signed measure `δ`: the gap between the two put-curves
at the interior atom `x k` (zero at the endpoints). -/
noncomputable def slack (x : Grid n) (δ : Mass n) : Fin n → ℝ :=
  fun k => if _h : Interior k then put x δ (x k) else 0

theorem slack_of_interior (x : Grid n) (δ : Mass n) {k : Fin n} (hk : Interior k) :
    slack x δ k = put x δ (x k) := sorry

theorem slack_of_not_interior (x : Grid n) (δ : Mass n) {k : Fin n} (hk : ¬ Interior k) :
    slack x δ k = 0 := sorry

/-- Let `x` be a strictly increasing grid and let `α, β` have the
same total mass and the same `x`-mean. Then the difference `β − α` is the linear combination of
the interior bumps whose coefficients are the convex-order slacks
`θ k = put x (β − α) (x k)`:
`β i − α i = Σ_k θ k • bumpAt x k i`. The coefficients vanish at the two endpoints, and the
representation is unique (`eq_of_eq_curve`). Proved for every `n`. -/
theorem eq_decomp (x : Grid n) (hx : Sorted x) (α β : Mass n)
    (hmass : totalMass α = totalMass β) (hmean : mean x α = mean x β) :
    ∀ i : Fin n, β i - α i = ∑ k : Fin n, slack x (β - α) k * bumpAt x k i := sorry

/-- With the hypotheses of `eq_decomp`, the second-moment gap is the
slack-weighted sum of the injected quantities:
`Σ_i (x i)² (β i − α i) = Σ_k θ k • QAt x k`. For interior `k`, `QAt x k = Q x hk₀ hk₁`
(`QAt_eq`), the quantity of `thm:variance`. -/
theorem variance_identity (x : Grid n) (hx : Sorted x) (α β : Mass n)
    (hmass : totalMass α = totalMass β) (hmean : mean x α = mean x β) :
    ∑ i, (x i)^2 * (β i - α i) = ∑ k : Fin n, slack x (β - α) k * QAt x k := sorry

end Mot.Variance
