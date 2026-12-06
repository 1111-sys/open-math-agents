import Mathlib

/-!
# A189027: There appear to be at least n primes in the range (x-2*sqrt(x), x] for all x >= a(n).

Source: https://oeis.org/A189027

State the problem EXACTLY as the source states it: same quantifiers, same ranges, no simplification.
Do not prove it here: the theorem body stays `sorry`. A person reviews the translation before merging.
-/

namespace OMA.S_oeis_a189027

/-- The primes `p` with `x - 2*sqrt x < p ≤ x`. -/
noncomputable def primesIn (x : ℕ) : Finset ℕ :=
  (Finset.Icc 1 x).filter (fun p => p.Prime ∧ (x : ℝ) - 2 * Real.sqrt (x : ℝ) < (p : ℝ))

/-- Conjecture from the entry: for every `n` there is an `m` (the term `a(n)`) such that
for all `x ≥ m` the range `(x-2*sqrt(x), x]` contains at least `n` primes. -/
theorem main : ∀ n : ℕ, ∃ m : ℕ, ∀ x : ℕ, m ≤ x → n ≤ (primesIn x).card := by
  sorry

end OMA.S_oeis_a189027