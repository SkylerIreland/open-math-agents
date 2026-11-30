import OMAStatements.S_arxiv_2511_14514

namespace OMA.P_arxiv_2511_14514

open SimpleGraph OMA.S_arxiv_2511_14514

lemma del_adj {n m : ℕ} {S : Set (Sym2 (Fin n ⊕ Fin m))} {a b : Fin n ⊕ Fin m} :
    ((completeBipartiteGraph (Fin n) (Fin m)).deleteEdges S).Adj a b ↔
      (completeBipartiteGraph (Fin n) (Fin m)).Adj a b ∧ s(a, b) ∉ S := by
  simp [deleteEdges_adj]

lemma deg_inl {n m : ℕ} {S : Set (Sym2 (Fin n ⊕ Fin m))} (i : Fin n)
    (hi : ∀ j : Fin m, s(Sum.inl i, Sum.inr j) ∉ S) :
    (((completeBipartiteGraph (Fin n) (Fin m)).deleteEdges S).neighborSet
      (Sum.inl i)).ncard = m := by
  have : ((completeBipartiteGraph (Fin n) (Fin m)).deleteEdges S).neighborSet (Sum.inl i) =
      Set.range Sum.inr := by
    ext (_ | j) <;> simp [hi]
  rw [this, Set.ncard_range_of_injective Sum.inr_injective]
  simp

lemma deg_inr {n m : ℕ} {S : Set (Sym2 (Fin n ⊕ Fin m))} (j : Fin m)
    (hj : ∀ i : Fin n, s(Sum.inl i, Sum.inr j) ∉ S) :
    (((completeBipartiteGraph (Fin n) (Fin m)).deleteEdges S).neighborSet
      (Sum.inr j)).ncard = n := by
  have : ((completeBipartiteGraph (Fin n) (Fin m)).deleteEdges S).neighborSet (Sum.inr j) =
      Set.range Sum.inl := by
    ext (i | _)
    · have := hj i
      rw [Sym2.eq_swap] at this
      simp [this]
    · simp
  rw [this, Set.ncard_range_of_injective Sum.inl_injective]
  simp

/-- With fewer than `n` deleted edges, some left vertex is untouched. -/
lemma exists_free_left {n m : ℕ} {S : Set (Sym2 (Fin n ⊕ Fin m))} (hS : S.ncard < n) :
    ∃ i : Fin n, ∀ j : Fin m, s(Sum.inl i, Sum.inr j) ∉ S := by
  by_contra h
  push Not at h
  choose f hf using h
  have hinj : Function.Injective (fun i : Fin n => s(Sum.inl i, Sum.inr (f i))) := by
    intro a b hab
    simp only [Sym2.eq_iff] at hab
    rcases hab with ⟨h1, -⟩ | ⟨h1, -⟩
    · exact Sum.inl_injective h1
    · exact absurd h1 (by simp)
  have hsub : Set.range (fun i : Fin n => s(Sum.inl i, Sum.inr (f i))) ⊆ S := by
    rintro _ ⟨i, rfl⟩
    exact hf i
  have := Set.ncard_le_ncard hsub (Set.toFinite S)
  rw [Set.ncard_range_of_injective hinj] at this
  simp at this
  omega

lemma exists_free_right {n m : ℕ} {S : Set (Sym2 (Fin n ⊕ Fin m))} (hS : S.ncard < m) :
    ∃ j : Fin m, ∀ i : Fin n, s(Sum.inl i, Sum.inr j) ∉ S := by
  by_contra h
  push Not at h
  choose f hf using h
  have hinj : Function.Injective (fun j : Fin m => s(Sum.inl (f j), Sum.inr j)) := by
    intro a b hab
    simp only [Sym2.eq_iff] at hab
    rcases hab with ⟨-, h1⟩ | ⟨h1, -⟩
    · exact Sum.inr_injective h1
    · exact absurd h1 (by simp)
  have hsub : Set.range (fun j : Fin m => s(Sum.inl (f j), Sum.inr j)) ⊆ S := by
    rintro _ ⟨j, rfl⟩
    exact hf j
  have := Set.ncard_le_ncard hsub (Set.toFinite S)
  rw [Set.ncard_range_of_injective hinj] at this
  simp at this
  omega

