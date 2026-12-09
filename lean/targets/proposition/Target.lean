import Mathlib

open Matrix

abbrev ReflectionDiagonalBasis (m : ℕ) := Fin m → Bool

/-- A CNOT with distinct target and control, or an Rz rotation. -/
abbrev ReflectionDiagonalGate (m : ℕ) :=
  {p : Fin m × Fin m // p.1 ≠ p.2} ⊕ (Fin m × ℝ)

private noncomputable def reflectionDiagonalCnotMatrix {m : ℕ} (t c : Fin m)
    (_h : t ≠ c) : Matrix (ReflectionDiagonalBasis m) (ReflectionDiagonalBasis m) ℂ :=
  (1 : Matrix (ReflectionDiagonalBasis m) (ReflectionDiagonalBasis m) ℂ).submatrix id
    (fun y => Function.update y t (Bool.xor (y t) (y c)))

private noncomputable def reflectionDiagonalRzMatrix {m : ℕ} (q : Fin m) (φ : ℝ) :
    Matrix (ReflectionDiagonalBasis m) (ReflectionDiagonalBasis m) ℂ :=
  Matrix.diagonal (fun x =>
    if x q = false then Complex.exp (((-φ / 2 : ℝ) : ℂ) * Complex.I)
    else Complex.exp (((φ / 2 : ℝ) : ℂ) * Complex.I))

noncomputable def reflectionDiagonalGateMatrix {m : ℕ} :
    ReflectionDiagonalGate m → Matrix (ReflectionDiagonalBasis m) (ReflectionDiagonalBasis m) ℂ :=
  Sum.elim
    (fun p => reflectionDiagonalCnotMatrix p.1.1 p.1.2 p.2)
    (fun p => reflectionDiagonalRzMatrix p.1 p.2)

noncomputable def reflectionDiagonalCircuitMatrix {m : ℕ} (circuit : List (ReflectionDiagonalGate m)) :
    Matrix (ReflectionDiagonalBasis m) (ReflectionDiagonalBasis m) ℂ :=
  circuit.foldr (fun g acc => reflectionDiagonalGateMatrix g * acc) 1

def reflectionDiagonalCnotCount {m : ℕ} (circuit : List (ReflectionDiagonalGate m)) : ℕ :=
  (circuit.filter (Sum.elim (fun _ => true) (fun _ => false))).length

/-- The worst-case CNOT lower bound in Huang et al., arXiv:2310.06676v2, Section VI. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n →
    ∃ θ : ReflectionDiagonalBasis (2 * n) → ℝ,
      (∀ x, θ (fun j => !(x j)) = θ x) ∧
      ∀ (circuit : List (ReflectionDiagonalGate (2 * n))) (c : ℂ),
        reflectionDiagonalCircuitMatrix circuit =
          c • Matrix.diagonal (fun x => Complex.exp ((θ x : ℂ) * Complex.I)) →
            2 ^ (2 * n - 1) + 2 * n - 2 ≤ reflectionDiagonalCnotCount circuit
