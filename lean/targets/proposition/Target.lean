import Mathlib.Algebra.GCDMonoid.Finset
import Mathlib.Algebra.Polynomial.Basic
import Mathlib.NumberTheory.Divisors

open scoped BigOperators

/-- Coefficient of degree m from the finite Laguerre sum in OEIS A131758. -/
def CopelandA131758.a (n m : ℕ) : ℚ :=
  (-1 : ℚ) ^ n * (Nat.factorial n : ℚ) *
    ∑ k ∈ Finset.range (m + 1),
      (-1 : ℚ) ^ k * (Nat.choose (n + 1) k : ℚ) * (∑ j ∈ Finset.range (n + 1),
        (-1 : ℚ) ^ j * (Nat.choose n j : ℚ) * (m - k + 1 : ℕ) ^ j /
          (Nat.factorial j : ℚ))

/-- An integer row that realizes every coefficient from degree zero through degree n. -/
def CopelandA131758.IsSourceRow (n : ℕ) (row : Fin (n + 1) → ℤ) : Prop :=
  ∀ m : Fin (n + 1), (row m : ℚ) = CopelandA131758.a n m.val

/-- The nonnegative gcd of the absolute values of all coefficients in the row. -/
def CopelandA131758.rowContent {n : ℕ} (row : Fin (n + 1) → ℤ) : ℕ :=
  Finset.univ.gcd (fun m => (row m).natAbs)

/-- A038548 at a positive index, the number of positive divisors at most the square root. -/
def CopelandA131758.D (n : ℕ) : ℕ :=
  (n.divisors.filter (fun d => d * d ≤ n)).card

/-- Copeland's conjecture for the polynomial array of OEIS A131758. -/
def wishpool_target_prop : Prop :=
  (∀ n : ℕ, ∃ row : Fin (n + 1) → ℤ, CopelandA131758.IsSourceRow n row) ∧
    ∀ n : ℕ, 1 ≤ n → ∀ row : Fin (n + 1) → ℤ,
      CopelandA131758.IsSourceRow n row → CopelandA131758.rowContent row = CopelandA131758.D n
