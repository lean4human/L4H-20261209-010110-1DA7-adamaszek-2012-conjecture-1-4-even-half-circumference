import Mathlib.Data.Finset.Powerset
import Mathlib.RingTheory.PowerSeries.Basic

open scoped BigOperators

/-- Adjacency in the Cartesian product of a path and a cyclic column graph. -/
def AdamaszekConjecture14.cylinderAdjacent {m c : ℕ}
    (v w : Fin m × Fin c) : Prop :=
  (v.2 = w.2 ∧ (v.1.val + 1 = w.1.val ∨ w.1.val + 1 = v.1.val)) ∨
    (v.1 = w.1 ∧ ((v.2.val + 1) % c = w.2.val ∨ (w.2.val + 1) % c = v.2.val))

/-- The signed sum over the independent vertex sets, including the empty set. -/
noncomputable def AdamaszekConjecture14.wittenIndex (m c : ℕ) : ℤ := by
  classical
  let vertices : Finset (Fin m × Fin c) := Finset.univ
  let independentSets := vertices.powerset.filter fun s =>
    ∀ v ∈ s, ∀ w ∈ s, ¬ AdamaszekConjecture14.cylinderAdjacent v w
  exact ∑ s ∈ independentSets, (-1 : ℤ) ^ s.card

noncomputable def AdamaszekConjecture14.generatingSeries (c : ℕ) : PowerSeries ℤ :=
  PowerSeries.mk fun m => AdamaszekConjecture14.wittenIndex m c

/-- For circumference `4 * n`, index the factors of Theorem 7.6 by `i = j + 1`. -/
noncomputable def AdamaszekConjecture14.denominator (n : ℕ) : Polynomial ℤ :=
  (1 - Polynomial.X ^ 2) *
    ∏ j ∈ Finset.range n, (1 - Polynomial.X ^ (2 * (4 * n - 3 * (j + 1))))

/-- Adamaszek, Conjecture 1.4, the `f_(4n)` identity. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, ∃ h : Polynomial ℤ,
    (AdamaszekConjecture14.denominator n : PowerSeries ℤ) *
      AdamaszekConjecture14.generatingSeries (4 * n) = (h : PowerSeries ℤ)
