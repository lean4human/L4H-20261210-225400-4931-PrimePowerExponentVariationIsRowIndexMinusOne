import Mathlib

open scoped BigOperators

open Classical in
def wishpool_target_prop : Prop :=
  let prime : ℕ → ℕ := fun k => Nat.nth Nat.Prime (k - 1)
  let e : ℕ → ℕ → ℕ := fun n =>
    Nat.rec (motive := fun _ => ℕ) n (fun j exponent =>
      ⌊Real.logb (prime (j + 2)) ((prime (j + 1) : ℝ) ^ exponent)⌋₊)
  let len : ℕ → ℕ := fun n => if h : ∃ j, e n j = 0 then Nat.find h else 0
  let S : ℕ → ℕ := fun n =>
    ∑ i ∈ Finset.range (len n - 1), ((e n (i + 1) : ℤ) - e n i).natAbs
  ∀ n : ℕ, 0 < n → (n : ℤ) - S n = 1
