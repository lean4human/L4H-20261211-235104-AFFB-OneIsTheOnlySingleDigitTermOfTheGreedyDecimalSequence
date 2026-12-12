-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Arith.SumInConcatenation

open D5.S3.Arith.SumInConcatenation (next state sequence_tail_ge_ten)

private noncomputable def targetState : ℕ → ℕ × Finset ℕ :=
  Nat.rec (motive := fun _ => ℕ × Finset ℕ) (1, {1}) (fun _ previous =>
    let y := next previous.1 previous.2
    (y, insert y previous.2))

private theorem targetState_eq (n : ℕ) : targetState n = state n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change (let y := next (targetState n).1 (targetState n).2
            (y, insert y (targetState n).2)) = state (n + 1)
    simp only [ih, state]

theorem wishpool_solution : wishpool_target_prop := by
  change (targetState (1 - 1)).1 = 1 ∧
    ∀ n : ℕ, 2 ≤ n → 10 ≤ (targetState (n - 1)).1
  constructor
  · rfl
  · intro n hn
    rw [targetState_eq]
    exact sequence_tail_ge_ten n hn
