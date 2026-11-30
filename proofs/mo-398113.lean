import OMAStatements.S_mo_398113
import Mathlib

open Polynomial

noncomputable def OMA.P (r : ℚ) (n : ℕ) := (X + C r) ^ n

theorem OMA.R (r : ℚ) (n k : ℕ) (hk : k ≤ n) : (OMA.P r n).reverse.coeff k = r ^ k * n.choose k := by
  rw [OMA.P, coeff_reverse, natDegree_pow, natDegree_X_add_C, mul_one, revAt_le hk, coeff_X_add_C_pow,
    Nat.sub_sub_self hk, Nat.choose_symm hk]

noncomputable def OMA.f := X * (OMA.P (-14) 20 * (OMA.P 13 25 * OMA.P (-1) 45))

theorem OMA.d : OMA.f.natDegree = 91 := by
  unfold OMA.f OMA.P; compute_degree!

theorem OMA.t : OMA.f.coeff 91 = 1 ∧ OMA.f.coeff 90 = 0 ∧ OMA.f.coeff 89 = -4095 ∧
    OMA.f.coeff 88 = 0 := by
  have h k (hk : k ≤ 91) : OMA.f.coeff (91 - k) = OMA.f.reverse.coeff k := by
    rw [coeff_reverse, OMA.d, revAt_le hk]
  refine ⟨(h 0 ?_).trans ?_, (h 1 ?_).trans ?_, (h 2 ?_).trans ?_, (h 3 ?_).trans ?_⟩ <;>
    norm_num [OMA.f, reverse_mul_of_domain, show (X : ℚ[X]).reverse = 1 by simpa using (reverse_X_mul _).trans (reverse_C (1 : ℚ)), -coeff_zero_reverse, -coeff_one_reverse, coeff_mul, Finset.Nat.antidiagonal_succ, OMA.R,
      Nat.choose_eq_descFactorial_div_factorial, Nat.descFactorial]

theorem OMA.N (p q : ℚ[X]) (r : ℚ) (hp : p.eval r = 0) (hq : q.eval r = 0) : ¬IsCoprime p q :=
  fun ⟨u, v, h⟩ => by simpa [hp, hq] using congrArg (eval r) h

theorem OMA.disproof : ¬ (type_of% @OMA.S_mo_398113.main) := by
  intro h
  obtain ⟨t1, t0, t2, t3⟩ := OMA.t
  refine h ℚ OMA.f 4 (by norm_num) (by rw [OMA.d]; norm_num) ?_ ?_
  · intro j hj1 hj4
    rw [OMA.d]
    interval_cases j
    · exact OMA.N _ _ 0 (by simp [OMA.f]) (by rw [← coeff_zero_eq_eval_zero, coeff_iterate_derivative]; simp [t0])
    · refine OMA.N _ _ 1 (by simp [OMA.f, OMA.P]) ?_
      rw [eval_eq_sum_range' (n := 3) (by have := natDegree_iterate_derivative OMA.f (91 - 2); rw [OMA.d] at this; omega)]
      simp only [Finset.sum_range_succ, Finset.sum_range_zero, coeff_iterate_derivative, zero_add,
        Nat.reduceAdd, Nat.reduceSub, t1, t0, t2, one_pow, mul_one, nsmul_eq_mul]
      rw [(by exact_mod_cast (by decide +kernel : Nat.descFactorial 91 89 = 4095 * Nat.descFactorial 89 89) : (Nat.descFactorial 91 89 : ℚ) = 4095 * Nat.descFactorial 89 89)]; ring
    · exact OMA.N _ _ 0 (by simp [OMA.f]) (by rw [← coeff_zero_eq_eval_zero, coeff_iterate_derivative]; simp [t3])
  · convert (?_ : ({0, 14, -13, 1} : Set (AlgebraicClosure ℚ)).ncard = 4) using 2
    · ext
      rw [mem_rootSet_of_ne fun h => by have := OMA.d; simp_all]
      simp [OMA.f, OMA.P, add_eq_zero_iff_eq_neg]
    · norm_num [Set.ncard_insert_of_notMem, Set.ncard_pair]
