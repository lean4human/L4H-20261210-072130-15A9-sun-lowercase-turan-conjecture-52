-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Sun.GStrict
import D5.S1.Recurrence.Sun.VStrict

open D5.S1.Recurrence.Sun

theorem wishpool_solution : wishpool_target_prop := by
  have hg (x : ℝ) (n : ℕ) : sunConjecture52G x n = Sequences.g x n := by
    induction n using Nat.twoStepInduction with
    | zero => simp only [sunConjecture52G, Sequences.g]
    | one => simp only [sunConjecture52G, Sequences.g]
    | more n ih0 ih1 =>
        simp only [sunConjecture52G, Sequences.g, ih0, ih1]
  have hv (x : ℝ) (n : ℕ) : sunConjecture52V x n = Sequences.v x n := by
    induction n using Nat.twoStepInduction with
    | zero => simp only [sunConjecture52V, Sequences.v]
    | one => simp only [sunConjecture52V, Sequences.v]
    | more n ih0 ih1 =>
        simp only [sunConjecture52V, Sequences.v, ih0, ih1]
  constructor
  · intro n hn x hx
    rw [hg x n, hg x (n - 1), hg x (n + 1)]
    exact GStrict.g_strict_turan n hn x hx
  · intro n hn x hx
    rw [hv x n, hv x (n + 1), hv x (n - 1)]
    simpa only [mul_comm (Sequences.v x (n - 1)) (Sequences.v x (n + 1))] using
      VStrict.v_strict_turan n hn x hx
