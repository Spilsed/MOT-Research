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
