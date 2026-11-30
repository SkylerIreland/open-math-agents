import OMAReductions.R_mse_3257373_R1

open OMA.S_mse_3257373 Finset

lemma Z (n : ℕ) : floorZetaNeg n = ⌊((-1) ^ n * bernoulli (n + 1) / (n + 1) : ℚ)⌋ := by
  rw [floorZetaNeg, riemannZeta_neg_nat_eq_bernoulli, ← Rat.floor_cast (α := ℝ), ← Complex.ratCast_re]
  push_cast; rfl

lemma T (n : ℕ) (h : n ≤ 24) : bernoulli' n = [1, 1/2, 1/6, 0, -1/30, 0, 1/42, 0, -1/30, 0, 5/66, 0,
    -691/2730, 0, 7/6, 0, -3617/510, 0, 43867/798, 0, -174611/330, 0, 854513/138, 0,
    -236364091/2730].getD n 0 := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    rw [bernoulli'_def]
    interval_cases n <;> simp [sum_range_succ, ih] <;> norm_num [Nat.choose]

theorem OMA.solution : OMA.R_mse_3257373_R1.H1 := by
  refine ⟨fun k _ => ?_, fun j => ?_, ?_⟩
  · rw [Z, bernoulli_eq_zero_of_odd ⟨k, rfl⟩ (by omega)]; simp
  · have h := le_hasSum (hasSum_zeta_nat (k := 2 * j + 1) (by omega)) 1 fun _ _ => by positivity
    rw [Even.neg_one_pow ⟨j + 1, by ring⟩, show 2 * (2 * j + 1) = 4 * j + 1 + 1 by ring] at h
    have := pos_of_mul_pos_right ((div_pos_iff_of_pos_right (by positivity)).1 (h.trans_lt' (by simp))) (by positivity)
    rw [Z, Int.floor_lt, Odd.neg_one_pow ⟨2 * j, by ring⟩, neg_one_mul, neg_div]
    simpa using div_pos (by exact_mod_cast this) (by positivity : (0 : ℚ) < (4 * j + 1 : ℕ) + 1)
  · rw [Z, bernoulli, T 24 le_rfl]; norm_num [Int.floor_eq_iff]
