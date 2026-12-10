import Mathlib.NumberTheory.Divisors

open scoped BigOperators

/-- Divisors with a nontrivial common factor with their complementary divisor. -/
def A319927.nonunitaryDivisors (n : ℕ) : Finset ℕ :=
  n.divisors.filter (fun d => 1 < Nat.gcd d (n / d))

/-- Power sum over the non-unitary divisors. -/
def A319927.S (p n : ℕ) : ℕ :=
  ∑ d ∈ A319927.nonunitaryDivisors n, d ^ p

/-- Power sum over the odd non-unitary divisors. -/
def A319927.O (p n : ℕ) : ℕ :=
  ∑ d ∈ (A319927.nonunitaryDivisors n).filter (fun d => d % 2 = 1), d ^ p

/-- Sequence membership with the positive odd square sum from the PARI test. -/
def A319927.member (n : ℕ) : Prop :=
  0 < n ∧ 0 < A319927.O 2 n ∧ A319927.O 2 n ∣ A319927.S 2 n

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, A319927.member n → ∀ p : ℕ, A319927.O p n ∣ A319927.S p n
