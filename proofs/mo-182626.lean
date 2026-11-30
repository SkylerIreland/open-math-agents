import OMAStatements.S_mo_182626

namespace OMA.P182626

open OMA.S_mo_182626

theorem col_sum (q : ℂ) (f : ℕ → ℂ) (i j : ℕ) (hj : 1 ≤ j) :
    ∑ k ∈ Finset.Icc 1 (i + j + 1), f k * T q k j =
      f (j - 1) * (-(((j - 1 : ℕ) : ℂ) * (q + ((j - 1 : ℕ) : ℂ)))) +
        f j * (2 * j * (q + j - 1)) + f (j + 1) * (-((j : ℂ) * (q + j))) := by
  have hT : ∀ k, f k * T q k j =
      (if k = j then f j * (2 * j * (q + j - 1)) else 0) +
      (if k = j - 1 then f (j - 1) * (-(((j - 1 : ℕ) : ℂ) * (q + ((j - 1 : ℕ) : ℂ)))) else 0) +
      (if k = j + 1 then f (j + 1) * (-((j : ℂ) * (q + j))) else 0) := by
    intro k
    unfold T
    by_cases h1 : k = j
    · subst h1
      have h2 : k ≠ k - 1 := by omega
      have h3 : k ≠ k + 1 := by omega
      simp [h2, h3]
    · by_cases h2 : j = k + 1
      · have h4 : k = j - 1 := by omega
        have h3 : k ≠ j + 1 := by omega
        rw [if_neg h1, if_pos h2, if_neg h1, if_pos h4, if_neg h3, h4]
        ring
      · by_cases h3 : k = j + 1
        · have h4 : k ≠ j - 1 := by omega
          rw [if_neg h1, if_neg h2, if_pos h3, if_neg h1, if_neg h4, if_pos h3, h3]
          ring
        · have h4 : k ≠ j - 1 := by omega
          rw [if_neg h1, if_neg h2, if_neg h3, if_neg h1, if_neg h4, if_neg h3]
          ring
  rw [Finset.sum_congr rfl (fun k _ => hT k), Finset.sum_add_distrib, Finset.sum_add_distrib,
    Finset.sum_ite_eq', Finset.sum_ite_eq', Finset.sum_ite_eq']
  have m1 : j ∈ Finset.Icc 1 (i + j + 1) :=
    Finset.mem_Icc.2 ⟨by omega, by omega⟩
  have m3 : j + 1 ∈ Finset.Icc 1 (i + j + 1) :=
    Finset.mem_Icc.2 ⟨by omega, by omega⟩
  rw [if_pos m1, if_pos m3]
  by_cases hj2 : 2 ≤ j
  · have m2 : j - 1 ∈ Finset.Icc 1 (i + j + 1) :=
    Finset.mem_Icc.2 ⟨by omega, by omega⟩
    rw [if_pos m2]
    ring
  · have hj1 : j = 1 := by omega
    subst hj1
    simp

end OMA.P182626

open OMA.S_mo_182626 OMA.P182626 in
theorem OMA.solution : type_of% @OMA.S_mo_182626.main := by
  intro q hq i j hi hj
  have hc := col_sum q (fun k => H q i k) i j hj
  have hr : ∑ k ∈ Finset.Icc 1 (i + j + 1), T q i k * H q k j =
      ∑ k ∈ Finset.Icc 1 (j + i + 1), H q k j * T q k i := by
    rw [add_comm i j]
    exact Finset.sum_congr rfl fun k _ => by
      rw [mul_comm]; unfold T; split_ifs <;> first | rfl | omega | (subst_vars; rfl)
  rw [hc, hr, col_sum q (fun k => H q k j) j i hi]
  obtain ⟨a, rfl⟩ : ∃ a, i = a + 1 := ⟨i - 1, by omega⟩
  obtain ⟨b, rfl⟩ : ∃ b, j = b + 1 := ⟨j - 1, by omega⟩
  simp only [H, Nat.add_sub_cancel]
  push_cast
  have e0 : q + ((a + b + 1 : ℕ) : ℂ) ≠ 0 := hq _ (by omega)
  have e1 : q + ((a + b + 2 : ℕ) : ℂ) ≠ 0 := hq _ (by omega)
  push_cast at e0 e1
  have d0 : q + (a + 1) + (b + 1) - 1 ≠ 0 := by
    intro h; apply e0; linear_combination h
  have d1 : q + (a + 1) + (b + 1 + 1) - 1 ≠ 0 := by
    intro h; apply e1; linear_combination h
  have d1' : q + (a + 1 + 1) + (b + 1) - 1 ≠ 0 := by
    intro h; apply e1; linear_combination h
  rcases Nat.eq_zero_or_pos a with ha | ha <;> rcases Nat.eq_zero_or_pos b with hb | hb
  · subst ha; subst hb
    simp only [Nat.cast_zero, zero_add, zero_mul, neg_zero, mul_zero, add_zero] at *
    field_simp
    ring
  · subst ha
    have e2 : q + ((b : ℕ) : ℂ) ≠ 0 := hq _ hb
    have d2 : q + (0 + 1) + (b : ℂ) - 1 ≠ 0 := by
      intro h; apply e2; linear_combination h
    simp only [Nat.cast_zero, zero_add, zero_mul, neg_zero, mul_zero, add_zero] at *
    field_simp
    ring
  · subst hb
    have e2 : q + ((a : ℕ) : ℂ) ≠ 0 := hq _ ha
    have d2 : q + (a : ℂ) + (0 + 1) - 1 ≠ 0 := by
      intro h; apply e2; linear_combination h
    simp only [Nat.cast_zero, zero_add, zero_mul, neg_zero, mul_zero, add_zero] at *
    field_simp
    ring
  · have e2 : q + ((a + b : ℕ) : ℂ) ≠ 0 := hq _ (by omega)
    push_cast at e2
    have d2 : q + (a + 1) + (b : ℂ) - 1 ≠ 0 := by
      intro h; apply e2; linear_combination h
    have d3 : q + (a : ℂ) + (b + 1) - 1 ≠ 0 := by
      intro h; apply e2; linear_combination h
    field_simp
    ring
