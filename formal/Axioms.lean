import Mathlib
import Mot.Chain
import Mot.Pathwise

set_option maxHeartbeats 4000000

open Finset

namespace Mot.Axioms
open Mot
open Mot.Variance
open Mot.Chain

/-- The three-point grid `X = (0, 1, 3)` of item (d) of `prop:structure`. -/
noncomputable def g3 : Grid 3 := ![0, 1, 3]

theorem g3_sorted : Sorted g3 := sorry

/-- The interior atom `x₁ = 1` (the only one for a three-point grid). -/
def k1 : Fin 3 := ⟨1, by decide⟩

theorem k1_pos : 0 < k1.val := sorry
theorem k1_lt : k1.val + 1 < 3 := sorry
theorem k1_interior : Interior k1 := sorry

/-- `δ₁` on `g3`, normalised to unit mass (the plain draft used `(0,3,0)`). -/
noncomputable def delta3 : Mass 3 := ![0, 1, 0]

/-- `⅔δ₀ + ⅓δ₃` on `g3`, normalised to unit mass (the plain draft used `(2,0,1)`). -/
noncomputable def spread3 : Mass 3 := ![2 / 3, 0, 1 / 3]

theorem delta3_mass : totalMass delta3 = 1 := sorry
theorem spread3_mass : totalMass spread3 = 1 := sorry
theorem mean_delta3 : mean g3 delta3 = 1 := sorry
theorem mean_spread3 : mean g3 spread3 = 1 := sorry

/-- The two levels have the same mass and the same forward: the hypothesis of every
convex-order statement about this pair. -/
theorem mass_eq : totalMass delta3 = totalMass spread3 := sorry
theorem mean_eq : mean g3 delta3 = mean g3 spread3 := sorry

/-! # Call curves at the interior strike, and the direction of convex order -/

/-- The paper's call curve `C_μ(x₁) = put g3 μ (g3 1)` at both levels. -/
theorem put_delta_one : put g3 delta3 (g3 k1) = 0 := sorry
theorem put_spread_one : put g3 spread3 (g3 k1) = 2 / 3 := sorry

/-- The repository's put-shaped functional at the same strike. -/
theorem call_delta_one : call g3 delta3 (g3 k1) = 0 := sorry
theorem call_spread_one : call g3 spread3 (g3 k1) = 2 / 3 := sorry

/-- **Convex order holds in the consistent direction** `δ₁ ⪯cx ⅔δ₀ + ⅓δ₃`: by the finite
call-curve test `Mot.Order.call_test`. -/
theorem cx_delta_spread : cxBelow 3 g3 delta3 spread3 := sorry

/-- **Convex order fails in the reversed direction**, witnessed at the interior strike:
`C_{spread3}(x₁) − C_{delta3}(x₁) = 2/3 > 0` -/
theorem cx_gap_reversed : put g3 spread3 (g3 k1) - put g3 delta3 (g3 k1) = 2 / 3 := sorry

theorem not_cx_reversed : ¬ cxBelow 3 g3 spread3 delta3 := sorry

/-- The convex-order slack of the link. -/
theorem slack_link : slack g3 (spread3 - delta3) k1 = 2 / 3 := sorry

/-- Reversing the link makes the slack negative, so no martingale coupling runs the other way. -/
theorem slack_reversed : slack g3 (delta3 - spread3) k1 = -(2 / 3) := sorry

/-! # The martingale coupling witness -/

/-- The martingale coupling `δ₁ → ⅔δ₀ + ⅓δ₃`: mass `2/3` from `x₁` to `x₀` and `1/3` from
`x₁` to `x₂`, nothing elsewhere. -/
noncomputable def pF : Fin 3 → Fin 3 → ℝ := fun i j =>
  if i.val = 1 then (if j.val = 0 then 2 / 3 else if j.val = 2 then 1 / 3 else 0) else 0

theorem pF_rows (i : Fin 3) : ∑ j, pF i j = delta3 i := sorry
theorem pF_cols (j : Fin 3) : ∑ i, pF i j = spread3 j := sorry
theorem pF_martingale (i : Fin 3) : ∑ j, pF i j * g3 j = g3 i * ∑ j, pF i j := sorry
theorem pF_martingale' (i : Fin 3) : ∑ j, pF i j * g3 j = g3 i * delta3 i := sorry

