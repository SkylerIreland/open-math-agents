import OMAStatements.S_mo_136055

open Matrix OMA.S_mo_136055 MatrixGroups CharZero

theorem OMA.solution : type_of% @OMA.S_mo_136055.main := by
  intro n k _ _
  set D := signMatrix n k
  have hD : D * D = 1 := by
    simp [D, signMatrix, ← diagonal_one]; intro i; split_ifs <;> simp
  have e (A : Matrix (Fin n) (Fin n) ℂ) i j : (D * A * D) i j =
      (if (i : ℕ) < k then 1 else -1) * A i j * if (j : ℕ) < k then 1 else -1 := by
    simp [D, signMatrix, mul_diagonal, diagonal_mul]
  let f (g : SL(n, ℂ)) : SL(n, ℂ) :=
    ⟨D * g * D, by rw [det_mul, det_mul, g.2, mul_one, ← det_mul, hD, det_one]⟩
  have hf : Function.Involutive f := fun g => Subtype.ext (by
    simp [f, mul_assoc, ← mul_assoc D D, hD])
  let θ : SL(n, ℂ) ≃* _ := ⟨⟨f, f, hf, hf⟩, fun a b => Subtype.ext (by
    show D * (a * b : Matrix (Fin n) (Fin n) ℂ) * D = D * a * D * (D * b * D)
    simp [mul_assoc, ← mul_assoc D D, hD])⟩
  have hθ g : (θ g : Matrix (Fin n) (Fin n) ℂ) = D * g * D := rfl
  have key g : θ g = g ↔ g ∈ blockH n k :=
    (Matrix.SpecialLinearGroup.ext_iff _ _).trans <| forall₂_congr fun i j => by
      rw [hθ, e]
      by_cases h : (i : ℕ) < k <;> by_cases h' : (j : ℕ) < k <;> simp [h, h']
  refine ⟨θ, hθ, hf, ⟨fun i j => .C (if (i : ℕ) < k then 1 else -1) * .X (i, j) *
    .C (if (j : ℕ) < k then 1 else -1), fun g i j => by simp [hθ, e]⟩,
    fun g h => (key g).1 h, fun g h => Subgroup.le_normalizer ((key g).2 h)⟩
