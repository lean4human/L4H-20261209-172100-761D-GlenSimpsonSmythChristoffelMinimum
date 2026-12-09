import Mathlib.Algebra.MonoidAlgebra.Support
import Mathlib.LinearAlgebra.LinearIndependent.Defs

/-- A nonempty word strictly smaller than each of its nontrivial rotations. -/
def ChristoffelMinimum.IsLyndon {A : Type*} [LinearOrder A] (w : List A) : Prop :=
  w ≠ [] ∧ ∀ u v : List A, u ≠ [] → v ≠ [] → w = u ++ v → w < v ++ u

/-- Drop `i` letters and take at most `l` letters of `w`. -/
def ChristoffelMinimum.factor {σ n : ℕ} (w : Fin n → Fin σ) (i l : ℕ) : List (Fin σ) :=
  ((List.finRange n).map w).drop i |>.take l

/-- Occurrences `(i, l)` of nonempty Lyndon factors of `w`. -/
noncomputable def ChristoffelMinimum.lyndonOccurrences {σ n : ℕ}
    (w : Fin n → Fin σ) : Finset (ℕ × ℕ) := by
  classical
  exact ((Finset.range n ×ˢ Finset.range (n + 1)).filter fun p =>
    1 ≤ p.2 ∧ p.1 + p.2 ≤ n ∧
      ChristoffelMinimum.IsLyndon (ChristoffelMinimum.factor w p.1 p.2))

/-- The number of distinct Lyndon factors of `w`. -/
noncomputable def ChristoffelMinimum.distinctLyndon {σ n : ℕ} (w : Fin n → Fin σ) : ℕ := by
  classical
  exact ((ChristoffelMinimum.lyndonOccurrences w).image
    fun p => ChristoffelMinimum.factor w p.1 p.2).card

/-- The lower Christoffel word of slope `p/n` for `0 < p < n` and `p` coprime to `n`. -/
def ChristoffelMinimum.christoffel (p n : ℕ) : Fin n → Fin 2 :=
  fun i => if ((i : ℕ) + 1) * p / n - (i : ℕ) * p / n = 1 then 1 else 0

/-- Glen–Simpson–Smyth, *Counting Lyndon Factors*, Open Problem 1. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 2 ≤ n → ∃ p : ℕ, 0 < p ∧ p < n ∧ Nat.Coprime p n ∧
    ∀ (k : ℕ) (w : Fin n → Fin k), ChristoffelMinimum.IsLyndon (List.ofFn w) →
      ChristoffelMinimum.distinctLyndon (ChristoffelMinimum.christoffel p n) ≤
        ChristoffelMinimum.distinctLyndon w
