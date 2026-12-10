-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.QuantumChannels.HiaiRuskaiRiemannianContraction

open D5.S3.Quantum.QuantumChannels.HiaiRuskaiRiemannianContraction
open D5.S3.Quantum.FiniteDimensional (qubitX qubitZ)

private theorem hiaiRuskaiSigma1_eq : hiaiRuskaiSigma1 = qubitX := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [hiaiRuskaiSigma1, qubitX]

private theorem hiaiRuskaiSigma3_eq : hiaiRuskaiSigma3 = qubitZ := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [hiaiRuskaiSigma3, qubitZ]

private theorem hiaiRuskaiChannel_eq (alpha tau : ℝ) (X : Matrix (Fin 2) (Fin 2) ℂ) :
    hiaiRuskaiChannel alpha tau X = phi alpha tau X := by
  simp only [hiaiRuskaiChannel, phi, hiaiRuskaiSigma1_eq, hiaiRuskaiSigma3_eq]

private theorem hiaiRuskaiOmega_eq (k : ℝ → ℝ) (rho X : Matrix (Fin 2) (Fin 2) ℂ) :
    hiaiRuskaiOmega k rho X = omega k rho X := by
  by_cases h : rho.IsHermitian
  · simp only [hiaiRuskaiOmega, omega, dif_pos h, hiaiRuskaiOmegaHermitian, omegaHermitian]
  · simp only [hiaiRuskaiOmega, omega, dif_neg h]

private theorem hiaiRuskaiRatio_eq (k : ℝ → ℝ) (alpha tau : ℝ)
    (rho A : Matrix (Fin 2) (Fin 2) ℂ) :
    hiaiRuskaiRatio k alpha tau rho A = ratio k alpha tau rho A := by
  simp only [hiaiRuskaiRatio, ratio, hiaiRuskaiChannel_eq,
    hiaiRuskaiMetric, metric, hiaiRuskaiOmega_eq]

private theorem hiaiRuskaiEta_eq (k : ℝ → ℝ) (alpha tau : ℝ) :
    hiaiRuskaiEta k alpha tau = eta k alpha tau := by
  simp only [hiaiRuskaiEta, eta, hiaiRuskaiRatio_eq]

private theorem hiaiRuskaiDualWY_eq : hiaiRuskaiDualWY = kDualWY := rfl

theorem wishpool_solution : wishpool_target_prop := by
  intro alpha tau hAdm
  simp only [hiaiRuskaiEta_eq, hiaiRuskaiDualWY_eq]
  exact result alpha tau (show admissible alpha tau from hAdm)
