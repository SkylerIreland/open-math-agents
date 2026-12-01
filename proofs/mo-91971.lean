import OMAStatements.S_mo_91971
import Mathlib
open MeasureTheory
open scoped unitInterval
open OMA.S_mo_91971

lemma H {α} [MeasurableSpace α] {μ : Measure α} [IsProbabilityMeasure μ] {h : α → ℝ}
    (hm : AEStronglyMeasurable h μ) (h0 : ∀ x, 0 ≤ h x) (h1 : ∀ x, h x ≤ 1) :
    Integrable h μ ∧ ∫ x, h x ∂μ ≤ 1 := by
  have hi := Integrable.of_bound hm 1 (.of_forall fun x => by simpa [abs_of_nonneg (h0 x)] using h1 x)
  exact ⟨hi, (integral_mono hi (integrable_const 1) h1).trans (by simp)⟩
lemma C (u v : I → ℂ) (hu : Measurable u) (hv : Measurable v)
    (hbu : ∀ x, ‖u x‖ ≤ 1) (hbv : ∀ x, ‖v x‖ ≤ 1) :
    ‖∫ z, u z * v z‖ ^ 2 ≤ (∫ z, ‖u z‖ ^ 2) * (∫ z, ‖v z‖ ^ 2) := by
  have hh := integral_mul_norm_le_Lp_mul_Lq (μ := volume) (p := 2) (q := 2) Real.HolderConjugate.two_two
    (MemLp.of_bound hu.aestronglyMeasurable 1 (.of_forall hbu)) (MemLp.of_bound hv.aestronglyMeasurable 1 (.of_forall hbv))
  norm_num only [Real.rpow_two, one_div] at hh
  rw [← Real.sqrt_eq_rpow, ← Real.sqrt_eq_rpow] at hh
  rw [← Real.sq_sqrt (integral_nonneg fun z => sq_nonneg ‖u z‖),
    ← Real.sq_sqrt (integral_nonneg fun z => sq_nonneg ‖v z‖), ← mul_pow]
  exact pow_le_pow_left₀ (norm_nonneg _) ((norm_integral_le_integral_norm _).trans (by simpa [norm_mul] using hh)) 2
lemma P (f g : I × I → ℂ) (hf : Measurable f) (hg : Measurable g)
    (hbf : ∀ p, ‖f p‖ ≤ 1) (hbg : ∀ p, ‖g p‖ ≤ 1) :
    energy (compose f g) ≤ energy f * energy g := by
  let A : I → ℝ := fun x => ∫ z, ‖f (x,z)‖ ^ 2
  let B : I → ℝ := fun y => ∫ z, ‖g (z,y)‖ ^ 2
  have hf' := (hf.norm.pow_const 2).stronglyMeasurable
  have hg' := (hg.norm.pow_const 2).stronglyMeasurable
  have hB0 (y : I) : 0 ≤ B y := integral_nonneg fun z => sq_nonneg _
  have hA1 (x : I) : A x ≤ 1 := (H (hf'.comp_measurable measurable_prodMk_left).aestronglyMeasurable
    (fun _ => sq_nonneg _) fun z => pow_le_one₀ (norm_nonneg _) (hbf _)).2
  have hB1 (y : I) : B y ≤ 1 := (H (hg'.comp_measurable measurable_prodMk_right).aestronglyMeasurable
    (fun _ => sq_nonneg _) fun z => pow_le_one₀ (norm_nonneg _) (hbg _)).2
  have hc (p : I × I) : ‖compose f g p‖ ^ 2 ≤ A p.1 * B p.2 := C (fun z => f (p.1,z)) (fun z => g (z,p.2))
    (hf.comp measurable_prodMk_left) (hg.comp measurable_prodMk_right) (fun z => hbf _) (fun z => hbg _)
  have hl (p : I × I) : A p.1 * B p.2 ≤ 1 := mul_le_one₀ (hA1 _) (hB0 _) (hB1 _)
  calc energy (compose f g) ≤ ∫ p : I × I, A p.1 * B p.2 ∂(volume.prod volume) :=
        integral_mono (H (h := fun p => ‖compose f g p‖ ^ 2)
          ((((hf.stronglyMeasurable.comp_measurable (measurable_fst.fst.prodMk measurable_snd)).mul
            (hg.stronglyMeasurable.comp_measurable (measurable_snd.prodMk measurable_fst.snd))).integral_prod_right').norm.pow 2).aestronglyMeasurable
          (fun _ => sq_nonneg _) fun p => (hc p).trans (hl p)).1
        (H (((hf'.integral_prod_right'.comp_measurable measurable_fst).mul
          (hg'.integral_prod_left'.comp_measurable measurable_snd))).aestronglyMeasurable
          (fun p => mul_nonneg (integral_nonneg fun z => sq_nonneg _) (hB0 _)) hl).1 hc
    _ = _ := by
      rw [integral_prod_mul]
      congr 1
      exacts [(integral_prod _ (H hf'.aestronglyMeasurable (fun _ => sq_nonneg _) fun p => pow_le_one₀ (norm_nonneg _) (hbf p)).1).symm,
        (integral_prod_symm _ (H hg'.aestronglyMeasurable (fun _ => sq_nonneg _) fun p => pow_le_one₀ (norm_nonneg _) (hbg p)).1).symm]
theorem OMA.solution : type_of% @OMA.S_mo_91971.main := by
  intro f g hf hg hbf hbg
  have E (f : I × I → ℂ) (hf : Measurable f) (hb : ∀ p, ‖f p‖ ≤ 1) : 0 ≤ energy f ∧ energy f ≤ 1 :=
    ⟨integral_nonneg fun _ => sq_nonneg _, (H (hf.norm.pow_const 2).aestronglyMeasurable
      (fun _ => sq_nonneg _) fun p => pow_le_one₀ (norm_nonneg _) (hb p)).2⟩
  obtain ⟨a, b⟩ := E f hf hbf
  obtain ⟨c, d⟩ := E g hg hbg
  have h := P f g hf hg hbf hbg
  exact ⟨h, by constructor <;> nlinarith [mul_nonneg a (sub_nonneg.2 d), mul_nonneg c (sub_nonneg.2 b)]⟩