/-! # Its quadratic variation is the injected variance of the link -/

/-- `E[(Y − X)²]` for the coupling `pF`. -/
theorem pF_qv : ∑ i : Fin 3, ∑ j : Fin 3, pF i j * (g3 j - g3 i)^2 = 2 := sorry

/-- `eq:qv`: the same number computed from the marginals alone — the coupling does not matter. -/
theorem pF_qv_of_marginals : ∑ i : Fin 3, ∑ j : Fin 3, pF i j * (g3 j - g3 i)^2
    = ∑ i : Fin 3, (g3 i)^2 * (spread3 i - delta3 i) := sorry

/-- The quantity injected by the single hinge of `g3`: `Q₁ = x₂ − x₀ = 3` (`thm:variance`). -/
theorem qAt_k1 : QAt g3 k1 = 3 := sorry

/-- `θ₁ · Q₁ = (2/3) · 3 = 2`, the injected variance of this link (`eq:varid`). -/
theorem theta_times_Q : slack g3 (spread3 - delta3) k1 * QAt g3 k1 = 2 := sorry

/-- The one-link chain `ρ 0 = δ₁`, `ρ 1 = ⅔δ₀ + ⅓δ₃`. -/
noncomputable def rhoLink : ℕ → Mass 3 := fun p => if p = 0 then delta3 else spread3

theorem rhoLink_zero : rhoLink 0 = delta3 := sorry
theorem rhoLink_one : rhoLink 1 = spread3 := sorry

/-- **The coupling's quadratic variation is the injected variance of the link**
(`def:injected`, `Mot.Chain.injected`): `E[(Y − X)²] = 𝒱(ρ) = Σ_k Q_k θ_k = 2`. -/
theorem qv_eq_injected : ∑ i : Fin 3, ∑ j : Fin 3, pF i j * (g3 j - g3 i)^2
    = injected g3 1 rhoLink := sorry

/-! # A reversed quote, priced exactly -/

noncomputable def rev : Dual.Chain 2 3 := ![spread3, delta3]

theorem rev_zero : rev 0 = spread3 := sorry
theorem rev_one : rev 1 = delta3 := sorry

theorem sum_fin3_eval (f : Fin 3 → ℝ) :
    ∑ i : Fin 3, f i = f 0 + f 1 + f 2 := sorry

theorem sum_fin2_eval (f : Fin 2 → ℝ) :
    ∑ t : Fin 2, f t = f 0 + f 1 := sorry

theorem delta3_0 : delta3 0 = (0 : ℝ) := sorry
theorem delta3_1 : delta3 1 = (1 : ℝ) := sorry
theorem delta3_2 : delta3 2 = (0 : ℝ) := sorry
theorem spread3_0 : spread3 0 = (2 / 3 : ℝ) := sorry
theorem spread3_1 : spread3 1 = (0 : ℝ) := sorry
theorem spread3_2 : spread3 2 = (1 / 3 : ℝ) := sorry

theorem fin3_cases (k : Fin 3) : k = 0 ∨ k = 1 ∨ k = 2 := sorry
theorem fin2_cases' (k : Fin 2) : k = 0 ∨ k = 1 := sorry

theorem g3_zero : g3 0 = (0 : ℝ) := sorry
theorem g3_one : g3 1 = (1 : ℝ) := sorry
theorem g3_two : g3 2 = (3 : ℝ) := sorry

theorem m3_zero : (![0, 3, 0] : Mass 3) 0 = (0 : ℝ) := sorry
theorem m3_one : (![0, 3, 0] : Mass 3) 1 = (3 : ℝ) := sorry
theorem m3_two : (![0, 3, 0] : Mass 3) 2 = (0 : ℝ) := sorry

/-- Only the interior knot carries weight, so the call curve of the potential below is
three times the hinge at x₁=1. -/
theorem call_PhiCert (p : ℝ) : Mot.call g3 (![0, 3, 0] : Mass 3) p = 3 * max (p - 1) 0 := sorry

