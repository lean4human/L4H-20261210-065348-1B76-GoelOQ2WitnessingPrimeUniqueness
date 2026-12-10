import Mathlib

/-- The least positive period of the Fibonacci sequence modulo n. -/
noncomputable def GoelOQ2.pisanoPeriod (n : ℕ) : ℕ :=
  sInf {t : ℕ | 0 < t ∧ ∀ m : ℕ, Nat.fib (m + t) % n = Nat.fib m % n}

/-- The least positive Fibonacci index with a term divisible by p. -/
noncomputable def GoelOQ2.zeroRank (p : ℕ) : ℕ :=
  sInf {j : ℕ | 0 < j ∧ p ∣ Nat.fib j}

/-- Goel, arXiv:2604.17847v3, §10, OQ2. -/
def wishpool_target_prop : Prop :=
  ∀ k q p : ℕ, 4 ≤ k → q.Prime → Odd q → q ≠ 5 →
    p.Prime → p = k * q + 1 → ¬ (GoelOQ2.zeroRank p ∣ GoelOQ2.pisanoPeriod q)
