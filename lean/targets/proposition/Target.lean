import Mathlib

open Matrix
open scoped MatrixOrder ComplexOrder

/-- One-mode uncertainty condition in interleaved quadrature order. -/
def GeneralDyneTarget.IsPhysical (M : Matrix (Fin 2) (Fin 2) ℝ) : Prop :=
  M.IsSymm ∧ ((M.map Complex.ofReal) + Complex.I •
      ((-Matrix.J (Fin 1) ℂ).submatrix
        (fun i : Fin (2 * 1) => if i.val % 2 = 0 then
          Sum.inl ((Fin.cast (Nat.mul_comm 2 1) i).divNat)
        else Sum.inr ((Fin.cast (Nat.mul_comm 2 1) i).divNat))
        (fun i : Fin (2 * 1) => if i.val % 2 = 0 then
          Sum.inl ((Fin.cast (Nat.mul_comm 2 1) i).divNat)
        else Sum.inr ((Fin.cast (Nat.mul_comm 2 1) i).divNat)))).PosSemidef

/-- Drift and passive coupling for the thermal optical parametric oscillator. -/
noncomputable def GeneralDyneTarget.driftA (κ χ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![-κ / 2 - χ, 0; 0, -κ / 2 + χ]

noncomputable def GeneralDyneTarget.coupling (κ : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  Real.sqrt κ • (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) ℝ)

noncomputable def GeneralDyneTarget.eMat (κ ν : ℝ) (σm : Matrix (Fin 2) (Fin 2) ℝ) :
    Matrix (Fin 2) (Fin 2) ℝ :=
  (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) ℝ) * GeneralDyneTarget.coupling κ *
    (ν • (1 : Matrix (Fin 2) (Fin 2) ℝ)) * CFC.sqrt ((ν • (1 : Matrix (Fin 2) (Fin 2) ℝ)) + σm)⁻¹

noncomputable def GeneralDyneTarget.bMat (κ ν : ℝ) (σm : Matrix (Fin 2) (Fin 2) ℝ) :
    Matrix (Fin 2) (Fin 2) ℝ :=
  GeneralDyneTarget.coupling κ * (!![0, 1; -1, 0] : Matrix (Fin 2) (Fin 2) ℝ) *
    CFC.sqrt ((ν • (1 : Matrix (Fin 2) (Fin 2) ℝ)) + σm)⁻¹

/-- The stationary conditional covariance equation (55). -/
def GeneralDyneTarget.steadyEq (κ χ ν : ℝ) (σm σ : Matrix (Fin 2) (Fin 2) ℝ) : Prop :=
  (GeneralDyneTarget.driftA κ χ + GeneralDyneTarget.eMat κ ν σm *
    (GeneralDyneTarget.bMat κ ν σm)ᵀ) * σ +
  σ * (GeneralDyneTarget.driftA κ χ + GeneralDyneTarget.eMat κ ν σm *
    (GeneralDyneTarget.bMat κ ν σm)ᵀ)ᵀ +
  (((κ * ν) • (1 : Matrix (Fin 2) (Fin 2) ℝ)) - GeneralDyneTarget.eMat κ ν σm *
    (GeneralDyneTarget.eMat κ ν σm)ᵀ) -
  σ * GeneralDyneTarget.bMat κ ν σm * (GeneralDyneTarget.bMat κ ν σm)ᵀ * σ = 0

noncomputable def GeneralDyneTarget.vStar (r ν : ℝ) : ℝ :=
  ((ν - 1) * Real.sqrt (1 - r ^ 2) +
    Real.sqrt ((ν - 1) ^ 2 * (1 - r ^ 2) + 4 * ν)) / 2

noncomputable def GeneralDyneTarget.optMeas (r : ℝ) : Matrix (Fin 2) (Fin 2) ℝ :=
  !![(1 - r) / (1 + r), 0; 0, (1 + r) / (1 - r)]

def wishpool_target_prop : Prop :=
  ∀ κ χ nth : ℝ, 0 < κ → 0 ≤ χ → χ < κ / 2 → 0 ≤ nth →
    (∀ σm σ : Matrix (Fin 2) (Fin 2) ℝ, GeneralDyneTarget.IsPhysical σm →
      GeneralDyneTarget.IsPhysical σ → GeneralDyneTarget.steadyEq κ χ (2 * nth + 1) σm σ →
      GeneralDyneTarget.vStar (2 * χ / κ) (2 * nth + 1) ≤ Real.sqrt σ.det) ∧
    (∃ σ : Matrix (Fin 2) (Fin 2) ℝ, GeneralDyneTarget.IsPhysical σ ∧
      GeneralDyneTarget.steadyEq κ χ (2 * nth + 1) (GeneralDyneTarget.optMeas (2 * χ / κ)) σ ∧
      Real.sqrt σ.det = GeneralDyneTarget.vStar (2 * χ / κ) (2 * nth + 1))
