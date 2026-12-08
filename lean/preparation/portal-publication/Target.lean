import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Finset.NatDivisors
import Mathlib.Data.Nat.Totient
import Mathlib.NumberTheory.ArithmeticFunction.Misc
import Mathlib.Order.Interval.Finset.Basic

open scoped BigOperators

/-- The divisor-weighted logarithmic sum in equation (6). -/
noncomputable def zelinskyZhangKL (n : ℕ) : ℝ :=
  ∑ d ∈ n.divisors, (d : ℝ) * Real.log ((d : ℝ) / (2 * (Nat.totient d : ℝ)))

/-- Definition 1, with strict negativity on every positive proper divisor. -/
def zelinskyZhangKLPrimitive (n : ℕ) : Prop :=
  0 ≤ zelinskyZhangKL n ∧ ∀ d ∈ n.divisors, d < n → zelinskyZhangKL d < 0

/-- Zelinsky–Zhang Conjecture 15. -/
def wishpool_target_prop : Prop :=
  Set.Infinite {n : ℕ | 0 < n ∧ ArithmeticFunction.sigma 1 n < 2 * n ∧
    zelinskyZhangKLPrimitive n}
