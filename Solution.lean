module

public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Algebra.Order.Floor.Semiring
public import Mathlib.Data.Finset.Card
import ThreeColorDiagonalRamseyImpl.ThreeColorDiagonalRamsey.Main

@[expose] public section

set_option autoImplicit false

namespace ThreeColorDiagonalRamsey

/-- Eventual exponential upper bound `R(k, k, k) ≤ ⌊(118 / 5) ^ k⌋` (`118 / 5 = 23.6`) for
three-color diagonal Ramsey numbers. -/
theorem three_color_diagonal_ramsey :
    ∃ K : ℕ, ∀ k n : ℕ, K ≤ k → ⌊(118 / 5 : ℝ) ^ k⌋₊ ≤ n →
      ∀ c : Fin n → Fin n → Fin 3, (∀ u v : Fin n, c u v = c v u) →
        ∃ col : Fin 3, ∃ S : Finset (Fin n), S.card = k ∧
          ∀ u ∈ S, ∀ v ∈ S, u ≠ v → c u v = col := by
  obtain ⟨K, hK⟩ :=
    ThreeColorDiagonalRamseyImpl.ThreeColorDiagonalRamsey.three_color_diagonal_ramsey
  refine ⟨K, fun k n hk hn => hK k n hk ?_⟩
  have hlt : (118 / 5 : ℝ) ^ k < (⌊(118 / 5 : ℝ) ^ k⌋₊ : ℝ) + 1 :=
    Nat.lt_floor_add_one _
  have hle : (⌊(118 / 5 : ℝ) ^ k⌋₊ : ℝ) + 1 ≤ (n : ℝ) + 1 :=
    add_le_add (Nat.cast_le.mpr hn) le_rfl
  exact lt_of_lt_of_le hlt hle

end ThreeColorDiagonalRamsey
