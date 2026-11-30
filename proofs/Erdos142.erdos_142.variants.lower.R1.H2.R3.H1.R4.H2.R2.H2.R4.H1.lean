import OMAReductions.R_Erdos142_erdos_142_variants_lower_R1_H2_R3_H1_R4_H2_R2_H2_R4
import Mathlib

open Finset

theorem cov (S U V W E : Finset ℕ) (f g k p q s : ℕ → ℕ) (hE : #E ≤ 2)
    (h : ∀ x ∈ S, p x ∈ U ∧ f (p x) = x ∨ q x ∈ V ∧ g (q x) = x ∨ s x ∈ W ∧ k (s x) = x ∨ x ∈ E) :
    (#S : ℝ) ≤ #(U.filter (f · ∈ S)) + #(V.filter (g · ∈ S)) + #(W.filter (k · ∈ S)) + 2 := by
  have := card_le_card (s := S) (t := (U.filter (f · ∈ S)).image f ∪ (V.filter (g · ∈ S)).image g ∪
    (W.filter (k · ∈ S)).image k ∪ E) fun x hx => by
    rcases h x hx with ⟨a, b⟩ | ⟨a, b⟩ | ⟨a, b⟩ | a
    exacts [mem_union_left _ (mem_union_left _ (mem_union_left _ (mem_image.2 ⟨_, mem_filter.2 ⟨a, by rwa [b]⟩, b⟩))),
      mem_union_left _ (mem_union_left _ (mem_union_right _ (mem_image.2 ⟨_, mem_filter.2 ⟨a, by rwa [b]⟩, b⟩))),
      mem_union_left _ (mem_union_right _ (mem_image.2 ⟨_, mem_filter.2 ⟨a, by rwa [b]⟩, b⟩)), mem_union_right _ a]
  exact_mod_cast this.trans ((card_union_le _ _).trans (add_le_add ((card_union_le _ _).trans (add_le_add
    ((card_union_le _ _).trans (add_le_add card_image_le card_image_le)) card_image_le)) hE))

theorem OMA.solution : OMA.R_Erdos142_erdos_142_variants_lower_R1_H2_R3_H1_R4_H2_R2_H2_R4.H1 := by
  intro N S c0 hN hS hc hT hR
  have e : (#S : ℝ) / N * N = #S := div_mul_cancel₀ _ (by positivity)
  have d : 0 ≤ (#S : ℝ) / N := by positivity
  have k := mul_nonneg d hc.le
  have := cov S (Icc 1 (N / 3)) (Icc 1 (N / 3)) (Icc 1 (N / 3)) (Icc (N - 1) N) (0 * (N / 3) + ·)
    (1 * (N / 3) + ·) (2 * (N / 3) + ·) (·) (· - N / 3) (· - 2 * (N / 3)) (by simp; omega)
    fun x hx => by have := mem_Icc.1 (hS hx); simp only [mem_Icc]; omega
  have := cov S (Icc 1 ((N - 0) / 3)) (Icc 1 ((N - 1) / 3)) (Icc 1 ((N - 2) / 3)) (Icc 1 2)
    (0 + 3 * ·) (1 + 3 * ·) (2 + 3 * ·) (· / 3) (· / 3) (· / 3) (by simp)
    fun x hx => by have := mem_Icc.1 (hS hx); simp only [mem_Icc]; omega
  have := hT 0 (by omega); have := hT 1 (by omega); have := hT 2 (by omega)
  have := hR 0 (by omega); have := hR 1 (by omega); have := hR 2 (by omega)
  have a : 3 * ((N / 3 : ℕ) : ℝ) ≤ N := by exact_mod_cast (by omega : 3 * (N / 3) ≤ N)
  have b : (((N - 0) / 3 : ℕ) : ℝ) + ((N - 1) / 3 : ℕ) + ((N - 2) / 3 : ℕ) ≤ N := by
    exact_mod_cast (by omega : (N - 0) / 3 + (N - 1) / 3 + (N - 2) / 3 ≤ N)
  have c : ∀ u v w : ℕ, u + v ≤ 3 * w → 0 ≤ (#S : ℝ) / N * c0 * (3 * w - u - v) := fun u v w h =>
    mul_nonneg k (by rify at h; linarith)
  have := c ((N - 1) / 3) ((N - 2) / 3) ((N - 0) / 3) (by omega)
  have := c ((N - 0) / 3) ((N - 2) / 3) ((N - 1) / 3) (by omega)
  have := c ((N - 0) / 3) ((N - 1) / 3) ((N - 2) / 3) (by omega)
  have := mul_nonneg d (sub_nonneg.2 a)
  have := mul_nonneg d (sub_nonneg.2 b)
  constructor <;> intro t ht <;> interval_cases t <;> linarith
