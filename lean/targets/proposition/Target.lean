import Mathlib

def wishpool_target_prop : Prop :=
  ∀ t : ℤ, (∀ a : ℤ, a ^ 2 ≠ t) →
    ∃ k l : ℕ, 0 < k ∧ 0 < l ∧
      ∀ q : ℚ, 0 < q →
        ∃ m n : ℕ, 0 < m ∧ 0 < n ∧ 0 < (m : ℤ) ^ 2 - t ∧
          q = (Nat.totient (k * Int.toNat ((m : ℤ) ^ 2 - t)) : ℚ) /
              (Nat.totient (l * n ^ 2) : ℚ)
