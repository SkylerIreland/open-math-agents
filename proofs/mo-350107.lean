import OMAStatements.S_mo_350107
import Mathlib

namespace OMA.Helpers

open Finset OMA.S_mo_350107

def qS1 {k : ℕ} (x0 y0 w : Fin k → Bool) : ℕ :=
  (univ.filter fun j => x0 j ≠ y0 j ∧ w j ≠ x0 j).card

def qS2 {k : ℕ} (x0 y0 w : Fin k → Bool) : ℕ :=
  (univ.filter fun j => x0 j = y0 j ∧ w j ≠ x0 j).card

lemma qS1_lt {k : ℕ} (x0 y0 w : Fin k → Bool) : qS1 x0 y0 w < k + 1 := by
  have := card_le_univ (univ.filter fun j => x0 j ≠ y0 j ∧ w j ≠ x0 j)
  simp only [Fintype.card_fin] at this
  unfold qS1; omega

lemma qS2_lt {k : ℕ} (x0 y0 w : Fin k → Bool) : qS2 x0 y0 w < k + 1 := by
  have := card_le_univ (univ.filter fun j => x0 j = y0 j ∧ w j ≠ x0 j)
  simp only [Fintype.card_fin] at this
  unfold qS2; omega

lemma q_ham_x {k : ℕ} (x0 y0 w : Fin k → Bool) :
    hamming x0 w = qS1 x0 y0 w + qS2 x0 y0 w := by
  unfold hamming qS1 qS2
  rw [← card_union_of_disjoint]
  · congr 1; ext j; simp only [mem_filter, mem_univ, true_and, mem_union]
    cases x0 j <;> cases y0 j <;> cases w j <;> simp
  · exact disjoint_filter.2 fun _ _ h1 h2 => h1.1 h2.1

lemma q_ham_y {k : ℕ} (x0 y0 w : Fin k → Bool) :
    hamming y0 w = hamming x0 y0 - qS1 x0 y0 w + qS2 x0 y0 w := by
  have h1 : hamming y0 w = (univ.filter fun j => x0 j ≠ y0 j ∧ ¬ w j ≠ x0 j).card +
      qS2 x0 y0 w := by
    unfold hamming qS2
    rw [← card_union_of_disjoint]
    · congr 1; ext j; simp only [mem_filter, mem_univ, true_and, mem_union]
      cases x0 j <;> cases y0 j <;> cases w j <;> simp
    · exact disjoint_filter.2 fun _ _ h1 h2 => h1.1 h2.1
  have h2 : (univ.filter fun j => x0 j ≠ y0 j ∧ ¬ w j ≠ x0 j).card + qS1 x0 y0 w =
      hamming x0 y0 := by
    unfold hamming qS1
    rw [← card_union_of_disjoint]
    · congr 1; ext j; simp only [mem_filter, mem_univ, true_and, mem_union]
      tauto
    · exact disjoint_filter.2 fun _ _ h1 h2 => h1.2 h2.2
  omega

lemma q_f {k : ℕ} (D A B : Finset (Fin k)) (x0 : Fin k → Bool) (hA : A ⊆ D) (hB : B ⊆ Dᶜ) :
    (D.filter fun j => (if j ∈ A ∪ B then !x0 j else x0 j) ≠ x0 j) = A ∧
    (Dᶜ.filter fun j => (if j ∈ A ∪ B then !x0 j else x0 j) ≠ x0 j) = B := by
  constructor
  · ext j; simp only [mem_filter, mem_union]
    constructor
    · rintro ⟨hj, h⟩
      by_cases hjA : j ∈ A
      · exact hjA
      · by_cases hjB : j ∈ B
        · exact absurd hj (mem_compl.mp (hB hjB))
        · simp [hjA, hjB] at h
    · intro hjA; refine ⟨hA hjA, ?_⟩; simp [hjA]
  · ext j; simp only [mem_filter, mem_union]
    constructor
    · rintro ⟨hj, h⟩
      by_cases hjB : j ∈ B
      · exact hjB
      · by_cases hjA : j ∈ A
        · exact absurd (hA hjA) (mem_compl.mp hj)
        · simp [hjA, hjB] at h
    · intro hjB; refine ⟨hB hjB, ?_⟩; simp [hjB]

