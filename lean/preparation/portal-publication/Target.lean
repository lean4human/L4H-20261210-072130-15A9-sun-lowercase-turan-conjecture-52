import Mathlib

noncomputable def sunConjecture52G (x : ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => (x + 1) / 2
  | n + 2 =>
      ((2 * (n + 1) * (n + 2) + (x + 1) / 2) * sunConjecture52G x (n + 1) -
        (n + 1) ^ 2 * sunConjecture52G x n) / (n + 2) ^ 2

noncomputable def sunConjecture52V (x : ℝ) : ℕ → ℝ
  | 0 => 1
  | 1 => x
  | n + 2 =>
      ((2 * (n + 1) + 1) * ((n + 1) * (n + 2) + x) * sunConjecture52V x (n + 1) -
        (n + 1) ^ 3 * sunConjecture52V x n) / (n + 2) ^ 3

def wishpool_target_prop : Prop :=
  (∀ (n : ℕ), 1 ≤ n → ∀ x : ℝ, x ≤ -1 →
    sunConjecture52G x n ^ 2 > sunConjecture52G x (n - 1) * sunConjecture52G x (n + 1)) ∧
  (∀ (n : ℕ), 1 ≤ n → ∀ x : ℝ, x ≤ -(1 / 8 : ℝ) →
    sunConjecture52V x n ^ 2 > sunConjecture52V x (n + 1) * sunConjecture52V x (n - 1))
