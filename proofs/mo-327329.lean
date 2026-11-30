import OMAStatements.S_mo_327329
import Mathlib

open PowerSeries OMA.S_mo_327329

namespace G7

theorem sm (l : List (List ℕ)) (c : ℕ) (f : List ℕ → ℕ) :
    (l.map (fun x => c + f x)).sum = c * l.length + (l.map f).sum := by
  induction l with
  | nil => simp
  | cons x l ih =>
    simp only [List.map_cons, List.sum_cons, List.length_cons, ih]
    ring

/-- The number of tilings. -/
def t (n : ℕ) : ℕ := (tilings n).length

theorem t0 : t 0 = 1 := rfl

theorem t1 : t 1 = 1 := rfl

theorem ts (n : ℕ) : t (n + 2) = t (n + 1) + t n := by
  simp [t, tilings]

theorem ws (n k : ℕ) : ∀ (l : List ℕ) (s : ℕ), weight (n + k) l (s + k) = weight n l s := by
  intro l
  induction l with
  | nil => intro s; simp [weight]
  | cons x l ih =>
    intro s
    simp only [weight]
    rw [show s + k + x = (s + x) + k by ring, ih (s + x), show n + k - (s + k) = n - s by omega,
      show n + k - (s + k + 1) = n - (s + 1) by omega]

theorem b0 : b 0 = 0 := rfl

theorem b1 : b 1 = 1 := rfl

theorem bs (n : ℕ) :
    b (n + 2) = b (n + 1) + b n + (n + 2) * t (n + 1) + (n + 2) * (n + 1) * t n := by
  have h1 : ∀ l, weight (n + 2) (1 :: l) 0 = (n + 2) + weight (n + 1) l 0 := by
    intro l
    simp only [weight, if_pos rfl]
    rw [show n + 2 = (n + 1) + 1 by ring, show (0 : ℕ) + 1 = 0 + 1 from rfl, ws]
    simp
  have h2 : ∀ l, weight (n + 2) (2 :: l) 0 = (n + 2) * (n + 1) + weight n l 0 := by
    intro l
    simp only [weight]
    rw [if_neg (by norm_num), show (0 : ℕ) + 2 = 0 + 2 from rfl, ws]
    simp
  have hA : ((tilings (n + 1)).map (List.cons 1)).map (fun l => weight (n + 2) l 0) =
      (tilings (n + 1)).map (fun l => (n + 2) + weight (n + 1) l 0) := by
    rw [List.map_map]
    exact List.map_congr_left (fun l _ => h1 l)
  have hB : ((tilings n).map (List.cons 2)).map (fun l => weight (n + 2) l 0) =
      (tilings n).map (fun l => (n + 2) * (n + 1) + weight n l 0) := by
    rw [List.map_map]
    exact List.map_congr_left (fun l _ => h2 l)
  have hT : tilings (n + 2) = (tilings (n + 1)).map (List.cons 1) ++ (tilings n).map (List.cons 2) :=
    rfl
  unfold b
  rw [hT, List.map_append, List.sum_append, hA, hB, sm, sm]
  simp only [t]
  ring

noncomputable def S : PowerSeries ℚ := 1 - X - X ^ 2
noncomputable def T : PowerSeries ℚ := mk fun n => (t n : ℚ)
noncomputable def T1 : PowerSeries ℚ := mk fun n => (n : ℚ) * t n
noncomputable def T2 : PowerSeries ℚ := mk fun n => (n : ℚ) ^ 2 * t n
noncomputable def B : PowerSeries ℚ := mk fun n => (b n : ℚ)

theorem S_mul (F : PowerSeries ℚ) : S * F = F - X * F - X * (X * F) := by
  unfold S
  ring

theorem cS0 (F : PowerSeries ℚ) : coeff 0 (S * F) = coeff 0 F := by
  rw [S_mul, map_sub, map_sub, coeff_zero_X_mul, coeff_zero_X_mul]
  ring

theorem cS1 (F : PowerSeries ℚ) : coeff (0 + 1) (S * F) = coeff (0 + 1) F - coeff 0 F := by
  rw [S_mul, map_sub, map_sub, coeff_succ_X_mul, coeff_succ_X_mul, coeff_zero_X_mul]
  ring

theorem cS2 (F : PowerSeries ℚ) (n : ℕ) :
    coeff (n + 1 + 1) (S * F) = coeff (n + 1 + 1) F - coeff (n + 1) F - coeff n F := by
  rw [S_mul, map_sub, map_sub, coeff_succ_X_mul, coeff_succ_X_mul, coeff_succ_X_mul]

