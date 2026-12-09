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

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, hiaiRuskaiAdmissible, admissible,
    hiaiRuskaiEta, eta, hiaiRuskaiRatio, ratio, hiaiRuskaiMetric, metric,
    hiaiRuskaiOmega, omega, hiaiRuskaiOmegaHermitian, omegaHermitian,
    hiaiRuskaiChannel, phi, hiaiRuskaiSigma1_eq, hiaiRuskaiSigma3_eq,
    hiaiRuskaiDualWY, kDualWY] using result
