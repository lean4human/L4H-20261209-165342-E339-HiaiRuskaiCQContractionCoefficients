import Mathlib

open Matrix
open scoped ComplexOrder

def hiaiRuskaiSigma1 : Matrix (Fin 2) (Fin 2) ℂ :=
  !![0, 1; 1, 0]

def hiaiRuskaiSigma3 : Matrix (Fin 2) (Fin 2) ℂ :=
  !![1, 0; 0, -1]

/-- The non-unital CQ family of Hiai–Ruskai, §6. -/
noncomputable def hiaiRuskaiChannel (alpha tau : ℝ)
    (X : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  let w0 := Matrix.trace X / 2
  let w1 := Matrix.trace (hiaiRuskaiSigma1 * X) / 2
  w0 • (1 : Matrix (Fin 2) (Fin 2) ℂ) +
    ((alpha : ℂ) * w1) • hiaiRuskaiSigma1 + ((tau : ℂ) * w0) • hiaiRuskaiSigma3

/-- Spectral action of the metric operator from §2.4 in the eigenbasis of rho. -/
noncomputable def hiaiRuskaiOmegaHermitian (k : ℝ → ℝ)
    (rho : Matrix (Fin 2) (Fin 2) ℂ) (h : rho.IsHermitian)
    (X : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  let U : Matrix (Fin 2) (Fin 2) ℂ := h.eigenvectorUnitary
  let lam := h.eigenvalues
  let Y := Uᴴ * X * U
  let Z : Matrix (Fin 2) (Fin 2) ℂ := fun i j =>
    ((k (lam i / lam j) / lam j : ℝ) : ℂ) * Y i j
  U * Z * Uᴴ

noncomputable def hiaiRuskaiOmega (k : ℝ → ℝ) (rho X : Matrix (Fin 2) (Fin 2) ℂ) :
    Matrix (Fin 2) (Fin 2) ℂ :=
  if h : rho.IsHermitian then hiaiRuskaiOmegaHermitian k rho h X else 0

noncomputable def hiaiRuskaiMetric (k : ℝ → ℝ) (rho A : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  (Matrix.trace (Aᴴ * hiaiRuskaiOmega k rho A)).re

noncomputable def hiaiRuskaiRatio (k : ℝ → ℝ) (alpha tau : ℝ)
    (rho A : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  hiaiRuskaiMetric k (hiaiRuskaiChannel alpha tau rho) (hiaiRuskaiChannel alpha tau A) /
    hiaiRuskaiMetric k rho A

/-- Equation (19), with all positive definite states and nonzero traceless Hermitian tangents. -/
noncomputable def hiaiRuskaiEta (k : ℝ → ℝ) (alpha tau : ℝ) : ℝ :=
  sSup {z : ℝ |
    ∃ rho : {rho : Matrix (Fin 2) (Fin 2) ℂ // rho.PosDef ∧ Matrix.trace rho = 1},
      ∃ A : Matrix (Fin 2) (Fin 2) ℂ,
        (A.IsHermitian ∧ Matrix.trace A = 0) ∧ A ≠ 0 ∧
          z = hiaiRuskaiRatio k alpha tau rho.val A}

noncomputable def hiaiRuskaiDualWY (x : ℝ) : ℝ :=
  (1 + Real.sqrt x)^2 / (4*x)

def hiaiRuskaiAdmissible (alpha tau : ℝ) : Prop :=
  0 ≤ alpha ∧ 0 < |tau| ∧ |tau| < 1 ∧ alpha^2 + tau^2 ≤ 1

/-- Hiai–Ruskai Conjecture 6.3, equality in all three bounds (45c)–(45e). -/
def wishpool_target_prop : Prop :=
  ∀ alpha tau : ℝ, hiaiRuskaiAdmissible alpha tau →
    hiaiRuskaiEta hiaiRuskaiDualWY alpha tau =
        alpha^2 * (1 + Real.sqrt (1-tau^2)) / (2*(1-tau^2)) ∧
    hiaiRuskaiEta (fun x : ℝ => Real.rpow x (-1/2)) alpha tau =
        alpha^2 / Real.sqrt (1-tau^2) ∧
    hiaiRuskaiEta (dslope Real.log 1) alpha tau =
        alpha^2 * Real.log ((1+tau)/(1-tau)) / (2*tau)