theorem c (m : ℕ) [m.AtLeastTwo] (F : PowerSeries ℚ) k :
    coeff k ((OfNat.ofNat m : PowerSeries ℚ) * F) = OfNat.ofNat m * coeff k F := by
  rw [← map_ofNat (C : ℚ →+* PowerSeries ℚ), coeff_C_mul]

theorem e1 : S * T = 1 := by
  ext n
  rcases n with _ | _ | n
  · rw [cS0]
    simp [T, t0]
  · rw [cS1]
    simp [T, t0, t1]
  · rw [cS2, coeff_one, if_neg (by omega)]
    simp only [T, coeff_mk]
    rw [ts]
    push_cast
    ring

theorem e2 : S * T1 = X * T + 2 * (X * (X * T)) := by
  ext n
  rcases n with _ | _ | n
  · rw [cS0, map_add, c, coeff_zero_X_mul, coeff_zero_X_mul]
    simp [T1]
  · rw [cS1, map_add, c, coeff_succ_X_mul, coeff_succ_X_mul, coeff_zero_X_mul]
    simp [T1, T, t0, t1]
  · rw [cS2, map_add, c, coeff_succ_X_mul, coeff_succ_X_mul, coeff_succ_X_mul]
    simp only [T1, T, coeff_mk]
    rw [ts]
    push_cast
    ring

theorem e3 : S * T2 = X * (2 * T1 + T) + X * (X * (4 * T1 + 4 * T)) := by
  ext n
  rcases n with _ | _ | n
  · rw [cS0, map_add, coeff_zero_X_mul, coeff_zero_X_mul]
    simp [T2]
  · rw [cS1, map_add, coeff_succ_X_mul, coeff_succ_X_mul, coeff_zero_X_mul, map_add, c]
    simp [T2, T1, T, t0, t1]
  · rw [cS2, map_add, coeff_succ_X_mul, coeff_succ_X_mul, coeff_succ_X_mul, map_add, map_add,
      c, c, c]
    simp only [T2, T1, T, coeff_mk]
    rw [ts]
    push_cast
    ring

theorem e4 : S * B = X * (T1 + T) + X * (X * (T2 + 3 * T1 + 2 * T)) := by
  ext n
  rcases n with _ | _ | n
  · rw [cS0, map_add, coeff_zero_X_mul, coeff_zero_X_mul]
    simp [B, b0]
  · rw [cS1, map_add, coeff_succ_X_mul, coeff_succ_X_mul, coeff_zero_X_mul, map_add]
    simp [B, T1, T, b0, b1, t0]
  · rw [cS2, map_add, coeff_succ_X_mul, coeff_succ_X_mul, coeff_succ_X_mul, map_add, map_add,
      map_add, c, c]
    simp only [B, T2, T1, T, coeff_mk]
    rw [bs]
    push_cast
    ring

end G7

open G7 in
theorem OMA.solution : type_of% @OMA.S_mo_327329.main := by
  refine ⟨Polynomial.X + Polynomial.X ^ 2 +
      (Polynomial.X ^ 4 + Polynomial.X ^ 4 + Polynomial.X ^ 4 + Polynomial.X ^ 4 + Polynomial.X ^ 4) -
      (Polynomial.X ^ 5 + Polynomial.X ^ 5 + Polynomial.X ^ 5),
    (1 - Polynomial.X - Polynomial.X ^ 2) ^ 4, ?_, ?_⟩
  · rw [Polynomial.coeff_zero_eq_eval_zero]
    simp
  · have h1 := e1
    have h2 := e2
    have h3 := e3
    have h4 := e4
    simp only [S] at h1 h2 h3 h4
    rw [mul_comm]
    change _ * B = _
    simp only [Polynomial.coe_add, Polynomial.coe_sub, Polynomial.coe_pow, Polynomial.coe_X,
      Polynomial.coe_one]
    linear_combination (1 - X - X ^ 2) ^ 3 * h4 + X ^ 2 * (1 - X - X ^ 2) ^ 2 * h3 +
      (1 - X - X ^ 2) * (X * (1 - X - X ^ 2) + 3 * X ^ 2 * (1 - X - X ^ 2) + 2 * X ^ 3 +
        4 * X ^ 4) * h2 +
      (X * (1 - X - X ^ 2) ^ 2 + 2 * X ^ 2 * (1 - X - X ^ 2) ^ 2 + X ^ 3 * (1 - X - X ^ 2) +
        4 * X ^ 4 * (1 - X - X ^ 2) +
        (X * (1 - X - X ^ 2) + 3 * X ^ 2 * (1 - X - X ^ 2) + 2 * X ^ 3 + 4 * X ^ 4) *
          (X + 2 * X ^ 2)) * h1
