import Mathlib.LinearAlgebra.AffineSpace.FiniteDimensional
import Mathlib.Data.Set.Card
import Mathlib.Basic.Real.Basic

def wishpool_target_prop : Prop :=
  ∃ c : ℝ, ∀ P : Finset (ℝ × ℝ), ¬ Collinear ℝ (P : Set (ℝ × ℝ)) →
    ∃ p ∈ P, (P.card : ℝ) / 2 - c ≤
      (({L : AffineSubspace ℝ (ℝ × ℝ) |
        ∃ q ∈ P, q ≠ p ∧ L = affineSpan ℝ ({p, q} : Set (ℝ × ℝ))}).ncard : ℝ)
