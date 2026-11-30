import OMAReductions.R_SierpinskiEgyptianFractionConjecture_sierpinski_egyptian_fraction_conjecture_R1_H2_R1_H1_R1

theorem OMA.solution :
    OMA.R_SierpinskiEgyptianFractionConjecture_sierpinski_egyptian_fraction_conjecture_R1_H2_R1_H1_R1.H2 := by
  intro p hp a b _ _ _ _ _ c d
  have e : p%13≠0 := fun e => by have := hp.eq_one_or_self_of_dvd 13 (by omega); omega
  obtain ⟨t, j, l, h⟩ : ∃ t j, j<13 ∧ p=16380*t+1260*j+1 := ⟨p/16380, p%16380/1260, by omega, by omega⟩
  have D (x y z : ℕ) := @OMA.R_SierpinskiEgyptianFractionConjecture_sierpinski_egyptian_fraction_conjecture_R1.decomposition_of_identity p x y z (by omega)
  have T (K m b c : ℕ) := D (K*b*p) (K*c) (m*b*c)
  have U (K B C d : ℕ) := D (K*d) (B*d*p) (C*d*p)
  interval_cases j <;> [omega; omega; apply U 13 1 13 (252*t+39);
    apply D (8*(420*t+97)) (4*p*(420*t+97)) (8*p); apply T 26 13 (1134*t+349) (126*t+39);
    apply T 26 1 (6174*t+2375) (126*t+49); apply T 91 7 (1224*t+565) (36*t+17);
    apply T 26 2 (11214*t+6039) (126*t+68);
    apply D (2*(1638*t+1012)) ((1638*t+1012)*(840*t+517)) (2*p*(1638*t+1012)*(840*t+517));
    apply T 91 7 (6264*t+4337) (36*t+25); apply U 26 3 78 (126*t+97);
    apply T 26 1 (8694*t+7357) (126*t+107); apply T 26 2 (2394*t+2210) (126*t+117)] <;>
  subst h <;> first | positivity | ring