/-- The potential Φ(y) = 1 - 2y + 3(y-1)⁺: affine part 1 - 2y plus three calls
struck at the interior knot. Its values on the grid are 1, -1, 1. -/
noncomputable def PhiCert : Dual.Potential 3 g3 where
  a := 1
  b := -2
  c := ![0, 3, 0]
  cNonneg := sorry
  cKnots := sorry

theorem PhiCert_a : PhiCert.a = (1 : ℝ) := sorry
theorem PhiCert_b : PhiCert.b = (-2 : ℝ) := sorry
theorem PhiCert_c : PhiCert.c = (![0, 3, 0] : Mass 3) := sorry

theorem eval_PhiCert_zero : PhiCert.eval (g3 0) = (1 : ℝ) := sorry
theorem eval_PhiCert_one : PhiCert.eval (g3 1) = (-1 : ℝ) := sorry
theorem eval_PhiCert_two : PhiCert.eval (g3 2) = (1 : ℝ) := sorry

/-- The two link endpoints of the single link of a two-level tree. -/
@[simp] theorem link0_lower : (Pathwise.link0 : Dual.Link 2).lower = (0 : Fin 2) := sorry

@[simp] theorem link0_upper : (Pathwise.link0 : Dual.Link 2).upper = (1 : Fin 2) := sorry

/-- At level $0$ only the outgoing link is charged, so the potential term is
-Φ(xᵢ); at level 1 it is +Φ(xᵢ). -/
theorem potAt_rev_zero (i : Fin 3) :
    Dual.potAt 2 3 g3 (fun _ => PhiCert) 0 i =
      if i.val = 1 then (1 : ℝ) else (-1 : ℝ) := sorry

theorem potAt_rev_one (i : Fin 3) :
    Dual.potAt 2 3 g3 (fun _ => PhiCert) 1 i =
      if i.val = 1 then (-1 : ℝ) else (1 : ℝ) := sorry

/-- The certificate for the reversed profile -/
noncomputable def Dcert : Dual.DualPoint 2 3 g3 where
  w := fun t i =>
    if t.val = 0 then
      (if i.val = 1 then (-1 : ℝ) else (1 : ℝ))
    else
      (if i.val = 1 then (1 : ℝ) else (-1 : ℝ))
  phi := fun _ => PhiCert
  hbox := sorry
  hwit := sorry

@[simp] theorem Dcert_w_00 : Dcert.w 0 0 = (1 : ℝ) := sorry
@[simp] theorem Dcert_w_01 : Dcert.w 0 1 = (-1 : ℝ) := sorry
@[simp] theorem Dcert_w_02 : Dcert.w 0 2 = (1 : ℝ) := sorry
@[simp] theorem Dcert_w_10 : Dcert.w 1 0 = (-1 : ℝ) := sorry
@[simp] theorem Dcert_w_11 : Dcert.w 1 1 = (1 : ℝ) := sorry
@[simp] theorem Dcert_w_12 : Dcert.w 1 2 = (-1 : ℝ) := sorry

theorem dval_rev : Dual.dualValue 2 3 g3 rev Dcert = (2 : ℝ) := sorry

theorem const_delta_feasible : Dual.RepairFeasible 2 3 g3 (fun _ => delta3) := sorry

/-- The cost of that chain -/
theorem tv_rev_const : (∑ t, Mot.tv ((fun _ => (delta3 : Mass 3)) t) (rev t)) = (2 : ℝ) := sorry

/-- Weak duality turns the certificate into a lower bound on the cost of every admissible
repair, hence on the infimum. -/
theorem leak_rev_ge_two : (2 : ℝ) ≤ Dual.leak 2 3 g3 rev := sorry

/-- ... and the constant point-mass repair is admissible, so the bound cannot be improved. -/
theorem leak_rev_le_two : Dual.leak 2 3 g3 rev ≤ (2 : ℝ) := sorry

/-- A quoted mean-preserving spread
followed by a point mass costs exactly two to repair, and the dual certificate attains
the same number. -/
theorem leak_rev : Dual.leak 2 3 g3 rev = (2 : ℝ) := sorry

end Mot.Axioms
