import Mathlib

def wishpool_target_prop : Prop :=
  let exceptionalPrimes : Finset ℕ := {5, 7, 13}
  let todaPrimes (n : ℕ) : Finset ℕ :=
    (Finset.range (4 * n + 2)).filter fun p =>
      p.Prime ∧ Odd p ∧ p - 1 ∣ 4 * n ∧ Nat.Coprime p (4 * n / (p - 1))
  ∀ n : ℕ, 0 < n → Odd n → Squarefree n → 3 ∣ n →
    (∃ p : ℕ, p ∈ exceptionalPrimes ∧ p ∣ n ∧
      (∀ r : ℕ, r ∈ exceptionalPrimes → r ≠ p → ¬ (r ∣ n)) ∧
      (∃ q : ℕ, q ∈ todaPrimes (3 * p) ∧ q ∉ exceptionalPrimes ∧ ¬ (q ∣ n))) →
    4 ≤ (todaPrimes n).card
