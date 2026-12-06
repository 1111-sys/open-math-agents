import Mathlib

/-!
# A121069: Conjectured sequence for jumping champions greater than 1 (most common prime
# gaps up to x, for some x).

Source: https://oeis.org/A121069

State the problem EXACTLY as the source states it: same quantifiers, same ranges, no simplification.
Do not prove it here: the theorem body stays `sorry`. A person reviews the translation before merging.
-/

namespace OMA.S_oeis_a121069

open scoped BigOperators

/-- The least prime strictly greater than `p`. -/
noncomputable def nextPrimeAfter (p : ℕ) : ℕ := Nat.find (Nat.exists_infinite_primes (p + 1))

/-- The prime gap following `p`. -/
noncomputable def gapOf (p : ℕ) : ℕ := nextPrimeAfter p - p

/-- The number of pairs `(p, q)` of consecutive primes with `q ≤ x` and gap `g`. -/
noncomputable def gapCount (x g : ℕ) : ℕ :=
  ((Finset.Icc 2 x).filter (fun p => p.Prime ∧ nextPrimeAfter p ≤ x ∧ gapOf p = g)).card

/-- `g` is a jumping champion: for some `x`, `g` is a most common prime gap (among gaps
greater than 1) up to `x`. -/
noncomputable def IsChampion (g : ℕ) : Prop :=
  ∃ x : ℕ, ∀ g' : ℕ, 1 < g' → gapCount x g' ≤ gapCount x g

/-- The primorials: product of the first `n` primes (A002110). -/
noncomputable def primorial (n : ℕ) : ℕ := ∏ i ∈ Finset.range n, Nat.nth Nat.Prime i

/-- Conjecture from the entry: the jumping champions greater than 1 are exactly `4` and
the primorials. -/
theorem main : ∀ g : ℕ, 1 < g → IsChampion g ↔ g = 4 ∨ ∃ n : ℕ, g = primorial n := by
  sorry

end OMA.S_oeis_a121069