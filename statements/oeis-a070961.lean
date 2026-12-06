import Mathlib
import Mathlib.NumberTheory.ArithmeticFunction.Misc

/-!
# A070961: a(n) = Card{ k<=n | bigomega(k) != bigomega(n) }.

Source: https://oeis.org/A070961

State the problem EXACTLY as the source states it: same quantifiers, same ranges, no simplification.
Do not prove it here: the theorem body stays `sorry`. A person reviews the translation before merging.
-/

namespace OMA.S_oeis_a070961

/-- `Ω n` is the number of prime factors of `n` counted with multiplicity (bigomega). -/
abbrev OmegaCount (n : ℕ) : ℕ := ArithmeticFunction.cardFactors n

/-- `a n` is the number of positive integers `k ≤ n` whose bigomega differs from that of `n`. -/
noncomputable def a (n : ℕ) : ℕ :=
  ((Finset.Icc 1 n).filter (fun k => OmegaCount k ≠ OmegaCount n)).card

/-- Conjecture from the entry: the upper limit of `a n / n` is `1`, and the lower limit lies
in `[7/10, 4/5)` (the entry writes it as `0,7....`). -/
theorem main :
    Filter.atTop.limsup (fun n : ℕ => (a n : ℝ) / n) = 1 ∧
    (7 / 10 : ℝ) ≤ Filter.atTop.liminf (fun n : ℕ => (a n : ℝ) / n) ∧
    Filter.atTop.liminf (fun n : ℕ => (a n : ℝ) / n) < (4 / 5 : ℝ) := by
  sorry

end OMA.S_oeis_a070961