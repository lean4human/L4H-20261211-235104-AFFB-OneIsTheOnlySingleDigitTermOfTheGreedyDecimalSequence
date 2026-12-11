import Mathlib

def wishpool_target_prop : Prop :=
  let digits : ℕ → List ℕ :=
    fun x => if x = 0 then [0] else (Nat.digits 10 x).reverse
  let legal : ℕ → ℕ → Prop :=
    fun x y => (digits (x + y)).IsInfix (digits x ++ digits y)
  let next : ℕ → Finset ℕ → ℕ :=
    fun x used => sInf {y : ℕ | 0 < y ∧ y ∉ used ∧ legal x y}
  let state : ℕ → ℕ × Finset ℕ :=
    Nat.rec (motive := fun _ => ℕ × Finset ℕ) (1, {1}) (fun _ previous =>
      let y := next previous.1 previous.2
      (y, insert y previous.2))
  let a : ℕ → ℕ := fun n => (state (n - 1)).1
  a 1 = 1 ∧ ∀ n : ℕ, 2 ≤ n → 10 ≤ a n
