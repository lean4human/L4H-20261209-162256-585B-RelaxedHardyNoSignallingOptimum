-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Quantum.Entanglement.RelaxedHardyNoSignallingOptimum

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  refine D5.S3.Quantum.Entanglement.RelaxedHardyNoSignallingOptimum.result ?_
  intro N d hN hd ε hε
  let j : Fin N := ⟨0, lt_of_lt_of_le (by decide : 0 < 3) hN⟩
  obtain ⟨P, hNS, hTest⟩ := (h N (fun _ => d) hN (fun _ => hd) j).1
  obtain ⟨hPos, hSuccess, hSingle, hPairs⟩ := hTest
  exact ⟨P, (1 / 3 : ℝ), hNS, ⟨hPos, hSuccess, hSingle, j, hPairs⟩, sub_lt_self _ hε⟩
