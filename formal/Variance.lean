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

end Mot.Variance
