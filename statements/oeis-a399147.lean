import Mathlib

/-!
# A399147: Number of distinct proper side-crossing points among regular polygons
# inscribed in a common circle and aligned by their side midpoints.

Source: https://oeis.org/A399147

State the problem EXACTLY as the source states it: same quantifiers, same ranges, no simplification.
Do not prove it here: the theorem body stays `sorry`. A person reviews the translation before merging.
-/

namespace OMA.S_oeis_a399147

abbrev E : Type := ℝ × ℝ

/-- The `j`-th vertex of the regular `n`-gon inscribed in the unit circle and aligned by its
side midpoints: vertices sit at angles `(2*j+1)*π/n`, so the midpoint of the side from
vertex `j` to vertex `j+1` lies on the ray of angle `2*π*(j+1)/n`. -/
noncomputable def vert (n : ℕ) (j : ℕ) : E :=
  (Real.cos ((2 * j + 1) * Real.pi / n), Real.sin ((2 * j + 1) * Real.pi / n))

/-- The side from vertex `j` to vertex `j+1` of the regular `n`-gon. -/
noncomputable def side (n : ℕ) (j : ℕ) : Set E :=
  segment ℝ (vert n j) (vert n ((j + 1) % n))

/-- A proper crossing: a point lying in the relative interiors of a side of `P_m` and a side
of `P_k`, where `P_m` and `P_k` are two distinct polygons. Intersections at polygon vertices
are not counted. -/
def properCrossing (m k j i : ℕ) (x : E) : Prop :=
  x ∈ openSegment ℝ (vert m j) (vert m ((j + 1) % m)) ∧ x ∈ openSegment ℝ (vert k i) (vert k ((i + 1) % k))

/-- The set of distinct proper side-crossing points among the boundaries of
`P_3, ..., P_n` (counted pairwise between distinct polygons, as in the entry). -/
noncomputable def crossingSet (n : ℕ) : Set E :=
  {x : E | ∃ m k : ℕ, 3 ≤ m ∧ m < k ∧ k ≤ n ∧
    ∃ j < m, ∃ i < k, properCrossing m k j i x}

/-- `a n` is the number of distinct proper side-crossing points among `P_3, ..., P_n`. -/
noncomputable def a (n : ℕ) : ℕ :=
  Nat.card {x : E // x ∈ crossingSet n}

/-- Conjecture from the entry (verified numerically for `n` up to 1000):
`a(n) = 2*Sum_{3 <= m < k <= n} (m - [val_2(m) = val_2(k)]*GCD(m,k))`. -/
theorem main : ∀ n : ℕ,
    a n = 2 * ∑ m ∈ Finset.Icc 3 (n - 1), ∑ k ∈ Finset.Icc (m + 1) n,
      (m - if padicValNat 2 m = padicValNat 2 k then Nat.gcd m k else 0) := by
  sorry

end OMA.S_oeis_a399147