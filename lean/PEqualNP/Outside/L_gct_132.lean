import PEqualNP.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

open Polynomial in
theorem PEqualNP.Outside.L_gct_132 : (∏ j ∈ Finset.range 6, (Polynomial.X - Polynomial.C ((j : ℤ) + 1))) ∣ ((360 - 342 * Polynomial.X + 42 * Polynomial.X ^ 3 : Polynomial ℤ) ^ 2 - (119 * Polynomial.X ^ 2 - 60 * Polynomial.X ^ 3 + Polynomial.X ^ 4) ^ 2) ∧ ((360 - 342 * Polynomial.X + 42 * Polynomial.X ^ 3 : Polynomial ℤ) ^ 2 - (119 * Polynomial.X ^ 2 - 60 * Polynomial.X ^ 3 + Polynomial.X ^ 4) ^ 2) ≠ 0 := by
  constructor
  · refine ⟨-X ^ 2 + 99 * X + 180, ?_⟩
    norm_num [Finset.prod_range_succ, Polynomial.C_add]
    ring
  · intro h
    have hz := congrArg (Polynomial.eval (0 : ℤ)) h
    norm_num at hz
