-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Arith.Primes.OeisA347285PrimePowerDescent

open scoped BigOperators

open D5.S1.Recurrence.Parity.PrimePowerShiftLogDerivative (prime)
open D5.S3.Arith.Primes.OeisA347285PrimePowerDescent (e len)

private noncomputable def frozenExponent (n : ℕ) : ℕ → ℕ :=
  Nat.rec (motive := fun _ => ℕ) n (fun j exponent =>
    ⌊Real.logb (prime (j + 2)) ((prime (j + 1) : ℝ) ^ exponent)⌋₊)

private theorem frozenExponent_eq (n : ℕ) : frozenExponent n = e n := by
  funext j
  induction j with
  | zero =>
      change n = e n 0
      rw [e]
  | succ j ih =>
      change ⌊Real.logb (prime (j + 2)) ((prime (j + 1) : ℝ) ^ frozenExponent n j)⌋₊ =
        e n (j + 1)
      rw [e, ih]

open Classical in
private noncomputable def frozenLength (n : ℕ) : ℕ :=
  if h : ∃ j, frozenExponent n j = 0 then Nat.find h else 0

private theorem frozenLength_eq (n : ℕ) : frozenLength n = len n := by
  unfold frozenLength len
  rw [frozenExponent_eq n]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  change ∀ n : ℕ, 0 < n →
    (n : ℤ) - ((∑ i ∈ Finset.range (frozenLength n - 1),
      ((frozenExponent n (i + 1) : ℤ) - frozenExponent n i).natAbs : ℕ) : ℤ) = 1
  intro n hn
  rw [frozenLength_eq n, frozenExponent_eq n]
  exact D5.S3.Arith.Primes.OeisA347285PrimePowerDescent.result n hn
