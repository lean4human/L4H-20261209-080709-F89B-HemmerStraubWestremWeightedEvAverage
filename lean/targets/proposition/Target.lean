import Mathlib

open scoped BigOperators

/-- Independent doubling or splitting of each part, with multiplicity. -/
def HSW17.evTypes : List ℕ → List (List ℕ)
  | [] => [[]]
  | a :: parts =>
    (evTypes parts).map (2 * a :: ·) ++ (evTypes parts).map (fun ρ => a :: a :: ρ)

/-- Even-row partitions of total size `m` with at most three rows, padded by zeros. -/
def HSW17.evenShapes (m : ℕ) : Finset (Fin 3 → ℕ) :=
  (Finset.Nat.antidiagonalTuple 3 m).filter fun μ =>
    μ 1 ≤ μ 0 ∧ μ 2 ≤ μ 1 ∧ ∀ i, Even (μ i)

/-- Frobenius's coefficient formula for a character indexed by at most three rows. -/
noncomputable def HSW17.frobeniusCharacter (μ : Fin 3 → ℕ) (ρ : List ℕ) : ℤ :=
  let x : Fin 3 → MvPolynomial (Fin 3) ℤ := MvPolynomial.X
  let alternant := (x 0 - x 1) * (x 0 - x 2) * (x 1 - x 2)
  let powerSums := (ρ.map (MvPolynomial.psum (Fin 3) ℤ)).prod
  (alternant * powerSums).coeff
    (Finsupp.equivFunOnFinite.symm fun i => μ i + (2 - (i : ℕ)))

/-- The reciprocal centralizer size. Index `i` counts parts of size `i + 1`. -/
noncomputable def HSW17.weight {n : ℕ} (lam : Nat.Partition n) : ℚ :=
  let counts := (lam.parts.map Nat.pred).toFinsupp
  let centralizerSize : ℕ := counts.prod fun i m => (i + 1) ^ m * Nat.factorial m
  (centralizerSize : ℚ)⁻¹

noncomputable def HSW17.leftAverage (n : ℕ) : ℚ :=
  ∑ lam : Nat.Partition n, HSW17.weight lam *
    ((((HSW17.evTypes lam.parts.toList).map fun ρ =>
      ∑ μ ∈ HSW17.evenShapes (2 * n),
        (-1 : ℤ) ^ ρ.length * HSW17.frobeniusCharacter μ ρ).sum : ℤ) : ℚ)

noncomputable def HSW17.rightAverage (n : ℕ) : ℚ :=
  ∑ lam : Nat.Partition n, HSW17.weight lam *
    ((((HSW17.evTypes lam.parts.toList).map fun ρ =>
      HSW17.frobeniusCharacter ![n, n, 0] ρ).sum : ℤ) : ℚ)

/-- Hemmer–Straub–Westrem, arXiv:2509.02796v1, Conjecture 6.1, equation (6.1). -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    HSW17.leftAverage n = HSW17.rightAverage n ∧
      HSW17.rightAverage n = if Even n then (((n / 2 + 2).choose 2 : ℕ) : ℚ) else 0