theorem main_proof : ∀ n m : ℕ, 1 ≤ n → 1 ≤ m →
    edgeIrregulator (completeBipartiteGraph (Fin n) (Fin m)) = if n = m then n else 0 := by
  intro n m hn hm
  split_ifs with hnm
  · subst hnm
    -- the star at the left vertex `0`
    let a : Fin n := ⟨0, hn⟩
    let T : Set (Sym2 (Fin n ⊕ Fin n)) := Set.range (fun j : Fin n => s(Sum.inl a, Sum.inr j))
    have h1 : Function.Injective (fun j : Fin n => s(Sum.inl a, Sum.inr j)) :=
      fun _ _ h => Sum.inr_injective (Sym2.congr_right.1 h)
    have h2 : T.ncard = n := by
      rw [Set.ncard_range_of_injective h1]; simp
    have h3 : T ⊆ (completeBipartiteGraph (Fin n) (Fin n)).edgeSet := by
      rintro _ ⟨j, rfl⟩
      simp
    have h4 : ∀ i j, s(Sum.inl i, Sum.inr j) ∈ T → i = a := by
      rintro i j ⟨j', hj'⟩
      simp only [Sym2.eq_iff] at hj'
      rcases hj' with ⟨h1, -⟩ | ⟨h1, -⟩
      · exact (Sum.inl_injective h1).symm
      · exact absurd h1 (by simp)
    have h5 : ∀ j : Fin n,
        (((completeBipartiteGraph (Fin n) (Fin n)).deleteEdges T).neighborSet
          (Sum.inr j)).ncard < n := by
      intro j
      have hss : ((completeBipartiteGraph (Fin n) (Fin n)).deleteEdges T).neighborSet
          (Sum.inr j) ⊂ Set.range Sum.inl := by
        refine ⟨?_, fun h => ?_⟩
        · rintro (i | _) hw
          · exact ⟨i, rfl⟩
          · simp at hw
        · have hmem : (Sum.inl a : Fin n ⊕ Fin n) ∈
              ((completeBipartiteGraph (Fin n) (Fin n)).deleteEdges T).neighborSet
                (Sum.inr j) := h ⟨a, rfl⟩
          rw [mem_neighborSet, del_adj, Sym2.eq_swap] at hmem
          exact hmem.2 ⟨j, rfl⟩
      have := Set.ncard_lt_ncard hss (Set.toFinite _)
      rwa [Set.ncard_range_of_injective Sum.inl_injective, Nat.card_eq_fintype_card,
        Fintype.card_fin] at this
    have h6 : LocallyIrregular ((completeBipartiteGraph (Fin n) (Fin n)).deleteEdges T) := by
      intro u v huv
      rcases u with i | j <;> rcases v with i' | j'
      · simp at huv
      · have hi : i ≠ a := by
          intro e
          rw [del_adj, e] at huv
          exact huv.2 ⟨j', rfl⟩
        rw [deg_inl i fun j hj => hi (h4 i j hj)]
        exact (h5 j').ne'
      · have hi : i' ≠ a := by
          intro e
          rw [del_adj, e, Sym2.eq_swap] at huv
          exact huv.2 ⟨j, rfl⟩
        rw [deg_inl i' fun j hj => hi (h4 i' j hj)]
        exact (h5 j).ne
      · simp at huv
    apply le_antisymm
    · exact Nat.sInf_le ⟨T, h3, h2, h6⟩
    · refine le_csInf ⟨n, T, h3, h2, h6⟩ ?_
      rintro k ⟨S, -, rfl, hS⟩
      by_contra hlt
      push Not at hlt
      obtain ⟨i, hi⟩ := exists_free_left hlt
      obtain ⟨j, hj⟩ := exists_free_right (n := n) hlt
      exact hS _ _ (del_adj.2 ⟨by simp, hi j⟩) (by rw [deg_inl i hi, deg_inr j hj])
  · refine Nat.sInf_eq_zero.2 (.inl ⟨∅, Set.empty_subset _, Set.ncard_empty _, ?_⟩)
    intro u v huv
    rcases u with i | j <;> rcases v with i' | j'
    · simp at huv
    · rw [deg_inl i (fun _ h => by simp at h), deg_inr j' (fun _ h => by simp at h)]
      exact fun h => hnm h.symm
    · rw [deg_inl i' (fun _ h => by simp at h), deg_inr j (fun _ h => by simp at h)]
      exact hnm
    · simp at huv

end OMA.P_arxiv_2511_14514

theorem OMA.solution : type_of% @OMA.S_arxiv_2511_14514.main := by
  exact OMA.P_arxiv_2511_14514.main_proof