lemma q_blk {k : ℕ} (x0 y0 : Fin k → Bool) (s1 s2 : ℕ) :
    (univ.filter fun w : Fin k → Bool => qS1 x0 y0 w = s1 ∧ qS2 x0 y0 w = s2).card
      = (hamming x0 y0).choose s1 * (k - hamming x0 y0).choose s2 := by
  classical
  set D : Finset (Fin k) := univ.filter fun j => x0 j ≠ y0 j with hDdef
  have hD : hamming x0 y0 = D.card := rfl
  have hDc : k - D.card = Dᶜ.card := by rw [card_compl, Fintype.card_fin]
  have e1 : ∀ w : Fin k → Bool, qS1 x0 y0 w = (D.filter fun j => w j ≠ x0 j).card := by
    intro w; unfold qS1; rw [hDdef, filter_filter]
  have e2 : ∀ w : Fin k → Bool, qS2 x0 y0 w = (Dᶜ.filter fun j => w j ≠ x0 j).card := by
    intro w; unfold qS2; congr 1; ext j
    simp [hDdef]
  rw [hD, hDc, ← card_powersetCard, ← card_powersetCard, ← card_product]
  apply card_nbij' (fun w => (D.filter fun j => w j ≠ x0 j, Dᶜ.filter fun j => w j ≠ x0 j))
    (fun p j => if j ∈ p.1 ∪ p.2 then !x0 j else x0 j)
  · intro w hw
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hw
    simp only [coe_product, Set.mem_prod, mem_coe, mem_powersetCard]
    refine ⟨⟨filter_subset _ _, ?_⟩, ⟨filter_subset _ _, ?_⟩⟩
    · rw [← e1]; exact hw.1
    · rw [← e2]; exact hw.2
  · rintro ⟨A, B⟩ hp
    simp only [coe_product, Set.mem_prod, mem_coe, mem_powersetCard] at hp
    obtain ⟨⟨hA, hA1⟩, ⟨hB, hB2⟩⟩ := hp
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq]
    have := q_f D A B x0 hA hB
    exact ⟨by rw [e1, this.1, hA1], by rw [e2, this.2, hB2]⟩
  · intro w _
    funext j
    simp only [mem_union, mem_filter, mem_compl]
    by_cases hj : j ∈ D <;> by_cases h : w j = x0 j <;> simp [hj, h] <;>
      cases hw : w j <;> cases hx : x0 j <;> simp_all
  · rintro ⟨A, B⟩ hp
    simp only [coe_product, Set.mem_prod, mem_coe, mem_powersetCard] at hp
    obtain ⟨⟨hA, -⟩, ⟨hB, -⟩⟩ := hp
    simp only [Prod.mk.injEq]
    exact q_f D A B x0 hA hB

end OMA.Helpers

open Finset OMA.S_mo_350107 OMA.Helpers in
theorem OMA.solution : type_of% @OMA.S_mo_350107.main := by
  intro m k x y a b c
  classical
  let sig : Blocks m k → Signature m k := fun z i =>
    (⟨qS1 (x i) (y i) (z i), qS1_lt _ _ _⟩,
      ⟨qS2 (x i) (y i) (z i), qS2_lt _ _ _⟩)
  have hfit : ∀ z : Blocks m k,
      Fits (fun i => hamming (x i) (z i)) (fun i => hamming (y i) (z i)) a b c ↔
      Fits (fun i => (sig z i).1.val + (sig z i).2.val)
        (fun i => hamming (x i) (y i) - (sig z i).1.val + (sig z i).2.val) a b c := by
    intro z
    rw [show (fun i => hamming (x i) (z i)) = fun i => (sig z i).1.val + (sig z i).2.val from
      funext fun i => q_ham_x _ _ _, show (fun i => hamming (y i) (z i)) =
      fun i => hamming (x i) (y i) - (sig z i).1.val + (sig z i).2.val from
      funext fun i => q_ham_y _ _ _]
  have hfib : ∀ s : Signature m k, (univ.filter fun z : Blocks m k => sig z = s).card =
      ∏ i, (hamming (x i) (y i)).choose (s i).1.val *
        (k - hamming (x i) (y i)).choose (s i).2.val := by
    intro s
    have : (univ.filter fun z : Blocks m k => sig z = s) =
        Fintype.piFinset (fun i => univ.filter fun w : Fin k → Bool =>
          qS1 (x i) (y i) w = (s i).1.val ∧ qS2 (x i) (y i) w = (s i).2.val) := by
      ext z
      simp only [mem_filter, mem_univ, true_and, Fintype.mem_piFinset]
      exact ⟨fun h i => by rw [← h]; exact ⟨rfl, rfl⟩,
        fun h => funext fun i => Prod.ext (Fin.ext (h i).1) (Fin.ext (h i).2)⟩
    rw [this, Fintype.card_piFinset]
    exact prod_congr rfl (fun i _ => q_blk _ _ _ _)
  unfold answerCount countFromDistances
  rw [card_eq_sum_card_fiberwise (f := sig) (t := univ.filter fun s : Signature m k =>
      Fits (fun i => (s i).1.val + (s i).2.val)
        (fun i => hamming (x i) (y i) - (s i).1.val + (s i).2.val) a b c)]
  · refine sum_congr rfl fun s hs => ?_
    rw [← hfib s]; congr 1; ext z
    simp only [mem_filter, mem_univ, true_and]
    exact ⟨fun h => h.2, fun h => ⟨by rw [hfit, h]; exact (mem_filter.1 hs).2, h⟩⟩
  · intro z hz
    simp only [coe_filter, mem_univ, true_and, Set.mem_ofPred_eq] at hz ⊢
    exact (hfit z).mp hz
