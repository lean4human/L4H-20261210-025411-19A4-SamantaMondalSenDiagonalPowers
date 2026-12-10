import Mathlib.Analysis.SpecialFunctions.Complex.Circle

open Complex

def samantaIsFullySeparable {N : ℕ} (ψ : (Fin N → Fin 2) → ℂ) : Prop :=
  (∑ x, Complex.normSq (ψ x) = 1) ∧ ∃ p : Fin N → Fin 2 → ℂ, ∀ x, ψ x = ∏ i, p i (x i)

def samantaIsBiseparable {N : ℕ} (ψ : (Fin N → Fin 2) → ℂ) : Prop :=
  (∑ x, Complex.normSq (ψ x) = 1) ∧ ∃ A : Finset (Fin N), A.Nonempty ∧ Aᶜ.Nonempty ∧
    ∃ a : (A → Fin 2) → ℂ, ∃ b : ((Aᶜ : Finset (Fin N)) → Fin 2) → ℂ,
      ∀ x, ψ x = a (fun i => x i) * b (fun i => x i)

noncomputable def samantaGeometricMeasure {N : ℕ} (ψ : (Fin N → Fin 2) → ℂ) : ℝ :=
  1 - ⨆ φ : {φ : (Fin N → Fin 2) → ℂ // samantaIsBiseparable φ}, Complex.normSq (star φ.1 ⬝ᵥ ψ)

noncomputable def samantaEntanglingPower {N : ℕ} (U : Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ) : ℝ :=
  ⨆ ψ : {ψ : (Fin N → Fin 2) → ℂ // samantaIsFullySeparable ψ}, samantaGeometricMeasure (U.mulVec ψ.1)

noncomputable def samantaDisentanglingPower {N : ℕ} (U : Matrix (Fin N → Fin 2) (Fin N → Fin 2) ℂ) : ℝ :=
  samantaEntanglingPower U.conjTranspose

def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (θ : (Fin N → Fin 2) → ℝ),
    samantaEntanglingPower (Matrix.diagonal fun x => Complex.exp (θ x * Complex.I)) =
      samantaDisentanglingPower (Matrix.diagonal fun x => Complex.exp (θ x * Complex.I))
