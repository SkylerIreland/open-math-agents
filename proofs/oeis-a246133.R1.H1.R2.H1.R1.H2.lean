import OMAReductions.R_oeis_a246133_R1_H1_R2_H1_R1
import Mathlib

/-!
# `oeis-a246133.R1.H1.R2.H1.R1.H2`

For `p = 16843` and `p = 2124679` we show that `p ^ 5` does not divide `C(2p, p) - 2`,
so `p ^ 6` does not divide it either.

Write `q = p - 1`, `A = (p + 1) * ... * (p + q)` and `B = q!`. From
`C(2p, p) * p! * p! = (2p)! = p! * A * 2p` and `p! = p * B` we get `C(2p, p) * B = 2 * A`.
If `C(2p, p) = 2 (mod p^5)`, then `2 * B = 2 * A (mod p^5)`, and `p` is odd, so `A = B (mod p^5)`.

The kernel computes `A mod p^5` and `B mod p^5` with the loop `run` (fuel recursion on `Nat.rec`).
The walk is split into shards of at most 4096 steps. Each shard `sI_J` is one `decide +kernel`
check from a checkpoint to the next; `adv` turns it into the invariant `Inv`, and the theorems
`tI_J` chain the shards. At the end the two residues differ, which is the contradiction.
-/

namespace OMA.A246133Cert

open Finset
open scoped Nat

/-- `run M c k j a b` multiplies `a` by `c + j, ..., c + j + k - 1` and `b` by `j, ..., j + k - 1`,
reducing modulo `M` at each step. -/
def run (M c : ℕ) : ℕ → ℕ → ℕ → ℕ → ℕ × ℕ :=
  fun k => Nat.rec (motive := fun _ => ℕ → ℕ → ℕ → ℕ × ℕ) (fun _ a b => (a, b))
    (fun _ ih j a b => ih (j + 1) (a * (c + j) % M) (b * j % M)) k

theorem run_zero (M c j a b : ℕ) : run M c 0 j a b = (a, b) := rfl

theorem run_succ (M c k j a b : ℕ) :
    run M c (k + 1) j a b = run M c k (j + 1) (a * (c + j) % M) (b * j % M) := rfl

