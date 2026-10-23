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
