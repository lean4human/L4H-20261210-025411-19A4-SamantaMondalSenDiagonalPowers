-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Quantum.Entanglement.DiagonalUnitary.SamantaMondalSenDiagonalPowers

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, samantaEntanglingPower, samantaDisentanglingPower,
    samantaGeometricMeasure, samantaIsFullySeparable, samantaIsBiseparable,
    D5.S3.Quantum.Entanglement.DiagonalUnitary.SamantaMondalSenDiagonalPowers.claim,
    D5.S3.Quantum.Entanglement.DiagonalUnitary.SamantaMondalSenDiagonalPowers.E,
    D5.S3.Quantum.Entanglement.DiagonalUnitary.SamantaMondalSenDiagonalPowers.D,
    D5.S3.Quantum.Entanglement.DiagonalUnitary.SamantaMondalSenDiagonalPowers.G,
    D5.S3.Quantum.Entanglement.DiagonalUnitary.SamantaMondalSenDiagonalPowers.IsFullySeparable,
    D5.S3.Quantum.Entanglement.DiagonalUnitary.SamantaMondalSenDiagonalPowers.IsBiseparable] using
    D5.S3.Quantum.Entanglement.DiagonalUnitary.SamantaMondalSenDiagonalPowers.result
