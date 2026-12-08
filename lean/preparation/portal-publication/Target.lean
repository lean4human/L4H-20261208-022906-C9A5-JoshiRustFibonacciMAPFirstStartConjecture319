import Mathlib

/-- The zero-indexed Fibonacci word, with true encoding 0 and false encoding 1.
This is the lower mechanical readout at slope φ⁻¹ and index j + 1 (Proposition 4.1). -/
noncomputable def FibonacciMAP.fibonacciWord (j : ℕ) : Bool :=
  decide (⌊((j + 1 + 1 : ℕ) : ℝ) * Real.goldenRatio⁻¹⌋ -
    ⌊((j + 1 : ℕ) : ℝ) * Real.goldenRatio⁻¹⌋ = (1 : ℤ))

/-- The supremum of the positive lengths over all starts and both symbols. -/
noncomputable def FibonacciMAP.maximumLength (d : ℕ) : ℕ :=
  sSup {length : ℕ | ∃ start : ℕ, ∃ symbol : Bool,
    0 < length ∧ ∀ k < length, fibonacciWord (start + k * d) = symbol}

/-- The infimum of the zero-indexed starts attaining that maximum. -/
noncomputable def FibonacciMAP.firstStart (d : ℕ) : ℕ :=
  sInf {start : ℕ | ∃ symbol : Bool,
    ∀ k < maximumLength d, fibonacciWord (start + k * d) = symbol}

/-- Joshi and Rust, Conjecture 3.19. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    FibonacciMAP.firstStart (Nat.fib (2 * n + 1)) = Nat.fib (2 * n + 3) - 2 ∧
    FibonacciMAP.firstStart (Nat.fib (2 * n)) = Nat.fib (4 * n) - 1
