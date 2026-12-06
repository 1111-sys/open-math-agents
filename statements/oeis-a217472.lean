import Mathlib

/-!
# A217472: Coefficient table for polynomials used for the formula of partial sums of odd
# powers of even-indexed Fibonacci numbers.

Source: https://oeis.org/A217472 (conjecture: https://oeis.org/A217475, eq. 2.7)

State the problem EXACTLY as the source states it: same quantifiers, same ranges, no simplification.
Do not prove it here: the theorem body stays `sorry`. A person reviews the translation before merging.
-/

namespace OMA.S_oeis_a217472

open scoped BigOperators
open Polynomial

/-- The Lucas numbers: `L 0 = 2`, `L 1 = 1`, `L (n+2) = L (n+1) + L n` (A000032). -/
def lucas : ℕ → ℕ
  | 0 => 2
  | 1 => 1
  | n + 2 => lucas (n + 1) + lucas n

/-- Melham's conjecture (OEIS A217475, eq. 2.7). A217475 writes the left factor as a sum
of Lucas numbers, while A217472 (same author) defines `pL(m)` as the *product*
`∏_{i=0}^{m} L(2i+1)`; this statement follows A217472's product form, as used in the
Ozeki-Prodinger formula quoted there. The conjecture: for every `m ≥ 1` there is an
integer polynomial `P` of degree `2*m-1` in `x = F(2n+1)` such that for all `n ≥ 0`,
`pL(m) * Σ_{k=0}^{n} F(2k)^(2m+1) = (F(2n+1) - 1)^2 * P(F(2n+1))`. -/
theorem main : ∀ m : ℕ, 1 ≤ m → ∃ P : ℤ[X], P.natDegree = 2 * m - 1 ∧ ∀ n : ℕ,
    (∏ i ∈ Finset.range (m + 1), (lucas (2 * i + 1) : ℤ)) *
        (∑ k ∈ Finset.range (n + 1), (Nat.fib (2 * k) : ℤ) ^ (2 * m + 1)) =
      ((Nat.fib (2 * n + 1) : ℤ) - 1) ^ 2 * P.eval (Nat.fib (2 * n + 1) : ℤ) := by
  sorry

end OMA.S_oeis_a217472