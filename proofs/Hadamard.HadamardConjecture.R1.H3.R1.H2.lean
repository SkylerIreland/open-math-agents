import OMAReductions.R_Hadamard_HadamardConjecture_R1_H3_R1
import Mathlib

def s {n} (m : ℕ) (x : ZMod n) : ℤ := if m.testBit x.val then 1 else -1

theorem OMA.solution : OMA.R_Hadamard_HadamardConjecture_R1_H3_R1.H2 := by
  refine ⟨⟨(s 4479523 · ), (s 3571309 ·), (s 6511303 ·), (s 7242103 ·), ?_⟩,
    ⟨(s 415896775 ·), (s 147584197 ·), (s 497283439 ·), (s 308145811 ·), ?_⟩⟩ <;>
  refine ⟨fun x => ⟨?_, ?_, ?_, ?_⟩, ?_⟩ <;> beta_reduce <;>
  first | (unfold s; split_ifs <;> simp) | norm_cast