theorem run_spec (M c : ℕ) : ∀ k j a b : ℕ,
    (run M c k j a b).1 ≡ a * ∏ i ∈ range k, (c + j + i) [MOD M] ∧
    (run M c k j a b).2 ≡ b * ∏ i ∈ range k, (j + i) [MOD M] := by
  intro k
  induction k with
  | zero =>
    intro j a b
    rw [run_zero, prod_range_zero, prod_range_zero, mul_one, mul_one]
    exact ⟨Nat.ModEq.refl a, Nat.ModEq.refl b⟩
  | succ k ih =>
    intro j a b
    rw [run_succ]
    obtain ⟨h1, h2⟩ := ih (j + 1) (a * (c + j) % M) (b * j % M)
    have e1 : ∏ i ∈ range (k + 1), (c + j + i) = (c + j) * ∏ i ∈ range k, (c + (j + 1) + i) := by
      rw [prod_range_succ', add_zero, mul_comm _ (c + j)]
      congr 1
      exact prod_congr rfl (fun i _ => by ring)
    have e2 : ∏ i ∈ range (k + 1), (j + i) = j * ∏ i ∈ range k, (j + 1 + i) := by
      rw [prod_range_succ', add_zero, mul_comm _ j]
      congr 1
      exact prod_congr rfl (fun i _ => by ring)
    rw [e1, e2, ← mul_assoc, ← mul_assoc]
    exact ⟨h1.trans (Nat.ModEq.mul_right _ (Nat.mod_modEq _ _)),
      h2.trans (Nat.ModEq.mul_right _ (Nat.mod_modEq _ _))⟩

/-- After `n` steps of the walk for the prime `c`, `a` is `(c + 1) * ... * (c + n)` and `b` is
`n!`, modulo `M`. -/
def Inv (M c n a b : ℕ) : Prop :=
  a ≡ ∏ i ∈ range n, (c + 1 + i) [MOD M] ∧ b ≡ ∏ i ∈ range n, (1 + i) [MOD M]

theorem inv_zero (M c : ℕ) : Inv M c 0 1 1 := by
  unfold Inv
  rw [prod_range_zero, prod_range_zero]
  exact ⟨Nat.ModEq.refl 1, Nat.ModEq.refl 1⟩

theorem adv {M c n K j n' a b a' b' : ℕ} (hj : j = 1 + n) (hn : n + K = n')
    (h : Inv M c n a b) (hr : run M c K j a b = (a', b')) : Inv M c n' a' b' := by
  subst hj hn
  obtain ⟨s1, s2⟩ := run_spec M c K (1 + n) a b
  rw [hr] at s1 s2
  have q1 : ∏ i ∈ range (n + K), (c + 1 + i) =
      (∏ i ∈ range n, (c + 1 + i)) * ∏ x ∈ range K, (c + (1 + n) + x) := by
    rw [prod_range_add]
    congr 1
    exact prod_congr rfl (fun x _ => by ring)
  have q2 : ∏ i ∈ range (n + K), (1 + i) =
      (∏ i ∈ range n, (1 + i)) * ∏ x ∈ range K, (1 + n + x) := by
    rw [prod_range_add]
    congr 1
    exact prod_congr rfl (fun x _ => by ring)
  unfold Inv
  rw [q1, q2]
  exact ⟨s1.trans (Nat.ModEq.mul_right _ h.1), s2.trans (Nat.ModEq.mul_right _ h.2)⟩

theorem fact_add (p : ℕ) : ∀ m : ℕ, (p + m)! = p ! * ∏ i ∈ range m, (p + 1 + i) := by
  intro m
  induction m with
  | zero => simp
  | succ m ih =>
    rw [← add_assoc, Nat.factorial_succ, ih, prod_range_succ]
    ring

/-- `C(2p, p) * q! = 2 * (p + 1) * ... * (p + q)` for `p = q + 1`. -/
theorem key (p q : ℕ) (hp : p = q + 1) :
    Nat.centralBinom p * ∏ i ∈ range q, (1 + i) = 2 * ∏ i ∈ range q, (p + 1 + i) := by
  have h1 : Nat.centralBinom p * p ! * p ! = (2 * p)! := by
    have h := Nat.choose_mul_factorial_mul_factorial (n := 2 * p) (k := p) (by omega)
    rw [show 2 * p - p = p by omega] at h
    exact h
  have h2 : (p + (q + 1))! = p ! * ((∏ i ∈ range q, (p + 1 + i)) * (p + 1 + q)) := by
    rw [fact_add, prod_range_succ]
  have hq : q ! = ∏ i ∈ range q, (1 + i) := by
    have h := fact_add 0 q
    simpa using h
  have h3 : p ! = p * ∏ i ∈ range q, (1 + i) := by
    rw [hp, Nat.factorial_succ, hq]
  rw [show 2 * p = p + (q + 1) by omega, h2, show p + 1 + q = 2 * p by omega, h3] at h1
  have hB : 0 < ∏ i ∈ range q, (1 + i) := prod_pos (fun i _ => by omega)
  generalize ∏ i ∈ range q, (p + 1 + i) = A at h1 ⊢
  generalize ∏ i ∈ range q, (1 + i) = B at h1 hB ⊢
  have hp0 : 0 < p := by omega
  have hpos : 0 < p * B * p := by positivity
  apply Nat.eq_of_mul_eq_mul_left hpos
  calc p * B * p * (Nat.centralBinom p * B) = Nat.centralBinom p * (p * B) * (p * B) := by ring
    _ = p * B * (A * (2 * p)) := h1
    _ = p * B * p * (2 * A) := by ring

theorem not_dvd (p q M A0 B0 : ℕ) (hp : p = q + 1) (hM : M = p ^ 5) (hodd : Nat.gcd M 2 = 1)
    (h : Inv M p q A0 B0) (hne : ¬ A0 ≡ B0 [MOD M]) : ¬ p ^ 6 ∣ Nat.centralBinom p - 2 := by
  intro hd
  have h5 : M ∣ Nat.centralBinom p - 2 := by
    rw [hM]
    exact (pow_dvd_pow p (by norm_num : 5 ≤ 6)).trans hd
  have h2 : 2 ≤ Nat.centralBinom p := Nat.two_le_centralBinom p (by omega)
  have hc : 2 ≡ Nat.centralBinom p [MOD M] := (Nat.modEq_iff_dvd' h2).mpr h5
  have hk := key p q hp
  have e : 2 * ∏ i ∈ range q, (1 + i) ≡ 2 * ∏ i ∈ range q, (p + 1 + i) [MOD M] := by
    rw [← hk]
    exact hc.mul_right _
  have e2 := Nat.ModEq.cancel_left_of_coprime hodd e
  exact hne ((h.1.trans e2.symm).trans h.2.symm)

/-- `16843 ^ 5`. -/
def M1 : ℕ := 1355492887927563092443
theorem adv' {M c n a b a' b' : ℕ} (K : ℕ) (h : Inv M c n a b)
    (hr : run M c K (1 + n) a b = (a', b') := by decide +kernel) : Inv M c (n + K) a' b' :=
  adv rfl rfl h hr

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t1_0 : Inv M1 16843 4096 1170828776692219047245 208863615044955614644 := adv' 4096 (inv_zero M1 16843)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t1_1 : Inv M1 16843 8192 636332051087098904994 985672654580658955411 := adv' 4096 t1_0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t1_2 : Inv M1 16843 12288 29821300949606227848 519899673670686415822 := adv' 4096 t1_1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t1_3 : Inv M1 16843 16384 94037498888884872229 492522491357937605574 := adv' 4096 t1_2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t1_4 : Inv M1 16843 16842 255092756000738918088 522521531550420813011 := adv' 458 t1_3
/-- `2124679 ^ 5`. -/
def M2 : ℕ := 43297879464872396318067159919399
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_0 : Inv M2 2124679 4096 17800810277488990138149585498297 31438297715249168968303864989504 := adv' 4096 (inv_zero M2 2124679)
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_1 : Inv M2 2124679 8192 4336626774475760453142609189107 35467034187297607550544772076693 := adv' 4096 t2_0
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_2 : Inv M2 2124679 12288 5245760918178512160975421010756 28589845709381874480699310922502 := adv' 4096 t2_1
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_3 : Inv M2 2124679 16384 19279025859724540850004609905648 14247443539300121484159886217296 := adv' 4096 t2_2
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_4 : Inv M2 2124679 20480 42384962529416890314474537660824 5228171746136105527747811516809 := adv' 4096 t2_3
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_5 : Inv M2 2124679 24576 35661260711811397993998768760730 3906884318838602724361170888773 := adv' 4096 t2_4
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_6 : Inv M2 2124679 28672 26371128035803108674091277182363 24394593921462192990746623154354 := adv' 4096 t2_5
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_7 : Inv M2 2124679 32768 22864372950411256171088042910635 18126975409048794859535119147104 := adv' 4096 t2_6
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_8 : Inv M2 2124679 36864 38029758667905570713002182070255 3511537214945439064644614685087 := adv' 4096 t2_7
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_9 : Inv M2 2124679 40960 33897516175964970962671003294072 9865847222877927029620141917563 := adv' 4096 t2_8
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_10 : Inv M2 2124679 45056 3798122447453978437962323381039 6452677027126995606370877419731 := adv' 4096 t2_9
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_11 : Inv M2 2124679 49152 16705373059946971548523869580922 7243518734888116148510952021978 := adv' 4096 t2_10
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_12 : Inv M2 2124679 53248 19374586588241208830614532586407 5166465421547665226332686123737 := adv' 4096 t2_11
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_13 : Inv M2 2124679 57344 10760475225616686314382970194702 9200709846336523429144883177067 := adv' 4096 t2_12
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_14 : Inv M2 2124679 61440 21466469108098111568810133416192 34150870058516602737895675841719 := adv' 4096 t2_13
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_15 : Inv M2 2124679 65536 25259020987776079736730638148655 26227522599776028431921338705065 := adv' 4096 t2_14
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_16 : Inv M2 2124679 69632 19639158764719874888793836339777 26954420070122653030220403923366 := adv' 4096 t2_15
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_17 : Inv M2 2124679 73728 19270741708825325680915771447394 2660378832604306371321223323904 := adv' 4096 t2_16
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_18 : Inv M2 2124679 77824 28399679930473316874031392346918 19352749668995798729851715508534 := adv' 4096 t2_17
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_19 : Inv M2 2124679 81920 17204861204711303364897086380469 650130636263638802648684571889 := adv' 4096 t2_18
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_20 : Inv M2 2124679 86016 6771792587945730298547732319377 23196714355044155819509611566057 := adv' 4096 t2_19
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_21 : Inv M2 2124679 90112 14091806335836572299101045295128 12677260836039908808137014467869 := adv' 4096 t2_20
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_22 : Inv M2 2124679 94208 19079337507025121802895040562773 41886559945470871356311394115983 := adv' 4096 t2_21
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_23 : Inv M2 2124679 98304 31503087066070372638150211189765 34769297513223333464475704832532 := adv' 4096 t2_22
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_24 : Inv M2 2124679 102400 33959864613009798207575650832050 4806767345618213166255317500432 := adv' 4096 t2_23
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_25 : Inv M2 2124679 106496 39553240103471398135714170753358 35179103556330069548908131158458 := adv' 4096 t2_24
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_26 : Inv M2 2124679 110592 1834650329714187792226876510458 16950188746176400782471181088180 := adv' 4096 t2_25
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_27 : Inv M2 2124679 114688 42212834366845365088079410430768 34322446707021731419314883480391 := adv' 4096 t2_26
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_28 : Inv M2 2124679 118784 24964131243340567015704295221154 9522709209708214205401471819748 := adv' 4096 t2_27
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_29 : Inv M2 2124679 122880 29414855402777813053489428855580 37019706195650139008250427886590 := adv' 4096 t2_28
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_30 : Inv M2 2124679 126976 23779058706586335237504013179931 29527677288066518793483740585115 := adv' 4096 t2_29
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_31 : Inv M2 2124679 131072 28674800004221069913992911205723 38829046096687121331671123373580 := adv' 4096 t2_30
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_32 : Inv M2 2124679 135168 12345325801529108406181656749595 9600854513834068637959084898524 := adv' 4096 t2_31
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_33 : Inv M2 2124679 139264 2102864216845549082814152314494 28644291292171037839316276075372 := adv' 4096 t2_32
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_34 : Inv M2 2124679 143360 37412026486031309300584259879177 9583229050888783763530679531410 := adv' 4096 t2_33
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_35 : Inv M2 2124679 147456 39586850617619767954174127243248 22296289353982403438680700860905 := adv' 4096 t2_34
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_36 : Inv M2 2124679 151552 17937645626747097304447607588841 23835780520818636674022837991856 := adv' 4096 t2_35
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_37 : Inv M2 2124679 155648 12917788443505931576782928390922 19845037539087204272920807058975 := adv' 4096 t2_36
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_38 : Inv M2 2124679 159744 13586760298401849707176467262341 15936185703126504337650423581942 := adv' 4096 t2_37
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_39 : Inv M2 2124679 163840 16185342348575255416140128648914 22142665691954705855963928671097 := adv' 4096 t2_38
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_40 : Inv M2 2124679 167936 18756058929631616045555219266095 33087607479809923313717788013438 := adv' 4096 t2_39
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_41 : Inv M2 2124679 172032 35332175552363518848129152676215 12535512968813783494218715729817 := adv' 4096 t2_40
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_42 : Inv M2 2124679 176128 12610191737763398668498818481625 29404523114966899925056190334556 := adv' 4096 t2_41
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_43 : Inv M2 2124679 180224 26470097044355416127946238455562 7786286089453193655958297653112 := adv' 4096 t2_42
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_44 : Inv M2 2124679 184320 23216613911488041656921249364992 11380722584455611795191580140427 := adv' 4096 t2_43
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_45 : Inv M2 2124679 188416 33293412320116162462574135892252 24557578512187098180172398556880 := adv' 4096 t2_44
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_46 : Inv M2 2124679 192512 36654492248715963796396670078791 37399543807793999342454224574666 := adv' 4096 t2_45
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_47 : Inv M2 2124679 196608 14268967250210014246509029275395 33715595988794539365188094735869 := adv' 4096 t2_46
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_48 : Inv M2 2124679 200704 6771877272531486636577090026468 5329908425538833676866731737149 := adv' 4096 t2_47
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_49 : Inv M2 2124679 204800 1497299518877663583007755172466 24429981505102648145470133703810 := adv' 4096 t2_48
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_50 : Inv M2 2124679 208896 28148215237988801470520005449580 40830092313669022079935360669325 := adv' 4096 t2_49
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_51 : Inv M2 2124679 212992 29640300512976184478843782542630 36549135250637739760091122949950 := adv' 4096 t2_50
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_52 : Inv M2 2124679 217088 42845087635266798607017580400305 12961014094167635575063846328347 := adv' 4096 t2_51
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_53 : Inv M2 2124679 221184 10014538820373914642045451848912 37927149909536512175364196154896 := adv' 4096 t2_52
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_54 : Inv M2 2124679 225280 29287126913245619380140718609631 9759102227256267814577760086113 := adv' 4096 t2_53
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_55 : Inv M2 2124679 229376 34648061830164694732919882184681 20706880913117621303558677293592 := adv' 4096 t2_54
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_56 : Inv M2 2124679 233472 2102979902186230915896406651598 26855756976002889124438023835420 := adv' 4096 t2_55
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_57 : Inv M2 2124679 237568 39646199199596602698720520326169 29159228198403755325326969224180 := adv' 4096 t2_56
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_58 : Inv M2 2124679 241664 22018111468170256413599203932415 12212791696009800984620489322596 := adv' 4096 t2_57
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_59 : Inv M2 2124679 245760 40478415665109849148630910593711 14080209341111557187906317578412 := adv' 4096 t2_58
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_60 : Inv M2 2124679 249856 35611270657425139512699058891715 37848153152768258744042012509619 := adv' 4096 t2_59
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_61 : Inv M2 2124679 253952 28417194885225230519594872027438 16939935279476623363970889608974 := adv' 4096 t2_60
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_62 : Inv M2 2124679 258048 28353716277827471323738258351502 11334288490270121778992377884207 := adv' 4096 t2_61
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_63 : Inv M2 2124679 262144 10645753528117806076291635944921 21200266930152513568726122692420 := adv' 4096 t2_62
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_64 : Inv M2 2124679 266240 20160721071664179152392455397476 31274372871012569692226425286620 := adv' 4096 t2_63
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_65 : Inv M2 2124679 270336 23472938249269767545991507472341 26521467868667350842844874273241 := adv' 4096 t2_64
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_66 : Inv M2 2124679 274432 27797406338943180356544748153714 29991176193888686608034588333688 := adv' 4096 t2_65
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_67 : Inv M2 2124679 278528 6320126697012140216549145749001 19887907204438525371355693040710 := adv' 4096 t2_66
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_68 : Inv M2 2124679 282624 18582994828423775308204157398659 35823479681572679765651663911542 := adv' 4096 t2_67
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_69 : Inv M2 2124679 286720 26905446173379839618292949194413 15618238997070971814185209635805 := adv' 4096 t2_68
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_70 : Inv M2 2124679 290816 38653468783265432131470043227059 8520160291309333553379366622226 := adv' 4096 t2_69
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_71 : Inv M2 2124679 294912 39379387966759973462496481881920 39161087274231448788054218581736 := adv' 4096 t2_70
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_72 : Inv M2 2124679 299008 1130086713036606080113954121565 4359934498575177933593162669097 := adv' 4096 t2_71
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_73 : Inv M2 2124679 303104 24842299769783602703546703499672 17578745128475884993202006342748 := adv' 4096 t2_72
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_74 : Inv M2 2124679 307200 18104604948740612447417402549408 15665725464960776236752826731299 := adv' 4096 t2_73
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_75 : Inv M2 2124679 311296 31696093984736555000173560112756 22192434634240220628009915809510 := adv' 4096 t2_74
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_76 : Inv M2 2124679 315392 4884874386345737792388780794572 42567798877975392448873302115131 := adv' 4096 t2_75
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_77 : Inv M2 2124679 319488 26300777510109944421372417557263 6592010620960331060253784366952 := adv' 4096 t2_76
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_78 : Inv M2 2124679 323584 8501700148104013347589224964950 40761859651098216922525702807686 := adv' 4096 t2_77
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_79 : Inv M2 2124679 327680 11889278482335194480916770114653 24640086419205670675300911298382 := adv' 4096 t2_78
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_80 : Inv M2 2124679 331776 15981622617463989932818364408285 10776572087143581214670594148378 := adv' 4096 t2_79
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_81 : Inv M2 2124679 335872 23068519340473100037944404876694 10205232055682455372326047455825 := adv' 4096 t2_80
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_82 : Inv M2 2124679 339968 10329333143275487524179916943429 7410536078554468889126808346499 := adv' 4096 t2_81
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_83 : Inv M2 2124679 344064 29495425792572150391716074047598 24060635903670276868844634044576 := adv' 4096 t2_82
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_84 : Inv M2 2124679 348160 28497942802649688635722643355272 22973963645116447055338890013146 := adv' 4096 t2_83
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_85 : Inv M2 2124679 352256 10070991350778455983848829866897 38171939891490753098529419710816 := adv' 4096 t2_84
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_86 : Inv M2 2124679 356352 15329787379648664793182439109340 10731647249052220712150778384984 := adv' 4096 t2_85
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_87 : Inv M2 2124679 360448 3083394516745935091349120343488 12181052097419596178014649356043 := adv' 4096 t2_86
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_88 : Inv M2 2124679 364544 2713437583714154572074514072752 39736820301997645283525069448920 := adv' 4096 t2_87
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_89 : Inv M2 2124679 368640 10701425787737208357084392794606 28614840831391640779649736516818 := adv' 4096 t2_88
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_90 : Inv M2 2124679 372736 16465349158917283525243487990800 19941244596421301077415464773228 := adv' 4096 t2_89
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_91 : Inv M2 2124679 376832 18530790020104527880615498473383 27776217052454544283823920822010 := adv' 4096 t2_90
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_92 : Inv M2 2124679 380928 3585458898653458689926872015722 38751997921466987488070397809989 := adv' 4096 t2_91
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_93 : Inv M2 2124679 385024 36056024567685881334986000248818 15113445578011384632055623062394 := adv' 4096 t2_92
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_94 : Inv M2 2124679 389120 12387488064786300536035016287722 32405601654236391569402203061305 := adv' 4096 t2_93
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_95 : Inv M2 2124679 393216 42929001706775020510889051133408 3340845232274217465028938918213 := adv' 4096 t2_94
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_96 : Inv M2 2124679 397312 14762106353368698598722205816851 3271582928428598744165737423241 := adv' 4096 t2_95
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_97 : Inv M2 2124679 401408 180539224494282488275580045026 37482726525546727715033183461902 := adv' 4096 t2_96
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_98 : Inv M2 2124679 405504 30957978567446097185970387557836 6664987849340929406808352695744 := adv' 4096 t2_97
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_99 : Inv M2 2124679 409600 42218565473943485051822536363134 42017284838526897988802183360875 := adv' 4096 t2_98
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_100 : Inv M2 2124679 413696 8381379840579843109868242661256 946715991403658932684415376789 := adv' 4096 t2_99
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_101 : Inv M2 2124679 417792 19869436709468941136996050199047 10529091934188540810109607433705 := adv' 4096 t2_100
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_102 : Inv M2 2124679 421888 17593158570910708450321124827288 29208263270315567445110440833465 := adv' 4096 t2_101
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_103 : Inv M2 2124679 425984 31025096563457657918456178376696 27530331030650893846241184513116 := adv' 4096 t2_102
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_104 : Inv M2 2124679 430080 34498337427939783676938637630574 28075890471269827634030217499449 := adv' 4096 t2_103
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_105 : Inv M2 2124679 434176 30688355066240221693498646609795 43064752072409041669784327270978 := adv' 4096 t2_104
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_106 : Inv M2 2124679 438272 15414055653110029770058047676429 29732574682833662518108924672426 := adv' 4096 t2_105
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_107 : Inv M2 2124679 442368 29473738088065165317914780315670 17033232273761880198473853911904 := adv' 4096 t2_106
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_108 : Inv M2 2124679 446464 42173910669825278364230024830108 35352140446778650376932196253336 := adv' 4096 t2_107
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_109 : Inv M2 2124679 450560 32618718570727729452941559632694 15655942717307869741517548741380 := adv' 4096 t2_108
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_110 : Inv M2 2124679 454656 38304739171358229703521585961089 29678424117670644580970856762313 := adv' 4096 t2_109
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_111 : Inv M2 2124679 458752 35552516624055058318897858053116 36884534874589771839568959825438 := adv' 4096 t2_110
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_112 : Inv M2 2124679 462848 9906860556328085831871169286584 16674707628554802624653272224515 := adv' 4096 t2_111
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_113 : Inv M2 2124679 466944 41502687165933477138446762890114 26672104211258062408800061821460 := adv' 4096 t2_112
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_114 : Inv M2 2124679 471040 2760883275181535870781528180967 23883869681088248596629037277194 := adv' 4096 t2_113
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_115 : Inv M2 2124679 475136 29857581024253416040563593284057 36021941660016842227133320125159 := adv' 4096 t2_114
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_116 : Inv M2 2124679 479232 41179406968799552144713494815385 9448821869987816586295680821633 := adv' 4096 t2_115
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_117 : Inv M2 2124679 483328 6234777176221057834426336700867 5783343007117803724897789405229 := adv' 4096 t2_116
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_118 : Inv M2 2124679 487424 1642097398325884748400415070100 10880792752569124723802635572127 := adv' 4096 t2_117
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_119 : Inv M2 2124679 491520 24432319391058654889853700943016 9029830296898536752030548027373 := adv' 4096 t2_118
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_120 : Inv M2 2124679 495616 25828367933765174634366229164593 20302803385676744583504542912675 := adv' 4096 t2_119
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_121 : Inv M2 2124679 499712 24993194572191388736459662338098 28861293752076873166394087226368 := adv' 4096 t2_120
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_122 : Inv M2 2124679 503808 6526408515739659371820352948243 30011993473573958412524474360586 := adv' 4096 t2_121
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_123 : Inv M2 2124679 507904 24889788788452517856380143059617 22468217749712637696823945606923 := adv' 4096 t2_122
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_124 : Inv M2 2124679 512000 41664710023430730903583587901665 2238030864993491960372718645896 := adv' 4096 t2_123
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_125 : Inv M2 2124679 516096 26692883079327598863748727026814 34152792712286841493025449010350 := adv' 4096 t2_124
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_126 : Inv M2 2124679 520192 34141542075797709846655154297656 4522526628940531296843057016634 := adv' 4096 t2_125
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_127 : Inv M2 2124679 524288 29905673079314219769275261508042 20752569288890733176560531466818 := adv' 4096 t2_126
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_128 : Inv M2 2124679 528384 29019843515131897905442258035004 13515530998037958416373446948730 := adv' 4096 t2_127
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_129 : Inv M2 2124679 532480 12194359664155902352977812150640 10283864387802998452733734505191 := adv' 4096 t2_128
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_130 : Inv M2 2124679 536576 38415534885611656924986987880611 12943478184993197450466630116878 := adv' 4096 t2_129
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_131 : Inv M2 2124679 540672 40530584974811082628119125524684 41865324525986972278075958101698 := adv' 4096 t2_130
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_132 : Inv M2 2124679 544768 34441831116025491221199891046685 1436373179942584082234431042244 := adv' 4096 t2_131
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_133 : Inv M2 2124679 548864 24543973276771820597712347853136 41155905375095206751267687465783 := adv' 4096 t2_132
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_134 : Inv M2 2124679 552960 897057689747053389881340354883 20361005949489987735367991687480 := adv' 4096 t2_133
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_135 : Inv M2 2124679 557056 14540740423937002600967479088578 279659192690314432987603698430 := adv' 4096 t2_134
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_136 : Inv M2 2124679 561152 3170409750305778158483423581481 19215714444803493735417342219101 := adv' 4096 t2_135
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_137 : Inv M2 2124679 565248 19518125247594891349591213982084 8492217888019006701141834879807 := adv' 4096 t2_136
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_138 : Inv M2 2124679 569344 38213942972735976397217826585839 11132056289389310279597847395422 := adv' 4096 t2_137
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_139 : Inv M2 2124679 573440 20261275994152412913418327363061 27118528366971342929844972670865 := adv' 4096 t2_138
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_140 : Inv M2 2124679 577536 39987595540362786873160450075579 29114087002596781110626812508751 := adv' 4096 t2_139
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_141 : Inv M2 2124679 581632 39304946998169813734099825673958 34380662474010203654296285463826 := adv' 4096 t2_140
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_142 : Inv M2 2124679 585728 18812525202143615942202146539670 31726538149519546231149307470593 := adv' 4096 t2_141
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_143 : Inv M2 2124679 589824 42832216934910410357331594897256 11171492609149252787895567776538 := adv' 4096 t2_142
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_144 : Inv M2 2124679 593920 27694829559793674844505101960828 2045178859596341014781478472270 := adv' 4096 t2_143
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_145 : Inv M2 2124679 598016 21738580192334084698530335211261 16117475265831027514522546761351 := adv' 4096 t2_144
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_146 : Inv M2 2124679 602112 25826569565455068615644955679625 17511557884405521222911560762179 := adv' 4096 t2_145
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_147 : Inv M2 2124679 606208 24530828895202685617378587096852 10042495742557158463238211957111 := adv' 4096 t2_146
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_148 : Inv M2 2124679 610304 16489028684373046685365546979142 25938877522103692362995464892740 := adv' 4096 t2_147
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_149 : Inv M2 2124679 614400 19161356966998071833356529578750 2334359163594445311955578865599 := adv' 4096 t2_148
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_150 : Inv M2 2124679 618496 10549832725167444234962502852761 10831569318164335714191938285361 := adv' 4096 t2_149
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_151 : Inv M2 2124679 622592 27647005445791982166489241065263 14358079733553084499900536339146 := adv' 4096 t2_150
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_152 : Inv M2 2124679 626688 7917550842725506868114211960822 7979249999531966793985693935687 := adv' 4096 t2_151
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_153 : Inv M2 2124679 630784 23359620756949210107482572124608 16158269592237243570450774763865 := adv' 4096 t2_152
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_154 : Inv M2 2124679 634880 13648323763300416926464572165048 41859759097596333632358367912731 := adv' 4096 t2_153
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_155 : Inv M2 2124679 638976 25628011155965150850200542944717 39428989285852201563473763627885 := adv' 4096 t2_154
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_156 : Inv M2 2124679 643072 33233977026797262667606810590406 28790389653320871086041569478696 := adv' 4096 t2_155
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_157 : Inv M2 2124679 647168 22953775477875801985294039241340 28159376726321239886720228286014 := adv' 4096 t2_156
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_158 : Inv M2 2124679 651264 17318769564430543193234846835325 6621283824988052569602561227391 := adv' 4096 t2_157
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_159 : Inv M2 2124679 655360 12887844529405335532473839818399 8187961183144531137856614059638 := adv' 4096 t2_158
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_160 : Inv M2 2124679 659456 2999810360160617881016089255656 35074587873864153223092790471766 := adv' 4096 t2_159
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_161 : Inv M2 2124679 663552 1724387471162755364879933984613 30559913926617807386550810006705 := adv' 4096 t2_160
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_162 : Inv M2 2124679 667648 36629990762692060935325755236949 31167253582195303590973197504474 := adv' 4096 t2_161
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_163 : Inv M2 2124679 671744 1962561566508417968859985961936 436459753875528325440971159455 := adv' 4096 t2_162
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_164 : Inv M2 2124679 675840 32272374480213112822543870839233 29632976980473653348899279614768 := adv' 4096 t2_163
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_165 : Inv M2 2124679 679936 249494137007075794727245430677 42641599396164842699511041803216 := adv' 4096 t2_164
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_166 : Inv M2 2124679 684032 8038627359899654675817051964519 36835888837579739683804556529767 := adv' 4096 t2_165
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_167 : Inv M2 2124679 688128 12073912294901710511043435493765 26595342373034812019900339238723 := adv' 4096 t2_166
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_168 : Inv M2 2124679 692224 30922165900519099459280484369419 15193859932856278977101160449707 := adv' 4096 t2_167
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_169 : Inv M2 2124679 696320 15059364041617838135860881025822 5575995404458295989018689122976 := adv' 4096 t2_168
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_170 : Inv M2 2124679 700416 14731183575596689654725958259040 21674896094441969014963925437105 := adv' 4096 t2_169
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_171 : Inv M2 2124679 704512 3276225917056246572419258692026 37587967648644436155489267996006 := adv' 4096 t2_170
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_172 : Inv M2 2124679 708608 42982066298665321109882673099572 6679056667636567525821740737748 := adv' 4096 t2_171
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_173 : Inv M2 2124679 712704 9623853613998660837098235635853 18445940478998271268191333245152 := adv' 4096 t2_172
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_174 : Inv M2 2124679 716800 21155026973950401241125299090333 34133560893917438775860733621739 := adv' 4096 t2_173
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_175 : Inv M2 2124679 720896 21730570587956535249531362036773 8708820608662756538916846524850 := adv' 4096 t2_174
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_176 : Inv M2 2124679 724992 39765584473971213420943900018296 14205359173992379105312971687709 := adv' 4096 t2_175
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_177 : Inv M2 2124679 729088 10295457885043884258011784681315 28739322079589572010866992299655 := adv' 4096 t2_176
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_178 : Inv M2 2124679 733184 4670175875165037667704527858755 35093973573759690946414774896073 := adv' 4096 t2_177
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_179 : Inv M2 2124679 737280 8818591074382260225246631664927 26966568532310441576453601496048 := adv' 4096 t2_178
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_180 : Inv M2 2124679 741376 34636598608298569646044595945687 20146777154446123519597626843828 := adv' 4096 t2_179
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_181 : Inv M2 2124679 745472 39228972054357330024864559423342 20777896257714807422534857211009 := adv' 4096 t2_180
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_182 : Inv M2 2124679 749568 7230295474348569289540505250881 4856672269164807007355727920339 := adv' 4096 t2_181
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_183 : Inv M2 2124679 753664 10321285803052524970054521446505 12894702773689636533074240004188 := adv' 4096 t2_182
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_184 : Inv M2 2124679 757760 31844455939734621976084609579022 24608324314547763008354973361328 := adv' 4096 t2_183
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_185 : Inv M2 2124679 761856 29792632913909397620971750717811 23144304944740541944152642822942 := adv' 4096 t2_184
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_186 : Inv M2 2124679 765952 11933488506159106204896096119257 3251356565074230206614492316171 := adv' 4096 t2_185
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_187 : Inv M2 2124679 770048 8999581938169457983706219793165 26752019362843784238020717192584 := adv' 4096 t2_186
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_188 : Inv M2 2124679 774144 19189342266482840701729540544490 23413760771397374078634096679277 := adv' 4096 t2_187
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_189 : Inv M2 2124679 778240 14192228083963456888494825564554 11866479504308115838412906027745 := adv' 4096 t2_188
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_190 : Inv M2 2124679 782336 25099013852409013529419669389507 32581822824023541591451364918844 := adv' 4096 t2_189
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_191 : Inv M2 2124679 786432 14446324417498888344884770102573 24763983806507953805288688486438 := adv' 4096 t2_190
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_192 : Inv M2 2124679 790528 16159375618115225914573623734267 2562715438533949195906836967989 := adv' 4096 t2_191
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_193 : Inv M2 2124679 794624 9943506754273033065890855584463 12101535976541411356898616302297 := adv' 4096 t2_192
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_194 : Inv M2 2124679 798720 18488116897907550641880469334995 21071106468439414285335550119819 := adv' 4096 t2_193
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_195 : Inv M2 2124679 802816 36482920117253822566250577664334 32684876616837391823898335096807 := adv' 4096 t2_194
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_196 : Inv M2 2124679 806912 30840270281788906863527459457943 24849868734664143818900911976727 := adv' 4096 t2_195
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_197 : Inv M2 2124679 811008 15982938671070726865187542280362 13689047584211964048625317003342 := adv' 4096 t2_196
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_198 : Inv M2 2124679 815104 17551458643273532854225916560461 34664726031637697227575162458889 := adv' 4096 t2_197
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_199 : Inv M2 2124679 819200 24867349349421599071577985348278 33184181497690714863144296768329 := adv' 4096 t2_198
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_200 : Inv M2 2124679 823296 6520460862730072126222046596430 37336538065050959042656992213386 := adv' 4096 t2_199
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_201 : Inv M2 2124679 827392 31401022121711918501596265496916 13127503422478548188336449768224 := adv' 4096 t2_200
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_202 : Inv M2 2124679 831488 793523262268235483797014245904 15832101839234347782867847892919 := adv' 4096 t2_201
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_203 : Inv M2 2124679 835584 1875717345766825894261623537980 42969582016963418721350569546262 := adv' 4096 t2_202
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_204 : Inv M2 2124679 839680 29014672681028101797108885993237 12656061019842730756506551672400 := adv' 4096 t2_203
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_205 : Inv M2 2124679 843776 13153142635386459202524360195898 27189283213297414320359230116486 := adv' 4096 t2_204
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_206 : Inv M2 2124679 847872 35214659301532780089672193509712 32030670231696110752315697434453 := adv' 4096 t2_205
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_207 : Inv M2 2124679 851968 2450143082942529969526880540281 9903608670837675448670653368710 := adv' 4096 t2_206
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_208 : Inv M2 2124679 856064 22954876318890775406563855417338 15988408751979718557556188212581 := adv' 4096 t2_207
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_209 : Inv M2 2124679 860160 23077282296037956357187193377360 13065659293131532144708393769900 := adv' 4096 t2_208
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_210 : Inv M2 2124679 864256 22091708697303489563720261030627 21530469401871993728798268084456 := adv' 4096 t2_209
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_211 : Inv M2 2124679 868352 3494471734158247955796506116210 39772141314748380708572211402078 := adv' 4096 t2_210
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_212 : Inv M2 2124679 872448 21288357666215151871040074186461 20029119219317408851928426752552 := adv' 4096 t2_211
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_213 : Inv M2 2124679 876544 15750999185252493827214507372344 2278963526406826680810203033282 := adv' 4096 t2_212
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_214 : Inv M2 2124679 880640 22429207078359120070069908985389 5962978700679522923742333744932 := adv' 4096 t2_213
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_215 : Inv M2 2124679 884736 13405525683989506543639160894039 42295288120205973894366231283086 := adv' 4096 t2_214
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_216 : Inv M2 2124679 888832 23928540517595075809109894190037 43190470096973607871652009914381 := adv' 4096 t2_215
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_217 : Inv M2 2124679 892928 22790225610651709832475066561361 5531664334289928123600625316500 := adv' 4096 t2_216
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_218 : Inv M2 2124679 897024 14823643422918246252393813067911 6242697421627384800186951458304 := adv' 4096 t2_217
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_219 : Inv M2 2124679 901120 29342091192293640727817793636431 30768663397022927147118492603258 := adv' 4096 t2_218
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_220 : Inv M2 2124679 905216 15028826391807944135525417417834 14595662790800151304495340212409 := adv' 4096 t2_219
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_221 : Inv M2 2124679 909312 352462277634606899340988328193 42219412738206870192488030664015 := adv' 4096 t2_220
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_222 : Inv M2 2124679 913408 34104832639767088593544819643122 32770451421233599216040995610796 := adv' 4096 t2_221
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_223 : Inv M2 2124679 917504 9108915120612200308549606394033 37807605575545923195057676327774 := adv' 4096 t2_222
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_224 : Inv M2 2124679 921600 3323198146529063185376703224421 15366708031564311061241794910713 := adv' 4096 t2_223
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_225 : Inv M2 2124679 925696 40598564046745203510613429491742 27745299821542843080073540798415 := adv' 4096 t2_224
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_226 : Inv M2 2124679 929792 32673023809691811034796384601296 37430163833538766464894949606614 := adv' 4096 t2_225
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_227 : Inv M2 2124679 933888 31148709459104930480153743314517 35244277448728231378205404953019 := adv' 4096 t2_226
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_228 : Inv M2 2124679 937984 31137020755347444842657474445024 4057746340979275547147576370137 := adv' 4096 t2_227
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_229 : Inv M2 2124679 942080 41026154700389203514778394978364 34092476259955479797390228538223 := adv' 4096 t2_228
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_230 : Inv M2 2124679 946176 8770960109296885069674061762402 34494782918892455997387794162245 := adv' 4096 t2_229
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_231 : Inv M2 2124679 950272 40450420069690250092731970824384 27617108314329525889816567950998 := adv' 4096 t2_230
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_232 : Inv M2 2124679 954368 16643843451936381606457396301533 5537965640900684847480811587821 := adv' 4096 t2_231
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_233 : Inv M2 2124679 958464 15802969784180833357254053072202 30584505348064260715703509112475 := adv' 4096 t2_232
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_234 : Inv M2 2124679 962560 38370082861172194709542700707727 22189341596081172528100827096016 := adv' 4096 t2_233
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_235 : Inv M2 2124679 966656 23248552087648064636558560077712 33854969335308582211972915537563 := adv' 4096 t2_234
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_236 : Inv M2 2124679 970752 20711149387772033680535522624881 39477859947275878890642425504312 := adv' 4096 t2_235
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_237 : Inv M2 2124679 974848 37595771826840160197667701573430 15591274018583328805161919134265 := adv' 4096 t2_236
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_238 : Inv M2 2124679 978944 20689110022525612958708577699177 15113045035903571656498152624675 := adv' 4096 t2_237
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_239 : Inv M2 2124679 983040 32856609547814544515579040494939 6660403572185810158812204314516 := adv' 4096 t2_238
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_240 : Inv M2 2124679 987136 34695705549589268376336072856114 24601334317042706184855280844231 := adv' 4096 t2_239
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_241 : Inv M2 2124679 991232 37317178710437777671495377447250 41570683510253179559475761089607 := adv' 4096 t2_240
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_242 : Inv M2 2124679 995328 26268821302000459242387462754161 21967771094054977433485553299312 := adv' 4096 t2_241
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_243 : Inv M2 2124679 999424 5424143264283946052341249762528 23063324546531316943346756876047 := adv' 4096 t2_242
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_244 : Inv M2 2124679 1003520 33469063225474023399056860599270 896922914883425189358150724411 := adv' 4096 t2_243
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_245 : Inv M2 2124679 1007616 20016514310404020745030632590977 11470687322218357782182816124189 := adv' 4096 t2_244
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_246 : Inv M2 2124679 1011712 20831644997057980214132878904802 20575792050914627286937780587809 := adv' 4096 t2_245
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_247 : Inv M2 2124679 1015808 42183782273852358802379455436075 30815049879755985390391043773363 := adv' 4096 t2_246
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_248 : Inv M2 2124679 1019904 6716689750312903605351397197061 18934631685427545658272339880042 := adv' 4096 t2_247
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_249 : Inv M2 2124679 1024000 1539415744602395624828960671285 22957567507418889421067181053706 := adv' 4096 t2_248
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_250 : Inv M2 2124679 1028096 42637297352924053142547372953352 41295922559809688702116721159260 := adv' 4096 t2_249
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_251 : Inv M2 2124679 1032192 37278755717961106520459989775349 40558235195479736879257446763114 := adv' 4096 t2_250
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_252 : Inv M2 2124679 1036288 1876368876566313080565972629959 32540143026888164667716252830625 := adv' 4096 t2_251
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_253 : Inv M2 2124679 1040384 4398364888183041222165645504892 31542207809702646767311889922044 := adv' 4096 t2_252
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_254 : Inv M2 2124679 1044480 31985890895522265689539870357534 39420822303990123869805812948929 := adv' 4096 t2_253
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_255 : Inv M2 2124679 1048576 38472403457501259273062608655864 32051540834263376700245234463503 := adv' 4096 t2_254
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_256 : Inv M2 2124679 1052672 11595315580724716533042932419705 42129647116625585274156183244399 := adv' 4096 t2_255
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_257 : Inv M2 2124679 1056768 30782785485561475388750902417043 721182957708601953651854970729 := adv' 4096 t2_256
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_258 : Inv M2 2124679 1060864 2100194820754459367959612598230 38994931327922508643337899439525 := adv' 4096 t2_257
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_259 : Inv M2 2124679 1064960 18722711687660706210560517070717 28699343676588992442915568665109 := adv' 4096 t2_258
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_260 : Inv M2 2124679 1069056 15417307613253187381816295551058 21746798246281554843493307470565 := adv' 4096 t2_259
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_261 : Inv M2 2124679 1073152 4559347850523997254383130311274 13762096218079407283216931191388 := adv' 4096 t2_260
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_262 : Inv M2 2124679 1077248 10989271884997281139502718136224 8417016376956452914384732812590 := adv' 4096 t2_261
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_263 : Inv M2 2124679 1081344 25613665649758847019114196929367 17246072677899851651008507820857 := adv' 4096 t2_262
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_264 : Inv M2 2124679 1085440 27195969532681772096863823638981 3559423241813238001106469440935 := adv' 4096 t2_263
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_265 : Inv M2 2124679 1089536 7399105464130231734329917298286 39119109863258317840328443205480 := adv' 4096 t2_264
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_266 : Inv M2 2124679 1093632 38535278418004923787484605587863 5294795092438961356722985031105 := adv' 4096 t2_265
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_267 : Inv M2 2124679 1097728 33319007679415254627155045122798 29342909006768228067337825044557 := adv' 4096 t2_266
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_268 : Inv M2 2124679 1101824 10011753704014821623662037213975 20152626788648719283247347662534 := adv' 4096 t2_267
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_269 : Inv M2 2124679 1105920 5560900018227620326722775684376 28926920335126113295036822506441 := adv' 4096 t2_268
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_270 : Inv M2 2124679 1110016 17437409023330431952610384950476 15874509019419432069073819740545 := adv' 4096 t2_269
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_271 : Inv M2 2124679 1114112 32559777753819074886136641756378 42322917185404006266174877022233 := adv' 4096 t2_270
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_272 : Inv M2 2124679 1118208 9060259885294831423655534396848 30329519875856916208447052256265 := adv' 4096 t2_271
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_273 : Inv M2 2124679 1122304 35365258482906580435456544248428 2132701504199385591499407894327 := adv' 4096 t2_272
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_274 : Inv M2 2124679 1126400 34398956069709532740996190796356 19322626297783392469642838958874 := adv' 4096 t2_273
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_275 : Inv M2 2124679 1130496 22754490542478804053333833279801 33254911093812203058141108528598 := adv' 4096 t2_274
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_276 : Inv M2 2124679 1134592 9022002256291071378438421394460 30462157248666141933333044407521 := adv' 4096 t2_275
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_277 : Inv M2 2124679 1138688 22180949838892679722302854304764 29975956100837964459178685163162 := adv' 4096 t2_276
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_278 : Inv M2 2124679 1142784 6375207300844862989805714370480 37057328584872462563067695906769 := adv' 4096 t2_277
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_279 : Inv M2 2124679 1146880 5980160603433321912126978682458 20383240705686873450644248579635 := adv' 4096 t2_278
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_280 : Inv M2 2124679 1150976 32145229351443974673659643774050 11160065307510049887210852224702 := adv' 4096 t2_279
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_281 : Inv M2 2124679 1155072 9396435573689312197347891244907 21606401654344433934791201360690 := adv' 4096 t2_280
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_282 : Inv M2 2124679 1159168 12483772233549744835071790824301 41464241044706380664153812838637 := adv' 4096 t2_281
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_283 : Inv M2 2124679 1163264 14234596460079296707721491270406 1619894861728812459619811320320 := adv' 4096 t2_282
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_284 : Inv M2 2124679 1167360 39662389366429171176670804306276 23298847784147597193817838493723 := adv' 4096 t2_283
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_285 : Inv M2 2124679 1171456 3585361120577997185396632857707 5970513503429261206847328457296 := adv' 4096 t2_284
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_286 : Inv M2 2124679 1175552 10237261436370775742140325646053 27508066457524273846816664651162 := adv' 4096 t2_285
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_287 : Inv M2 2124679 1179648 12707781522229644766570495828056 26467828038110494231342690032045 := adv' 4096 t2_286
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_288 : Inv M2 2124679 1183744 9787314764799098719472749207666 4353223057139800771002342732704 := adv' 4096 t2_287
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_289 : Inv M2 2124679 1187840 16823562889610253089728493437142 37491884560541429837984460800173 := adv' 4096 t2_288
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_290 : Inv M2 2124679 1191936 38656560492717135389560665333933 37221252482746154440801613462760 := adv' 4096 t2_289
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_291 : Inv M2 2124679 1196032 43092828852525808058156461545425 3420553707966278629262160340653 := adv' 4096 t2_290
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_292 : Inv M2 2124679 1200128 3133990180418794696135451832864 5065023174097902303250482397022 := adv' 4096 t2_291
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_293 : Inv M2 2124679 1204224 40492737437058712872592276928559 13245062618983190456009926789811 := adv' 4096 t2_292
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_294 : Inv M2 2124679 1208320 40741712099642044556237782238188 28306546582058808177030882993950 := adv' 4096 t2_293
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_295 : Inv M2 2124679 1212416 37984890369594120117142226666834 8232786119428642998979901902243 := adv' 4096 t2_294
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_296 : Inv M2 2124679 1216512 11135665837860086606431019239431 7574660706532384390408561815461 := adv' 4096 t2_295
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_297 : Inv M2 2124679 1220608 5125811093084947373002843057344 1292151554360918735268598698991 := adv' 4096 t2_296
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_298 : Inv M2 2124679 1224704 35291332611890885547710623856477 16158785542021485593898903129085 := adv' 4096 t2_297
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_299 : Inv M2 2124679 1228800 41457993716283444620364432830274 37978980028139928335239133428571 := adv' 4096 t2_298
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_300 : Inv M2 2124679 1232896 22424177566362899169396106709761 30541099355324439804370622825812 := adv' 4096 t2_299
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_301 : Inv M2 2124679 1236992 20236704197839316296921467861552 20779041084642139469029836697335 := adv' 4096 t2_300
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_302 : Inv M2 2124679 1241088 6042861722712455570683689461768 911366102172804302905657668387 := adv' 4096 t2_301
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_303 : Inv M2 2124679 1245184 32508798630412795408176934637961 40838634093685564327048868271428 := adv' 4096 t2_302
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_304 : Inv M2 2124679 1249280 14587724976564070634275766425177 37494466077743796387632453402440 := adv' 4096 t2_303
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_305 : Inv M2 2124679 1253376 39096600278671595650488795622774 30477079589646767498020683286184 := adv' 4096 t2_304
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_306 : Inv M2 2124679 1257472 25582578707731085404680565377220 459785441184721624811956612560 := adv' 4096 t2_305
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_307 : Inv M2 2124679 1261568 15742684101041703720435865631891 17054752250011626968089999618653 := adv' 4096 t2_306
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_308 : Inv M2 2124679 1265664 13205833019943389391896296593551 19624131099967167771899110173721 := adv' 4096 t2_307
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_309 : Inv M2 2124679 1269760 43126391529723237864399864887409 19389269101912428693525425126020 := adv' 4096 t2_308
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_310 : Inv M2 2124679 1273856 5570312569045829603546993315153 13826318006934924118169682915928 := adv' 4096 t2_309
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_311 : Inv M2 2124679 1277952 2916099055814713308736215714131 8809796438921612458524274617994 := adv' 4096 t2_310
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_312 : Inv M2 2124679 1282048 40129498992213727022226026149278 3770465979501566468401370854968 := adv' 4096 t2_311
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_313 : Inv M2 2124679 1286144 4446533847020774862749119992870 20427789880237133443637892217016 := adv' 4096 t2_312
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_314 : Inv M2 2124679 1290240 3609543791115021174211966550267 19793251473124843927568421097634 := adv' 4096 t2_313
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_315 : Inv M2 2124679 1294336 8187861210116675834215976456559 40236737375119343956352865182721 := adv' 4096 t2_314
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_316 : Inv M2 2124679 1298432 1619578056630145625598938121650 7177719056191089439729391031248 := adv' 4096 t2_315
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_317 : Inv M2 2124679 1302528 21333912943436176498820996164945 18589685969967091690167192406571 := adv' 4096 t2_316
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_318 : Inv M2 2124679 1306624 42050527427827346693524125987660 8261397061060386435984999076862 := adv' 4096 t2_317
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_319 : Inv M2 2124679 1310720 40883416671683682867643211022362 8922425364805641298372577598173 := adv' 4096 t2_318
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_320 : Inv M2 2124679 1314816 27630303422666754614890401786819 14443648379329031197316477852310 := adv' 4096 t2_319
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_321 : Inv M2 2124679 1318912 19042062240785491093581662882805 22200584498279271120539770233718 := adv' 4096 t2_320
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_322 : Inv M2 2124679 1323008 30794502277481230834674445650123 25890488820671293238933487154087 := adv' 4096 t2_321
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_323 : Inv M2 2124679 1327104 1920908872811497947602920906148 23082002712589282068071436370485 := adv' 4096 t2_322
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_324 : Inv M2 2124679 1331200 2774042128316269231966803583272 27283912828173021153497953589967 := adv' 4096 t2_323
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_325 : Inv M2 2124679 1335296 27448951545646662506556802702385 42436096417009127556939526778910 := adv' 4096 t2_324
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_326 : Inv M2 2124679 1339392 9570777590507258467937669860003 7274793580642217815966904324758 := adv' 4096 t2_325
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_327 : Inv M2 2124679 1343488 14233965984619633196049875409374 37645193579637741169673491418883 := adv' 4096 t2_326
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_328 : Inv M2 2124679 1347584 8075507650338865303064224027930 10928203916519556090832944319830 := adv' 4096 t2_327
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_329 : Inv M2 2124679 1351680 10279102792977474840165962461286 14690973377288094453596132986796 := adv' 4096 t2_328
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_330 : Inv M2 2124679 1355776 37152954629757585893562322880764 29939533561362929648984580813916 := adv' 4096 t2_329
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_331 : Inv M2 2124679 1359872 32642314419973228973626489626780 24017407618520859809067710213347 := adv' 4096 t2_330
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_332 : Inv M2 2124679 1363968 31172915172763595676633819143801 32100505654799593504706526700580 := adv' 4096 t2_331
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_333 : Inv M2 2124679 1368064 14699138085334600973876857434500 42933790088421415241361670066217 := adv' 4096 t2_332
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_334 : Inv M2 2124679 1372160 27627766163205651487687338512653 1452073705174662990790630379157 := adv' 4096 t2_333
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_335 : Inv M2 2124679 1376256 33103529514905019522635601622843 4280706482869489426098294526457 := adv' 4096 t2_334
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_336 : Inv M2 2124679 1380352 36027190544870622076374789878064 20277092053170848931560053111237 := adv' 4096 t2_335
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_337 : Inv M2 2124679 1384448 17889064888361904911600772685379 28341851831925201705117686329305 := adv' 4096 t2_336
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_338 : Inv M2 2124679 1388544 7884006300545572648481581287363 42904562506604787850429725134922 := adv' 4096 t2_337
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_339 : Inv M2 2124679 1392640 14327733909120901428811199635717 26136406199728403139628213022672 := adv' 4096 t2_338
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_340 : Inv M2 2124679 1396736 31787589710761548889197577688191 20250237160176441127291177480785 := adv' 4096 t2_339
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_341 : Inv M2 2124679 1400832 35338435897820604624199266659272 29371701452124457454392848265751 := adv' 4096 t2_340
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_342 : Inv M2 2124679 1404928 28790164040533649345179738825521 40189028176170105670061241990134 := adv' 4096 t2_341
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_343 : Inv M2 2124679 1409024 29411384320717200101850050640221 6531920822542561748433778386256 := adv' 4096 t2_342
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_344 : Inv M2 2124679 1413120 17961764545065783946032048630684 35428811676122790790233845409276 := adv' 4096 t2_343
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_345 : Inv M2 2124679 1417216 42415462540605620696805856821481 18767312439875759676044600160488 := adv' 4096 t2_344
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_346 : Inv M2 2124679 1421312 12892627393482202103460233384463 19067166661986411094782144231449 := adv' 4096 t2_345
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_347 : Inv M2 2124679 1425408 7171713708968246019227116975752 31827452789040032953025628206829 := adv' 4096 t2_346
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_348 : Inv M2 2124679 1429504 23892972325038721930029503636183 8032549004464792463116422933911 := adv' 4096 t2_347
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_349 : Inv M2 2124679 1433600 3905536101977011816423395168630 17961526060662026686053595013867 := adv' 4096 t2_348
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_350 : Inv M2 2124679 1437696 10840777031428477089772067571555 28217270410583029175142978928074 := adv' 4096 t2_349
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_351 : Inv M2 2124679 1441792 3373499305756063522204811537403 17480919426998254207614156352946 := adv' 4096 t2_350
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_352 : Inv M2 2124679 1445888 17093272933735661895523191949945 19977354717066813680510700857847 := adv' 4096 t2_351
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_353 : Inv M2 2124679 1449984 27169511104695021478037482384635 38033346202112817267155035447427 := adv' 4096 t2_352
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_354 : Inv M2 2124679 1454080 32364860087381545227306153544600 34383139765537510430475900191363 := adv' 4096 t2_353
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_355 : Inv M2 2124679 1458176 28265764299842839088648666566308 38783714795814418080526116643811 := adv' 4096 t2_354
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_356 : Inv M2 2124679 1462272 24425766815304850625012730933707 16450290224430160256813541095136 := adv' 4096 t2_355
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_357 : Inv M2 2124679 1466368 38055179691221670063670062494892 17725102136056118645704110346362 := adv' 4096 t2_356
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_358 : Inv M2 2124679 1470464 27670276630475349507497298147687 30810714464030602989845873268450 := adv' 4096 t2_357
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_359 : Inv M2 2124679 1474560 37094927471716086487729841261685 34486456669607732362082853197772 := adv' 4096 t2_358
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_360 : Inv M2 2124679 1478656 25860536642307146277906659386838 12760404997298332730565688401765 := adv' 4096 t2_359
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_361 : Inv M2 2124679 1482752 29514758901488107644209677316547 24587415662521241424887208914724 := adv' 4096 t2_360
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_362 : Inv M2 2124679 1486848 4412434557028148052966089406423 18913058795796301993319268769725 := adv' 4096 t2_361
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_363 : Inv M2 2124679 1490944 10797001555737592783043993871628 10503376995474359030165738749823 := adv' 4096 t2_362
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_364 : Inv M2 2124679 1495040 11955479551003693058467170955055 21680699261182386366472994684737 := adv' 4096 t2_363
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_365 : Inv M2 2124679 1499136 41455316904486759969606620971515 16583522982489523424781019529448 := adv' 4096 t2_364
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_366 : Inv M2 2124679 1503232 16135387332828374121310454120422 6531846947473457195848658763267 := adv' 4096 t2_365
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_367 : Inv M2 2124679 1507328 27479561455259554410786955559944 37357462791002184844422475890959 := adv' 4096 t2_366
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_368 : Inv M2 2124679 1511424 41997557961081445259490755745743 9652590575540732912770659242386 := adv' 4096 t2_367
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_369 : Inv M2 2124679 1515520 9827985390871259714701610450668 18416545034435029772015158067565 := adv' 4096 t2_368
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_370 : Inv M2 2124679 1519616 12691125402219795575925236486049 899034007087775198995350647427 := adv' 4096 t2_369
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_371 : Inv M2 2124679 1523712 4505450276081447219215684830198 19043672659054614638069663352014 := adv' 4096 t2_370
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_372 : Inv M2 2124679 1527808 1888317977651558907345405525575 26886817723816805398540723483834 := adv' 4096 t2_371
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_373 : Inv M2 2124679 1531904 28519107209496456085834921495819 40163047792256137549582556637251 := adv' 4096 t2_372
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_374 : Inv M2 2124679 1536000 39448273504895117814622918651563 7617507170646842172244563616831 := adv' 4096 t2_373
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_375 : Inv M2 2124679 1540096 26939167513776804091148462864978 7046327962484092599291892462430 := adv' 4096 t2_374
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_376 : Inv M2 2124679 1544192 35068539974011176895037875312868 24558515318737237143987306692023 := adv' 4096 t2_375
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_377 : Inv M2 2124679 1548288 19574457908295828940483601926387 35129449996963537642779813200770 := adv' 4096 t2_376
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_378 : Inv M2 2124679 1552384 14851183619945068926706508289326 27340759438286828620043624706660 := adv' 4096 t2_377
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_379 : Inv M2 2124679 1556480 33177742618409096460422674826371 2450856440425328030042180280562 := adv' 4096 t2_378
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_380 : Inv M2 2124679 1560576 31792241745589752946150912593377 7637888244179385473324632934685 := adv' 4096 t2_379
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_381 : Inv M2 2124679 1564672 12866835049881144294381605320108 12492241162877656016916598988262 := adv' 4096 t2_380
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_382 : Inv M2 2124679 1568768 30758806673494279113929949947008 37615324046793791560592576673509 := adv' 4096 t2_381
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_383 : Inv M2 2124679 1572864 21691207792139494870363735624929 37847577598274047618822855760205 := adv' 4096 t2_382
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_384 : Inv M2 2124679 1576960 18795936616210796177688300413657 42001157599876947041508358406257 := adv' 4096 t2_383
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_385 : Inv M2 2124679 1581056 32170399434714770889914733175694 33196045726736311247292981932893 := adv' 4096 t2_384
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_386 : Inv M2 2124679 1585152 32663623979045870510874239723777 31883286657061927132827854438760 := adv' 4096 t2_385
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_387 : Inv M2 2124679 1589248 1490183614352231771932374917861 28547880359844250613656073462097 := adv' 4096 t2_386
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_388 : Inv M2 2124679 1593344 17116261187342161123273698128677 15867926431360363866535358649436 := adv' 4096 t2_387
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_389 : Inv M2 2124679 1597440 7683389564550870158039087664150 27761517956837445946210496341438 := adv' 4096 t2_388
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_390 : Inv M2 2124679 1601536 31473135843495880899932137533504 42429674047470328360507520884080 := adv' 4096 t2_389
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_391 : Inv M2 2124679 1605632 18766615664981110876394162053927 25128995128384851274391937948817 := adv' 4096 t2_390
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_392 : Inv M2 2124679 1609728 34960598684771986889713049932714 19501096625775580643547779578386 := adv' 4096 t2_391
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_393 : Inv M2 2124679 1613824 10869885631207949280012230510682 4381993693973738082223766711994 := adv' 4096 t2_392
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_394 : Inv M2 2124679 1617920 25366081081585540530637643919309 27791756554332169655133557832720 := adv' 4096 t2_393
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_395 : Inv M2 2124679 1622016 17410000602819894033875390858505 11470857407649716364578598039121 := adv' 4096 t2_394
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_396 : Inv M2 2124679 1626112 12523533324482564389684935388478 5749206530787411238262114777363 := adv' 4096 t2_395
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_397 : Inv M2 2124679 1630208 42228201652942909746458416320326 5859978890704443463086616570616 := adv' 4096 t2_396
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_398 : Inv M2 2124679 1634304 25608990456549737360490686134422 43021664005574873994948105068334 := adv' 4096 t2_397
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_399 : Inv M2 2124679 1638400 37855648248909058130009027009103 35810088302647862883195297878429 := adv' 4096 t2_398
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_400 : Inv M2 2124679 1642496 15797697777823912003287358283629 25299003749490585062800881795629 := adv' 4096 t2_399
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_401 : Inv M2 2124679 1646592 34965159714726142563441133696125 9149467159299182253641840949895 := adv' 4096 t2_400
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_402 : Inv M2 2124679 1650688 12821457881631202824775657383275 37950138502630433498957252061550 := adv' 4096 t2_401
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_403 : Inv M2 2124679 1654784 36135318435898444982408734589463 4630566441929324016444501330724 := adv' 4096 t2_402
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_404 : Inv M2 2124679 1658880 20682425060277742045122232479173 1137279169046292215081174687156 := adv' 4096 t2_403
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_405 : Inv M2 2124679 1662976 30428873743812496610125795867140 29374169046929844826251920277626 := adv' 4096 t2_404
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_406 : Inv M2 2124679 1667072 1166287995657203708564527258624 8245108875010675952237533283926 := adv' 4096 t2_405
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_407 : Inv M2 2124679 1671168 13527693474839845780639102246981 11385178976209753166264428013809 := adv' 4096 t2_406
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_408 : Inv M2 2124679 1675264 547932375731808702656410790819 19114555012745229194498470211438 := adv' 4096 t2_407
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_409 : Inv M2 2124679 1679360 6961562996582300908173755557608 1944243070959127257368148963819 := adv' 4096 t2_408
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_410 : Inv M2 2124679 1683456 30879469206553459783201284640379 5574135270546235339623231378992 := adv' 4096 t2_409
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_411 : Inv M2 2124679 1687552 26783225188513809462189639948079 26398132435102787069799749749596 := adv' 4096 t2_410
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_412 : Inv M2 2124679 1691648 31596548914895029617943075939778 21958591284418230611739097083419 := adv' 4096 t2_411
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_413 : Inv M2 2124679 1695744 37343372080412396943091304087695 32263279496972453425039644830142 := adv' 4096 t2_412
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_414 : Inv M2 2124679 1699840 12008959760308793241377124719267 6283377417160695495248989183811 := adv' 4096 t2_413
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_415 : Inv M2 2124679 1703936 20490508050957226139282802283290 37737511539167707158281116666732 := adv' 4096 t2_414
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_416 : Inv M2 2124679 1708032 21230836925763275126921044242360 6224180422928248362923127134486 := adv' 4096 t2_415
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_417 : Inv M2 2124679 1712128 7979038713206655960603134175032 37411945887778831647859836321468 := adv' 4096 t2_416
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_418 : Inv M2 2124679 1716224 14584279661439104451396672242415 42245054091737164158535150816832 := adv' 4096 t2_417
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_419 : Inv M2 2124679 1720320 5020279867698707751651710545127 26206073549193269248447395010388 := adv' 4096 t2_418
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_420 : Inv M2 2124679 1724416 7710429445033901147136373414019 28224256111897227796848615791934 := adv' 4096 t2_419
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_421 : Inv M2 2124679 1728512 4168049979613958586803742980806 41689981831069762477122726517122 := adv' 4096 t2_420
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_422 : Inv M2 2124679 1732608 41123992865356570166094731807389 19573256032396022032528895882966 := adv' 4096 t2_421
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_423 : Inv M2 2124679 1736704 23457528165382309787999005343821 14558606213314255889243016747087 := adv' 4096 t2_422
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_424 : Inv M2 2124679 1740800 18443251955466847104080361153332 10184620700830847926937070164320 := adv' 4096 t2_423
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_425 : Inv M2 2124679 1744896 25880964785713592277854905667667 32290808509152279011248476717367 := adv' 4096 t2_424
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_426 : Inv M2 2124679 1748992 22476186319717908325197002914900 10519362545135314378036078042408 := adv' 4096 t2_425
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_427 : Inv M2 2124679 1753088 12886238658184356319163189730546 39309512196650090932199374670188 := adv' 4096 t2_426
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_428 : Inv M2 2124679 1757184 16382714736238282161797363937086 34817715734870967896301126891269 := adv' 4096 t2_427
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_429 : Inv M2 2124679 1761280 34252482401897538560213036245613 31642778950138543551823056727168 := adv' 4096 t2_428
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_430 : Inv M2 2124679 1765376 1609272376647881654058157379960 34503491137975019934216335931702 := adv' 4096 t2_429
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_431 : Inv M2 2124679 1769472 33647764135264338840154702223814 3970335289109493850684284941625 := adv' 4096 t2_430
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_432 : Inv M2 2124679 1773568 8865064669036652604271831433617 31100409073320616045998203762514 := adv' 4096 t2_431
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_433 : Inv M2 2124679 1777664 14663341138706053829221422364285 11847734392319748344270666695183 := adv' 4096 t2_432
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_434 : Inv M2 2124679 1781760 9110315844046739949780479013942 6346302728941159567175835596316 := adv' 4096 t2_433
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_435 : Inv M2 2124679 1785856 18828314540694919919130942513138 9798936257982224925284113002236 := adv' 4096 t2_434
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_436 : Inv M2 2124679 1789952 9237837065390407917273070272305 19443829362252249256781567350327 := adv' 4096 t2_435
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_437 : Inv M2 2124679 1794048 26225528846939511503384952739343 706052363368667710655233421987 := adv' 4096 t2_436
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_438 : Inv M2 2124679 1798144 31930237290053105196101352800768 29474745110316905988053845302651 := adv' 4096 t2_437
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_439 : Inv M2 2124679 1802240 31843084461829478871367631642815 29176203975409091630908422948979 := adv' 4096 t2_438
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_440 : Inv M2 2124679 1806336 114498096485444221647465840778 14404679618661974493947985694665 := adv' 4096 t2_439
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_441 : Inv M2 2124679 1810432 37179369173890546993398259471827 13435666321579796676325588165221 := adv' 4096 t2_440
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_442 : Inv M2 2124679 1814528 25786488123274463407637139083191 18402452591988325173601542009695 := adv' 4096 t2_441
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_443 : Inv M2 2124679 1818624 4067927794720949980484845111741 34809426587155445780308902612865 := adv' 4096 t2_442
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_444 : Inv M2 2124679 1822720 36706067014219495232718516861683 12126208955360562207693793542935 := adv' 4096 t2_443
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_445 : Inv M2 2124679 1826816 27227244538583528185875379243426 39761558532208247346384471216519 := adv' 4096 t2_444
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_446 : Inv M2 2124679 1830912 22490428071505882455774437127517 9262193180760675539713396921754 := adv' 4096 t2_445
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_447 : Inv M2 2124679 1835008 6483268805670338070485987412930 2394445369147237590989709417331 := adv' 4096 t2_446
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_448 : Inv M2 2124679 1839104 19577655864077039874254579404059 12166411342759261993971647810303 := adv' 4096 t2_447
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_449 : Inv M2 2124679 1843200 34783859306515527198735364636821 41722123004819427935344494010712 := adv' 4096 t2_448
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_450 : Inv M2 2124679 1847296 9701576648755816443165612548892 14905650256435102640844377712769 := adv' 4096 t2_449
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_451 : Inv M2 2124679 1851392 39574448833414071947522594242518 20554174067233344508294543080562 := adv' 4096 t2_450
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_452 : Inv M2 2124679 1855488 11042000651289747985748142276570 40086103076025618809136003603668 := adv' 4096 t2_451
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_453 : Inv M2 2124679 1859584 41993175829119381581284039238241 26037181311225047213228803720346 := adv' 4096 t2_452
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_454 : Inv M2 2124679 1863680 24102314912473956524916653177873 19681558339864416131382614511799 := adv' 4096 t2_453
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_455 : Inv M2 2124679 1867776 34464966148960438143208308835861 39979810605043581917604315164236 := adv' 4096 t2_454
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_456 : Inv M2 2124679 1871872 31863148665014149500714971008449 36303308238006869338640429634293 := adv' 4096 t2_455
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_457 : Inv M2 2124679 1875968 33825871950242639564647325171136 10664681023772774539409505737969 := adv' 4096 t2_456
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_458 : Inv M2 2124679 1880064 3124817191326457733241542348011 40744244800479055939193127612449 := adv' 4096 t2_457
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_459 : Inv M2 2124679 1884160 37580450815875589330794179417822 33133417482354899364631933335654 := adv' 4096 t2_458
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_460 : Inv M2 2124679 1888256 8262659462151406556229843030478 30047757070275756905686098284185 := adv' 4096 t2_459
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_461 : Inv M2 2124679 1892352 5926869560373259954276734162835 39099689904677632353750802167158 := adv' 4096 t2_460
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_462 : Inv M2 2124679 1896448 23286034221906001722926142972012 29136924998570158969867351020522 := adv' 4096 t2_461
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_463 : Inv M2 2124679 1900544 37476266604936285363670678938985 8678266206541223698218693303717 := adv' 4096 t2_462
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_464 : Inv M2 2124679 1904640 13875783988496157669664077930819 9351394790033694134525295840728 := adv' 4096 t2_463
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_465 : Inv M2 2124679 1908736 6066609919326052851327797898752 29649138814221067892575155762151 := adv' 4096 t2_464
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_466 : Inv M2 2124679 1912832 26043234495636401828259077514354 947280180002597980759881109696 := adv' 4096 t2_465
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_467 : Inv M2 2124679 1916928 32805033044109844542311501700730 33761529114119902756798435732185 := adv' 4096 t2_466
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_468 : Inv M2 2124679 1921024 12805127558378274511945880113999 17726500436455394746648737518340 := adv' 4096 t2_467
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_469 : Inv M2 2124679 1925120 4068945640525465641892075252389 4913865321899996940654826368035 := adv' 4096 t2_468
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_470 : Inv M2 2124679 1929216 42073950482145351619856431110067 10075948326943071133710217338350 := adv' 4096 t2_469
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_471 : Inv M2 2124679 1933312 13686697300545786545805688553227 2003448046984905382575317031188 := adv' 4096 t2_470
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_472 : Inv M2 2124679 1937408 27476689883239804642496110088369 28384327531719018377464402800143 := adv' 4096 t2_471
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_473 : Inv M2 2124679 1941504 804011053118751264197583784290 23176308378159179990193473457225 := adv' 4096 t2_472
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_474 : Inv M2 2124679 1945600 20305902237896610019867501016288 26781218843310872467290659265267 := adv' 4096 t2_473
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_475 : Inv M2 2124679 1949696 3425360201594304407323042983772 28895306654672405007049627296427 := adv' 4096 t2_474
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_476 : Inv M2 2124679 1953792 22530846327968900919702496769444 14262496538744195674971604776091 := adv' 4096 t2_475
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_477 : Inv M2 2124679 1957888 8148783790045897029803404256622 17296383609779954223925345161005 := adv' 4096 t2_476
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_478 : Inv M2 2124679 1961984 29497353770626269908596729199000 11119873136471250432098516728455 := adv' 4096 t2_477
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_479 : Inv M2 2124679 1966080 37285880952901789954546852090357 39903976431973831704717040406004 := adv' 4096 t2_478
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_480 : Inv M2 2124679 1970176 26607642354333350949597487268615 38453088822168375088188330817840 := adv' 4096 t2_479
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_481 : Inv M2 2124679 1974272 36706954435877101080060517431765 31999262707317033043053908884048 := adv' 4096 t2_480
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_482 : Inv M2 2124679 1978368 26997047443496552331934014396609 14944431236910661458445634498674 := adv' 4096 t2_481
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_483 : Inv M2 2124679 1982464 1881712621243892634007857558700 32037880302047173966841507048486 := adv' 4096 t2_482
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_484 : Inv M2 2124679 1986560 37601979844224766479589584934861 5881283357678625588936973742322 := adv' 4096 t2_483
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_485 : Inv M2 2124679 1990656 29981187642673570088682246329755 28259418659063218180108644626584 := adv' 4096 t2_484
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_486 : Inv M2 2124679 1994752 6914792455279159766367913668558 25693132270671055959300924261864 := adv' 4096 t2_485
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_487 : Inv M2 2124679 1998848 30175969131190416400164881042027 25795151638871209048022393184029 := adv' 4096 t2_486
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_488 : Inv M2 2124679 2002944 36719084569244048153508908657601 23953903725305392287783927001704 := adv' 4096 t2_487
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_489 : Inv M2 2124679 2007040 42266049114389716236691680613723 15568121416505108624270653587022 := adv' 4096 t2_488
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_490 : Inv M2 2124679 2011136 39090576894667506765259022454122 31096575611242074615734309076969 := adv' 4096 t2_489
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_491 : Inv M2 2124679 2015232 24463969864684962163379522222976 36975264482825175533730698846969 := adv' 4096 t2_490
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_492 : Inv M2 2124679 2019328 19296709282943409594954367710110 40779326514380507371259070881529 := adv' 4096 t2_491
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_493 : Inv M2 2124679 2023424 15575839483908343638938885772279 14948648848240391081028863056562 := adv' 4096 t2_492
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_494 : Inv M2 2124679 2027520 38225059439934401018062326498866 15170426758956127588180298821601 := adv' 4096 t2_493
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_495 : Inv M2 2124679 2031616 29847677045788547363640939628621 40567438509932781345327748358659 := adv' 4096 t2_494
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_496 : Inv M2 2124679 2035712 26121057891586438528769652956425 43021235892814312326233954886361 := adv' 4096 t2_495
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_497 : Inv M2 2124679 2039808 13947962684569857976504286797633 21577668937407496432872339818751 := adv' 4096 t2_496
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_498 : Inv M2 2124679 2043904 33803647981739394541519090333903 41763202928808823281899159159301 := adv' 4096 t2_497
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_499 : Inv M2 2124679 2048000 29193523631473109525724078756313 11152754477078774712738464091624 := adv' 4096 t2_498
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_500 : Inv M2 2124679 2052096 20534284883836066027865385531406 617677504107158576078595623847 := adv' 4096 t2_499
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_501 : Inv M2 2124679 2056192 3509942660819891928762080998620 21240105880809737845572715098519 := adv' 4096 t2_500
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_502 : Inv M2 2124679 2060288 7059422252443253689779592870660 15659485351884312409262495617226 := adv' 4096 t2_501
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_503 : Inv M2 2124679 2064384 30511345883190983363703828699031 3718909120206128432001822931564 := adv' 4096 t2_502
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_504 : Inv M2 2124679 2068480 23289147002372968215461317324527 34404529834806008784329927964396 := adv' 4096 t2_503
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_505 : Inv M2 2124679 2072576 33970608336819151100991714576380 40322068346860030902387400810614 := adv' 4096 t2_504
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_506 : Inv M2 2124679 2076672 19816752367711260487683803828593 21804510585883088993827506686443 := adv' 4096 t2_505
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_507 : Inv M2 2124679 2080768 20603584548082615226320439973395 21827776825317995835716328419732 := adv' 4096 t2_506
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_508 : Inv M2 2124679 2084864 33353698357034273125225387278052 17458885910438724369095530722948 := adv' 4096 t2_507
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_509 : Inv M2 2124679 2088960 39848598081439992750292019101683 11050333880714138272743710452389 := adv' 4096 t2_508
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_510 : Inv M2 2124679 2093056 22373613046428798936824105013418 33416205536760368105721770967336 := adv' 4096 t2_509
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_511 : Inv M2 2124679 2097152 29126778982932852227361590040531 22612596045988666605470661091677 := adv' 4096 t2_510
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_512 : Inv M2 2124679 2101248 22567152126993139614100774839498 30530591912082637134169924438771 := adv' 4096 t2_511
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_513 : Inv M2 2124679 2105344 42271360246957839282648839969786 34497481186375610015780231877863 := adv' 4096 t2_512
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_514 : Inv M2 2124679 2109440 9601461086738324487264376506875 4034892506162495876228371688699 := adv' 4096 t2_513
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_515 : Inv M2 2124679 2113536 24806286819143288502815162281003 30672952081279591350843063475624 := adv' 4096 t2_514
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_516 : Inv M2 2124679 2117632 43096488670513476277150212287421 19855369969674003765554111347083 := adv' 4096 t2_515
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_517 : Inv M2 2124679 2121728 27332565279752220774457382184572 33934783181511115781723600021080 := adv' 4096 t2_516
set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem t2_518 : Inv M2 2124679 2124678 34816165614395017212486850536681 24620674631675752683628330993976 := adv' 2950 t2_517
end OMA.A246133Cert
open OMA.A246133Cert in
theorem OMA.solution : OMA.R_oeis_a246133_R1_H1_R2_H1_R1.H2 := by
  show ∀ p : ℕ, p = 16843 ∨ p = 2124679 → ¬ p ^ 6 ∣ Nat.centralBinom p - 2
  intro p hp
  rcases hp with rfl | rfl
  · exact not_dvd 16843 16842 M1 255092756000738918088 522521531550420813011 rfl (by unfold M1; norm_num)
      (by unfold M1; norm_num) t1_4 (by unfold M1; decide)
  · exact not_dvd 2124679 2124678 M2 34816165614395017212486850536681 24620674631675752683628330993976 rfl (by unfold M2; norm_num)
      (by unfold M2; norm_num) t2_518 (by unfold M2; decide)
