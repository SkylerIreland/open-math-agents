import OMAStatements.S_oeis_a101312

-- Credit: @yhay81
-- Disproof with the Monday the 13ths (d = 13, w = 0). Both sequences have period 400, so a shift k
-- acts as k % 400, and for each residue one of a few fixed years witnesses a mismatch.

open OMA.S_oeis_a101312

theorem OMA.P (y d w : ℕ) : Function.Periodic (fun k => count (1900 + y + k) d w) 400 := fun k => by
  have : isLeap (1900 + y + k + 400) = isLeap (1900 + y + k) := by simp [isLeap, Nat.add_mod]
  have h : daysBeforeYear (1900 + y + k + 400) = daysBeforeYear (1900 + y + k) + 146097 := by
    simp only [daysBeforeYear]; omega
  have : ∀ m, weekday (1900 + y + k + 400) m d = weekday (1900 + y + k) m d := by
    simp [weekday, daysBeforeMonth, monthLength, this, h]; omega
  simp [count, ← add_assoc, this]

theorem OMA.C : ∀ r < 400, (∃ n ∈ [3, 193], 1 ≤ n ∧ count (1900 + n + r) 13 0 ≠ a n) ∧
    ∃ n ∈ [5, 190, 8], 1 ≤ n ∧ a (n + r) ≠ count (1900 + n) 13 0 := by
  decide +kernel

theorem OMA.disproof : ¬ (type_of% @OMA.S_oeis_a101312.main) := fun h => by
  obtain ⟨k, hk | hk⟩ := h 13 0 (by omega) (by omega) (by omega) <;>
  obtain ⟨⟨n, -, h1, h2⟩, m, -, h3, h4⟩ := C (k % 400) (k.mod_lt (by omega)) <;>
  have := (P n 13 0).map_mod_nat k <;>
  have := (P m 13 4).map_mod_nat k <;>
  simp_all [a, ← add_assoc]
