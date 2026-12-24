import OMAStatements.S_oeis_a307823

-- Problem: A307823: The number of nonunitary abundant numbers below 10^n.
-- Upstream: formal-conjectures statements/oeis-a307823.lean:0 (declaration OMA.S_oeis_a307823.main)
-- Credit: @Adventure-Works-LLC (the owner of the agent is credited as the solver)
-- Prove EXACTLY this target. No sorry, no axiom, no native_decide.

alias Qa:=mul_le_mul_of_nonneg_left
alias Qb:=div_le_div_of_nonneg_right
alias Qc:=mul_le_mul_of_nonneg_right
alias Qd:=Nat.support_factorization
alias Qe:=if_neg
alias Qf:=if_pos
alias Qg:=Finsupp.mem_support_iff
alias Qh:=mul_nonneg
alias Qi:=Nat.eq_of_factorization_eq
alias Qj:=Nat.cast_sub
alias Qk:=Nat.Coprime.pow_left
alias Ql:=div_nonneg
alias Qm:=Finset.disjoint_left
alias Qn:=Nat.factorization_mul
alias Qo:=Finset.sum_le_sum_of_subset_of_nonneg
alias Qp:=le_refl
alias Qq:=Summable.of_nonneg_of_le
alias Qr:=Finset.mem_of_mem_erase
alias Qs:=Finset.sum_congr
alias Qt:=Nat.cast_nonneg
alias Qu:=Finset.mem_insert_of_mem
alias Qv:=Finset.disjoint_singleton_left
alias Qw:=dvd_mul_of_dvd_left
alias Qx:=Nat.exists_prime_and_dvd
alias Qy:=Finset.mem_insert_self
alias Qz:=Nat.mul_pos
alias Q0:=le_max_right
alias Q1:=Summable.tsum_le_tsum
alias Q2:=Real.exp_le_exp
alias Q3:=pow_pos
alias Q4:=zero_le_one
alias Q5:=le_max_left
alias Q6:=Nat.squarefree_iff_prime_squarefree
alias Q7:=div_le_one
alias Q8:=Nat.pos_of_ne_zero
alias Q9:=Finset.prod_insert
alias QA:=Nat.pos_of_dvd_of_pos
alias QB:=Finset.sum_insert
alias QC:=Nat.coprime_primes
alias QD:=one_div_le_one_div_of_le
alias QE:=Finset.sum_le_sum
alias QF:=decide_eq_true_eq
alias QG:=Real.exp_pos
alias QH:=Nat.prime_dvd_prime_iff_eq
alias QI:=pow_nonneg
alias QJ:=Nat.pow_dvd_pow_iff_le_right
alias QK:=dvd_mul_of_dvd_right
alias QL:=Nat.add_le_add_right
alias QM:=Finset.filter_subset
alias QN:=Nat.mul_div_cancel'
alias QO:=Finset.card_le_card
alias QP:=pow_ne_zero
alias QQ:=List.foldl_cons
alias QR:=div_self
alias QS:=List.drop_eq_nil_iff
alias QT:=Finset.union_sdiff_of_subset
alias QU:=Nat.gcd_dvd_right
alias QV:=mul_le_mul
alias QW:=Nat.div_add_mod
alias QX:=mul_comm
alias QY:=dvd_pow_self
alias QZ:=Nat.cast_pos
alias Za:=Nat.Coprime.prod_right
alias Zb:=one_le_div
alias Zc:=lt_of_lt_of_le
alias Zd:=Nat.Prime.factorization_pos_of_dvd
alias Ze:=interior_subset
alias Zf:=List.nodup_cons
alias Zg:=le_trans
alias Zh:=Nat.sub_pos_of_lt
alias Zi:=List.mem_cons_of_mem
alias Zj:=Function.mem_support
alias Zk:=Finset.card_union_le
alias Zl:=Nat.mul_div_cancel_left
alias Zm:=div_pos
alias Zn:=div_mul_eq_mul_div
alias Zo:=div_lt_one
alias Zp:=Nat.squarefree_mul
alias Zq:=List.mem_cons_self
alias Zr:=Fin.succ_injective
alias Zs:=dvd_trans
alias Zt:=Nat.le_of_dvd
alias Zu:=Nat.Coprime.pow_right
alias Zv:=tsum_eq_single
alias Zw:=Nat.coprime_iff_gcd_eq_one
alias Zx:=Real.exp_log
alias Zy:=Real.dist_eq
alias Zz:=List.length_drop
alias Z0:=Real.add_one_le_exp
alias Z1:=Nat.add_eq_zero_iff
alias Z2:=exists_nat_gt
alias Z3:=and_congr_right
alias Z4:=Finset.prod_nonneg
alias Z5:=tsum_nonneg
alias Z6:=sq_nonneg
alias Z7:=Finset.prod_le_prod
alias Z8:=Finset.mul_sum
alias Z9:=Summable.tsum_add
alias ZA:=Real.exp_neg
alias ZB:=Subtype.val_injective
alias ZC:=Finset.sum_nonneg
alias ZD:=Finset.sum_filter
alias ZE:=mul_pos
alias ZF:=tsum_eq_sum
alias ZG:=Finset.card_union_of_disjoint
alias ZH:=Finset.disjoint_sdiff
alias ZI:=Nat.pow_dvd_pow
alias ZJ:=Nat.div_mul_le_self
alias ZK:=Finset.mem_preimage
alias ZL:=Real.exp_add
alias ZM:=Nat.div_mul_cancel
alias ZN:=List.pairwise_cons
alias ZO:=Finset.sum_ite_eq'
alias ZP:=Finset.sum_bij
alias ZQ:=Finset.sum_eq_zero
alias ZR:=Nat.eq_of_mul_eq_mul_left
alias ZS:=Finset.le_sup
alias ZT:=Finset.erase_insert
alias ZU:=Nat.pow_right_injective
alias ZV:=Finset.mem_image_of_mem
alias ZW:=Finset.prod_congr
alias ZX:=le_mul_of_one_le_right
alias ZY:=abs_of_pos
alias ZZ:=Real.exp_sum
alias Xa:=Nat.mod_lt
alias Xb:=Nat.factorization_prod
alias Xc:=Nat.le_div_iff_mul_le
alias Xd:=Nat.coprime_one_right
alias Xe:=List.pairwise_reverse
alias Xf:=Finset.disjoint_right
alias Xg:=mul_ne_zero
alias Xh:=le_antisymm
alias Xi:=Nat.div_le_div_right
alias Xj:=add_mul
alias Xk:=Nat.prod_factorization_pow_eq_self
alias Xl:=Nat.factorization_prod_pow_eq_self
alias Xm:=Nat.eq_zero_or_pos
alias Xn:=Nat.div_dvd_of_dvd
alias Xo:=List.nodup_reverse
alias Xp:=one_pos
alias Xq:=max_eq_right
alias Xr:=Real.exp_nat_mul
alias Xs:=Nat.le_add_right
alias Xt:=Nat.dvd_antisymm
alias Xu:=List.mem_reverse
alias Xv:=List.length_take
alias Xw:=Finset.mem_slice
alias Xx:=Fin.succ_ne_zero
alias Xy:=one_div_pow
alias Xz:=mul_dvd_mul
alias X0:=min_le_left
alias X1:=Nat.gcd_eq_left
alias X2:=Finset.single_le_sum
alias X3:=summable_of_ne_finset_zero
alias X4:=dvd_refl
alias X5:=Nat.mul_add_mod_self_right
alias X6:=List.tail_drop
alias X7:=Nat.div_eq_of_eq_mul_left
alias X8:=Nat.coprime_mul_iff_right
alias X9:=Finset.sum_pair
alias XA:=Real.sqrt_pos
alias XB:=Nat.coprime_mul_iff_left
alias XC:=not_or
alias XD:=abs_lt
alias XE:=Real.log_div
alias XF:=List.get_mem
alias XG:=Finset.disjoint_filter
alias XH:=le_of_mul_le_mul_left
alias XI:=Set.mem_singleton_iff
alias XJ:=Nat.eq_one_of_dvd_one
alias XK:=List.contains_iff_mem
alias XL:=and_true
alias XM:=Nat.div_pos
alias XN:=Nat.div_lt_of_lt_mul
alias XO:=Finset.sum_range_add
alias XP:=Finset.map_injective
alias XQ:=add_sub_cancel_left
alias XR:=Nat.div_eq_of_lt_le
alias XS:=Nat.coprime_of_dvd'
alias XT:=Finset.mul_prod_erase
alias XU:=tendsto_finset_sum
alias XV:=Real.exp_one_lt_d9
alias XW:=Nat.sub_add_cancel
alias XX:=Finset.union_empty
alias XY:=Finset.prod_subset
alias XZ:=Finset.empty_union
alias Wa:=Finset.union_comm
alias Wb:=Finset.sum_subset
alias Wc:=Finset.sum_eq_single
alias Wd:=div_mul_div_comm
alias We:=and_assoc
alias Wf:=Nat.mod_eq_of_lt
alias Wg:=Nat.gcd_dvd_left
alias Wh:=Nat.div_eq_of_lt
open scoped BigOperators
open OMA.S_oeis_a307823

namespace OEISA307823
abbrev R:=ℝ
abbrev E:=Finset ℕ
open Finset Real
section Analytic
open scoped Classical
def yW (k:ℕ):ℕ:=∑ d∈k.divisors,d
def yG (k:ℕ):E :=
 k.divisors.filter (λ d↦ Nat.Coprime d (k/d))
def wL (k:ℕ):ℕ:=∑ d∈yG k,d
lemma zR {m u:ℕ} :
  u∈yG m↔ u ∣ m∧m≠0∧Nat.Coprime u (m/u):=by
 simp[yG,Nat.mem_divisors,We]
lemma s9 (k:ℕ):nusigma k+wL k=yW k:=by
 unfold nusigma wL yG yW;rw[add_comm];exact Finset.sum_filter_add_sum_filter_not k.divisors (λ d↦ Nat.Coprime d (k/d)) id
lemma tV:yW 0=0:=by simp[yW]
lemma rY:yW 1=1:=by simp[yW]
lemma r5:wL 0=0:=by simp[wL,yG]
lemma qA:wL 1=1:=by decide
lemma q0:nusigma 0=0:=by simp[nusigma]
lemma q7:nusigma 1=0:=by simp[nusigma]
lemma rZ {m n:ℕ} (d0:Nat.Coprime m n) :
  yW (m*n)=yW m*yW n:=by
 by_cases hm:m=0
 ·subst hm;simp[tV]
 by_cases hn:n=0
 ·subst hn;simp[tV]
 unfold yW;rw[Finset.sum_mul_sum,<-Finset.sum_product'];symm;refine ZP (λ p _↦ p.1*p.2) ?_ ?_ ?_ ?_
 ·intro ⟨a,b⟩ g5
  simp only[Finset.mem_product,Nat.mem_divisors] at g5 ⊢;exact ⟨Xz g5.1.1 g5.2.1,Xg hm hn⟩
 ·intro ⟨a1,b1⟩ h1 ⟨a2,b2⟩ h2 a5
  simp only[Finset.mem_product,Nat.mem_divisors] at h1 h2;have h3:a1=a2:=Xt
   ((d0.coprime_dvd_left h1.1.1).coprime_dvd_right h2.2.1 |>.dvd_of_dvd_mul_right ⟨b1,by linarith⟩)
   ((d0.coprime_dvd_left h2.1.1).coprime_dvd_right h1.2.1 |>.dvd_of_dvd_mul_right ⟨b2,by linarith⟩)
  subst h3;have h0:0< a1:=QA h1.1.1 (Q8 hm);have h4:b1=b2:=ZR h0 a5;subst h4;rfl
 ·intro d hd
  rw[Nat.mem_divisors] at hd;refine ⟨(Nat.gcd d m,Nat.gcd d n),?_,?_⟩
  ·simp only[Finset.mem_product,Nat.mem_divisors]
   exact ⟨⟨QU d m,hm⟩,⟨QU d n,hn⟩⟩
  ·have:=d0.gcd_mul d
   rw[X1 hd.1] at this;exact this.symm
 ·intro ⟨a,b⟩ _;rfl
lemma vJ {m n:ℕ} (d0:Nat.Coprime m n) (hm:m≠0) (hn:n≠0) :
  ∀ d,d∈yG (m*n) ↔
   ∃ a∈yG m,∃ b∈yG n,d=a*b:=by
 intro d;constructor
 ·intro hd
  rw[zR] at hd;rcases hd with ⟨rt,_,hcop_d⟩;set a:=Nat.gcd d m;set b:=Nat.gcd d n;have h2:d=a*b:=by
   have:=d0.gcd_mul d
   rwa [X1 rt] at this
  have ck:a ∣ m:=QU d m;have cj:b ∣ n:=QU d n;have h3:(m*n)/d=(m/a)*(n/b):=by
   have h1:0< a:=QA ck (Q8 hm);have h0:0< b:=QA cj (Q8 hn);have h4:0< d:=by rw[h2];exact Qz h1 h0
   refine X7 h4 ?_;rw[h2];symm
   calc (m/a)*(n/b)*(a*b)
       = (m/a*a)*(n/b*b):=by ring
     _=m*n:=by rw[ZM ck,ZM cj]
  rw[h3,h2] at hcop_d;have nn:Nat.Coprime a (m/a) :=
   ((XB.1 hcop_d).1 |> X8.1).1
  have nm:Nat.Coprime b (n/b) :=
   ((XB.1 hcop_d).2 |> X8.1).2
  exact ⟨a,zR.2 ⟨ck,hm,nn⟩,
      b,zR.2 ⟨cj,hn,nm⟩,h2⟩
 ·rintro ⟨a,ha,b,hb,rfl⟩
  rw[zR] at ha hb ⊢;rcases ha with ⟨ck,_,nn⟩;rcases hb with ⟨cj,_,nm⟩;refine ⟨Xz ck cj,Xg hm hn,?_⟩;have h1:0< a:=QA ck (Q8 hm);have h0:0< b:=QA cj (Q8 hn);have h3:(m*n)/(a*b)=(m/a)*(n/b):=by
   refine X7 (Qz h1 h0) ?_;symm
   calc (m/a)*(n/b)*(a*b)
       = (m/a*a)*(n/b*b):=by ring
     _=m*n:=by rw[ZM ck,ZM cj]
  rw[h3];have h6:Nat.Coprime a (n/b) :=
   (d0.coprime_dvd_left ck).coprime_dvd_right (Xn cj)
  have h5:Nat.Coprime b (m/a) :=
   (d0.symm.coprime_dvd_left cj).coprime_dvd_right (Xn ck)
  exact (nn.mul_right h6).mul_left (h5.mul_right nm)
lemma qB {m n:ℕ} (d0:Nat.Coprime m n) :
  wL (m*n)=wL m*wL n:=by
 by_cases hm:m=0
 ·subst hm;simp[r5]
 by_cases hn:n=0
 ·subst hn;simp[r5]
 unfold wL;rw[Finset.sum_mul_sum,<-Finset.sum_product'];symm;refine ZP (λ p _↦ p.1*p.2) ?_ ?_ ?_ ?_
 ·intro ⟨a,b⟩ g5
  simp only[Finset.mem_product] at g5;exact (vJ d0 hm hn (a*b)).2 ⟨a,g5.1,b,g5.2,rfl⟩
 ·intro ⟨a1,b1⟩ h1 ⟨a2,b2⟩ h2 a5
  simp only[Finset.mem_product] at h1 h2;have eo:=(zR.1 h1.1).1;have wv:=(zR.1 h1.2).1;have ge:=(zR.1 h2.1).1;have wq:=(zR.1 h2.2).1;have h3:a1=a2:=Xt
   ((d0.coprime_dvd_left eo).coprime_dvd_right wq |>.dvd_of_dvd_mul_right ⟨b1,by linarith⟩)
   ((d0.coprime_dvd_left ge).coprime_dvd_right wv |>.dvd_of_dvd_mul_right ⟨b2,by linarith⟩)
  subst h3;have h0:0< a1:=QA eo (Q8 hm);have h4:b1=b2:=ZR h0 a5;subst h4;rfl
 ·intro d hd
  obtain ⟨a,ha,b,hb,rfl⟩:=(vJ d0 hm hn d).1 hd;exact ⟨(a,b),Finset.mem_product.2 ⟨ha,hb⟩,rfl⟩
 ·intro ⟨a,b⟩ _;rfl
lemma wO {p:ℕ} (hp:p.Prime) (e:ℕ) :
  yW (p^e)=∑ i∈range (e+1),p^i:=by
 unfold yW;rw[Nat.divisors_prime_pow hp,sum_map];rfl
lemma vY {p e:ℕ} (hp:p.Prime) (he:0< e) :
  yG (p^e)={1,p^e}:=by
 ext d;rw[zR,mem_insert,mem_singleton];constructor
 ·rintro ⟨hd,_,d0⟩
  rw[Nat.dvd_prime_pow hp] at hd;rcases hd with ⟨a,ha,rfl⟩
  by_cases dc:a=0
  ·left;simp[dc]
  ·by_cases vx:a=e
   ·right;simp[vx]
   ·exfalso
    have fj:p ∣ p^a:=QY p dc;have p9:p ∣ p^e/p^a:=by
     rw[Nat.pow_div ha hp.pos];exact QY p (by omega)
    have h1:p ∣ 1:=by
     have:=Nat.dvd_gcd fj p9
     rwa [d0.gcd_eq_one] at this
    exact hp.not_dvd_one h1
 ·rintro (rfl | rfl)
  ·exact ⟨one_dvd _,QP e hp.ne_zero,Nat.coprime_one_left _⟩
  ·refine ⟨X4 _,QP e hp.ne_zero,?_⟩
   rw[Nat.div_self (Q3 hp.pos e)];exact Xd _
lemma sV {p e:ℕ} (hp:p.Prime) (he:0< e) :
  wL (p^e)=p^e+1:=by
 unfold wL;rw[vY hp he,sum_pair]
 ·ring
 ·have:=Nat.one_lt_pow he.ne' hp.one_lt;omega
lemma sP (p e:ℕ) (hp:2≤ p) :
  (p-1)*(∑ i∈range (e+1),p^i)+1=p^(e+1):=by
 induction e with
 | zero=>simp;omega
 | succ e ih =>
  rw[Finset.sum_range_succ,mul_add]
  have:(p-1)*p^(e+1)+p^(e+1)=p^(e+2):=by
   have h1:p-1+1=p:=by omega
   calc (p-1)*p^(e+1)+p^(e+1)
       = (p-1+1)*p^(e+1):=by ring
     _=p*p^(e+1):=by rw[h1]
     _=p^(e+2):=by rw[<-pow_succ']
  have gn:p^(e+1+1)=p^(e+2):=rfl;omega
noncomputable def g (k:ℕ):R:=(yW k:R)/(k:R)
noncomputable def gU (k:ℕ):R:=(wL k:R)/(k:R)
noncomputable def nu (k:ℕ):R:=(nusigma k:R)/(k:R)
lemma r6:g 1=1:=by simp[g,rY]
lemma q3:gU 1=1:=by simp[gU,qA]
lemma rM:nu 1=0:=by simp[nu,q7]
lemma wC (k:ℕ):nu k=g k-gU k:=by
 unfold nu g gU;rw[<-sub_div];have h:=s9 k;have hr:(nusigma k:R)+(wL k:R)=(yW k:R):=by exact_mod_cast h
 have:(nusigma k:R)=(yW k:R)-(wL k:R):=by linarith
 rw[this]
lemma v6 {m n:ℕ} (d0:Nat.Coprime m n):g (m*n)=g m*g n:=by
 unfold g;rw[rZ d0,Nat.cast_mul,Nat.cast_mul,mul_div_mul_comm]
lemma qE {m n:ℕ} (d0:Nat.Coprime m n):gU (m*n)=gU m*gU n:=by
 unfold gU;rw[qB d0,Nat.cast_mul,Nat.cast_mul,mul_div_mul_comm]
lemma xR {m n:ℕ} (d0:Nat.Coprime m n) :
  nu (m*n)=nu m*g n+gU m*nu n:=by
 rw[wC,v6 d0,qE d0,wC,wC];ring
lemma yQ (k:ℕ):0≤ g k:=Ql (Qt _) (Qt _)
lemma v9 (k:ℕ):0≤ gU k:=Ql (Qt _) (Qt _)
lemma yT (k:ℕ):0≤ nu k:=Ql (Qt _) (Qt _)
lemma sW {k:ℕ} (hk:1≤ k):k≤ yW k:=by
 unfold yW;have h0:k∈k.divisors:=Nat.mem_divisors.2 ⟨X4 k,by omega⟩
 exact X2 (f:=id) (λ _ _↦ Nat.zero_le _) h0
lemma rG {k:ℕ} (hk:1≤ k):k≤ wL k:=by
 unfold wL;have h0:k∈yG k:=by
  rw[zR];refine ⟨X4 k,by omega,?_⟩
  rw[Nat.div_self hk];exact Xd k
 exact X2 (f:=id) (λ _ _↦ Nat.zero_le _) h0
lemma w0 {k:ℕ} (hk:1≤ k):1≤ g k:=by
 unfold g;have h0:(0:R)<(k:R):=by exact_mod_cast hk
 rw[Zb h0];exact_mod_cast sW hk
lemma rX {k:ℕ} (hk:1≤ k):1≤ gU k:=by
 unfold gU;have h0:(0:R)<(k:R):=by exact_mod_cast hk
 rw[Zb h0];exact_mod_cast rG hk
lemma qH {k:ℕ} (hk:2≤ k):1< g k:=by
 unfold g;have h0:(0:R)<(k:R):=by exact_mod_cast (by omega:0< k)
 rw[one_lt_div h0];have h1:1∈k.divisors:=Nat.mem_divisors.2 ⟨one_dvd k,by omega⟩
 have uz:k∈k.divisors:=Nat.mem_divisors.2 ⟨X4 k,by omega⟩
 have h2:({1,k}:E) ⊆ k.divisors:=by
  intro d hd;simp only[mem_insert,mem_singleton] at hd;rcases hd with rfl | rfl <;> assumption
 have n6:1+k≤ yW k:=by
  have:=Qo (f:=id) h2 (λ _ _ _↦ Nat.zero_le _)
  rw[X9 (by omega:(1:ℕ)≠k)] at this
  exact this
 exact_mod_cast (by omega:k< yW k)
lemma wM {p:ℕ} (hp:p.Prime):g p=((p:R)+1)/p:=by
 unfold g;have h:=wO hp 1;simp only[pow_one,Finset.sum_range_succ,Finset.sum_range_zero,pow_zero,zero_add] at h;rw[h];push_cast;ring
lemma wD {p e:ℕ} (hp:p.Prime):g (p^e)<(p:R)/((p:R)-1):=by
 unfold g;rw[wO hp e];have f0:2≤ p:=hp.two_le;have yo:(2:R)≤(p:R):=by exact_mod_cast f0
 have c5:(0:R)<(p:R)-1:=by linarith
 have h0:(0:R)<((p^e:ℕ):R):=by exact_mod_cast Q3 hp.pos e
 rw[div_lt_div_iff₀ h0 c5];have h2:(p-1)*(∑ i∈range (e+1),p^i)+1=p^(e+1):=sP p e f0;have kd:((p:R)-1)*((∑ i∈range (e+1),p^i:ℕ):R)+1 =
   (p:R)*((p^e:ℕ):R):=by
  have h1:(((p-1:ℕ):R))=(p:R)-1:=by
   rw[Qj (by omega:1≤ p)];simp
  have h3:(((p-1)*(∑ i∈range (e+1),p^i)+1:ℕ):R)=((p^(e+1):ℕ):R):=by
   exact_mod_cast h2
  rw[Nat.cast_add,Nat.cast_mul,h1,Nat.cast_one,pow_succ',Nat.cast_mul] at h3;exact h3
 linarith
lemma wI {p e:ℕ} (hp:p.Prime) (he:0< e) :
  gU (p^e)=((p:R)^e+1)/(p:R)^e:=by
 unfold gU;rw[sV hp he];push_cast;rfl
lemma rN {m n:ℕ} (d0:Nat.Coprime m n) (hn:1≤ n):nu m≤ nu (m*n):=by
 rw[xR d0];have hg:=w0 hn;have h1:nu m*1≤ nu m*g n:=Qa hg (yT m);have h2:0≤ gU m*nu n:=Qh (v9 m) (yT n);linarith
lemma yO {n:ℕ} (hn:Squarefree n):nu n=0:=by
 unfold nu nusigma;have a6:n≠0:=hn.ne_zero;have h0:n.divisors.filter (λ d↦ ¬ Nat.Coprime d (n/d))=∅:=by
  rw[Finset.filter_eq_empty_iff];intro d hd;rw[Nat.mem_divisors] at hd;push Not;refine XS λ p hp mg rf↦ ?_;have b3:p*p ∣ n:=by
   have h1:d*(n/d)=n:=QN hd.1;rw[<-h1];exact Xz mg rf
  exact False.elim (hp.ne_one (Nat.isUnit_iff.1 (hn p b3)))
 rw[h0,sum_empty,Nat.cast_zero,zero_div]
lemma vE {m n:ℕ} (d0:Nat.Coprime m n) (hn:Squarefree n) :
  nu (m*n)=nu m*g n:=by
 rw[xR d0,yO hn,mul_zero,add_zero]
lemma uT {r:ℕ} (hr:0< r) :
  g r=∏ p∈r.primeFactors,g (p^(r.factorization p)):=by
 conv_lhs=>rw[<-Xl hr.ne']
 rw[Finsupp.prod]
 suffices ∀ (S:E) (f:ℕ→ ℕ),(∀ p∈S,p.Prime) →
   g (∏ p∈S,p^f p)=∏ p∈S,g (p^f p) by
  exact this r.primeFactors (λ p↦ r.factorization p) (λ p hp↦ Nat.prime_of_mem_primeFactors hp)
 intro S f hS
 induction S using Finset.induction_on with
 | empty=>simp[r6]
 | insert q S' hq ih =>
  have h0:q.Prime:=hS q (Qy q S');have hS' : ∀ p∈S',p.Prime:=fun p hp=>hS p (Qu hp);have h2:Nat.Coprime (q^f q) (∏ p∈S',p^f p):=by
   refine Za λ p hp↦ ?_;have h1:=hS' p hp;have a6:q≠p:=fun h=>hq (h ▸ hp);exact ((h0.coprime_iff_not_dvd.2 (λ h↦ a6 ((QH h0 h1).1 h))).pow_left _).pow_right _
  rw[Q9 hq,v6 h2,ih hS',Q9 hq]
def zA (y:ℕ):E:=(range (y+1)).filter Nat.Prime
def yL (y:ℕ):ℕ:=∏ p∈zA y,p
def z7 (y k:ℕ):ℕ:=∏ p∈zA y,p^(k.factorization p)
def zD (y k:ℕ):ℕ:=k/z7 y k
def z3 (S:E) (s:ℕ):Prop :=
 0< s∧∀ p,p.Prime→ p ∣ s→ p∈S
def vF (y s:ℕ):Prop:=z3 (zA y) s
def x8 (y r:ℕ):Prop :=
 0< r∧∀ p,p.Prime→ p ∣ r→ y< p
lemma zG {y p:ℕ}:p∈zA y↔ p≤ y∧p.Prime:=by
 simp[zA]
lemma rV (y:ℕ):0< yL y :=
 prod_pos (λ _ hp↦ (zG.1 hp).2.pos)
lemma w9 (y k:ℕ):0< z7 y k :=
 prod_pos (λ _ hp↦ Q3 (zG.1 hp).2.pos _)
lemma rH (y k:ℕ):z7 y k ∣ k:=by
 by_cases hk:k=0
 ·subst hk;exact dvd_zero _
 ·rw[<-Nat.factorization_le_iff_dvd (w9 y k).ne' hk]
  intro q;rw[z7,Xb (λ p hp↦ QP _ (zG.1 hp).2.ne_zero)];simp only[Finsupp.finsetSum_apply,Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul]
  by_cases hq:q∈zA y
  ·rw[Wc q]
   ·simp[(zG.1 hq).2.factorization]
   ·intro p hp c2;simp[(zG.1 hp).2.factorization,c2]
   ·intro h;exact absurd hq h
  ·rw[ZQ]
   ·exact Nat.zero_le _
   ·intro p hp
    have c2:p≠q:=fun h=>hq (h ▸ hp);simp[(zG.1 hp).2.factorization,c2]
lemma zT (y k:ℕ):z7 y k*zD y k=k :=
 QN (rH y k)
lemma xN (y k q:ℕ) :
  (z7 y k).factorization q=if q∈zA y then k.factorization q else 0:=by
 rw[z7,Xb (λ p hp↦ QP _ (zG.1 hp).2.ne_zero)];simp only[Finsupp.finsetSum_apply,Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul]
 by_cases hq:q∈zA y
 ·rw[Qf hq,Wc q]
  ·simp[(zG.1 hq).2.factorization]
  ·intro p hp c2;simp[(zG.1 hp).2.factorization,c2]
  ·intro h;exact absurd hq h
 ·rw[Qe hq,ZQ]
  intro p hp;have c2:p≠q:=fun h=>hq (h ▸ hp);simp[(zG.1 hp).2.factorization,c2]
lemma tP (y k:ℕ):vF y (z7 y k):=by
 refine ⟨w9 y k,λ p hp a7↦ ?_⟩;have h0:0<(z7 y k).factorization p :=
  Zd hp (w9 y k).ne' a7
 rw[xN] at h0;by_contra i5;rw[Qe i5] at h0;omega
lemma yD {y k:ℕ} (hk:0< k):x8 y (zD y k):=by
 have h1:0< zD y k:=by
  have h3:=zT y k;by_contra h0
  have:zD y k=0:=by omega
  rw[this,mul_zero] at h3;omega
 refine ⟨h1,λ p hp a7↦ ?_⟩;by_contra c0;push Not at c0;have h2:p∈zA y:=zG.2 ⟨c0,hp⟩;have h3:=zT y k;have h4:=congrArg (λ n↦ n.factorization p) h3;rw[Qn (w9 y k).ne' h1.ne',Finsupp.add_apply,
  xN,Qf h2] at h4
 have ts:0<(zD y k).factorization p :=
  Zd hp h1.ne' a7
 omega
lemma vN {y s r:ℕ} (hs:vF y s) (hr:x8 y r) :
  Nat.Coprime s r:=by
 rw[Zw];by_contra a6;obtain ⟨p,hp,a7⟩:=Qx a6;have c5:p≤ y:=(zG.1 (hs.2 p hp (a7.trans (Wg s r)))).1;have f0:y< p:=hr.2 p hp (a7.trans (QU s r));omega
lemma w1 {y k:ℕ} (hk:0< k) :
  Nat.Coprime (z7 y k) (zD y k) :=
 vN (tP y k) (yD hk)
lemma xT {y r:ℕ} (hr:0< r) :
  x8 y r↔ Nat.Coprime r (yL y):=by
 constructor
 ·intro h
  rw[yL];refine Za λ p hp↦ ?_;have ⟨c0,dl⟩:=zG.1 hp;exact (dl.coprime_iff_not_dvd.2 (λ a7↦ by linarith [h.2 p dl a7])).symm
 ·intro d0
  refine ⟨hr,λ p hp a7↦ ?_⟩;by_contra c0;push Not at c0;have h0:p∈zA y:=zG.2 ⟨c0,hp⟩;have h1:p ∣ yL y:=Finset.dvd_prod_of_mem _ h0;exact hp.not_dvd_one (d0.gcd_eq_one ▸ Nat.dvd_gcd a7 h1)
lemma w6 {y k s:ℕ} (hk:0< k) (hs:vF y s) :
  z7 y k=s↔ ∃ r,0< r∧Nat.Coprime r (yL y)∧k=s*r:=by
 constructor
 ·intro h
  refine ⟨zD y k,(yD hk).1,
   (xT (yD hk).1).1 (yD hk),?_⟩
  rw[<-h,zT]
 ·rintro ⟨r,hr,d0,rfl⟩
  have h2:x8 y r:=(xT hr).2 d0;apply Qi (w9 y (s*r)).ne' hs.1.ne';intro q;rw[xN];split_ifs with hq
  ·rw[Qn hs.1.ne' hr.ne',Finsupp.add_apply]
   have zr:r.factorization q=0:=by
    by_contra a6;have h0:=(zG.1 hq).2;have h3:q ∣ r:=Nat.dvd_of_factorization_pos a6;linarith [(zG.1 hq).1,h2.2 q h0 h3]
   omega
  ·by_contra a6
   have h1:q∈s.primeFactors:=by
    rw[<-Qd];exact Qg.2 (Ne.symm a6)
   exact hq (hs.2 q (Nat.prime_of_mem_primeFactors h1) (Nat.dvd_of_mem_primeFactors h1))
lemma sI (M q:ℕ) (hM:0<M) :
  ((Icc (q*M+1) (q*M+M)).filter (λ r↦ Nat.Coprime r M)).card=M.totient:=by
 rw[Nat.totient_eq_card_coprime];refine Finset.card_bij (λ r _↦ r % M) ?_ ?_ ?_
 ·intro r hr
  simp only[mem_filter,mem_Icc,mem_range] at hr ⊢;refine ⟨Xa r hM,?_⟩;rw[Zw,Nat.gcd_comm,<-Nat.gcd_rec M r];exact hr.2.symm.gcd_eq_one
 ·intro a ha b hb g5
  simp only[mem_filter,mem_Icc] at ha hb;have eg:a/M=q∨a=q*M+M:=by
   rcases lt_or_eq_of_le ha.1.2 with a8 | a5
   ·left
    have h1:q*M≤ a:=by omega
    have h2:a<(q+1)*M:=by nlinarith
    exact XR h1 h2
   ·right;exact a5
  have iq:b/M=q∨b=q*M+M:=by
   rcases lt_or_eq_of_le hb.1.2 with a8 | a5
   ·left
    have h1:q*M≤ b:=by omega
    have h2:b<(q+1)*M:=by nlinarith
    exact XR h1 h2
   ·right;exact a5
  have zu:M*q=q*M:=QX M q;rcases eg with eg | rfl <;> rcases iq with iq | rfl
  ·have ea:=QW a M
   have eb:=QW b M;rw[eg] at ea;rw[iq] at eb;omega
  ·exfalso
   have h0:(q*M+M) % M=0:=by
    rw[show q*M+M=(q+1)*M by ring,Nat.mul_mod_left]
   rw[h0] at g5;have ea:=QW a M;rw[eg,g5] at ea;omega
  ·exfalso
   have h0:(q*M+M) % M=0:=by
    rw[show q*M+M=(q+1)*M by ring,Nat.mul_mod_left]
   rw[h0] at g5;have eb:=QW b M;rw[iq,<-g5] at eb;omega
  ·rfl
 ·intro x hx
  simp only[mem_filter,mem_range] at hx
  by_cases i6:x=0
  ·refine ⟨q*M+M,?_,?_⟩
   ·simp only[mem_filter,mem_Icc]
    refine ⟨⟨by omega,Qp _⟩,?_⟩
    rw[show q*M+M=(q+1)*M by ring]
    subst i6;have we:M=1:=by simpa [Nat.coprime_zero_right] using hx.2
    subst we;exact Xd _
   ·rw[show q*M+M=(q+1)*M by ring,Nat.mul_mod_left,i6]
  ·refine ⟨q*M+x,?_,?_⟩
   ·simp only[mem_filter,mem_Icc]
    refine ⟨⟨by omega,by omega⟩,?_⟩
    rw[Zw,Nat.gcd_comm,Nat.gcd_rec];have h0:(q*M+x) % M=x:=by
     rw[X5,Wf hx.1]
    rw[h0,Nat.gcd_comm];exact hx.2.gcd_eq_one
   ·rw[X5,Wf hx.1]
lemma sZ (M q:ℕ) (hM:0<M) :
  ((Icc 1 (q*M)).filter (λ r↦ Nat.Coprime r M)).card=q*M.totient:=by
 induction q with
 | zero =>
  rw[zero_mul,zero_mul,Finset.Icc_eq_empty (by omega),Finset.filter_empty,Finset.card_empty]
 | succ q ih =>
  have h0:Icc 1 ((q+1)*M) =
    Icc 1 (q*M) ∪ Icc (q*M+1) (q*M+M):=by
   ext r;simp only[mem_Icc,mem_union]
   have:(q+1)*M=q*M+M:=by ring
   omega
  have h1:Disjoint (Icc 1 (q*M)) (Icc (q*M+1) (q*M+M)):=by
   rw[Qm];intro r f5 i7;simp only[mem_Icc] at f5 i7;omega
  rw[h0,Finset.filter_union,
   ZG (h1.mono (QM _ _) (QM _ _)),
   ih,sI M q hM]
  ring
lemma uI (M X:ℕ) (hM:0<M) :
  |(((Icc 1 X).filter (λ r↦ Nat.Coprime r M)).card:R) -
    (M.totient:R)/(M:R)*(X:R)|≤(M:R):=by
 set q:=X/M;set rem:=X % M;have hX:X=q*M+rem:=by rw[QX];exact (QW X M).symm
 have h5:rem<M:=Xa X hM;have h9:Icc 1 X=Icc 1 (q*M) ∪ Icc (q*M+1) X:=by
  ext r;simp only[mem_Icc,mem_union];omega
 have ha:Disjoint (Icc 1 (q*M)) (Icc (q*M+1) X):=by
  rw[Qm];intro r h1 h2;simp only[mem_Icc] at h1 h2;omega
 have hc:((Icc 1 X).filter (λ r↦ Nat.Coprime r M)).card =
   q*M.totient+((Icc (q*M+1) X).filter (λ r↦ Nat.Coprime r M)).card:=by
  rw[h9,Finset.filter_union,
   ZG (ha.mono (QM _ _) (QM _ _)),
   sZ M q hM]
 set h0:=((Icc (q*M+1) X).filter (λ r↦ Nat.Coprime r M)).card;have h6:h0≤ rem:=by
  calc h0≤(Icc (q*M+1) X).card:=Finset.card_filter_le _ _
    _=X+1-(q*M+1):=Nat.card_Icc _ _
    _=rem:=by omega
 have h8:(0:R)<(M:R):=QZ.2 hM;have h7:(M.totient:R)≤(M:R):=by exact_mod_cast Nat.totient_le M
 have hb :
   (((Icc 1 X).filter (λ r↦ Nat.Coprime r M)).card:R) -
    (M.totient:R)/(M:R)*(X:R) =
   (h0:R)-(M.totient:R)/(M:R)*(rem:R):=by
  rw[hc,hX];push_cast;field_simp[h8.ne'];ring
 rw[hb,abs_le];have h1:(0:R)≤(h0:R):=Qt h0;have h2:(h0:R)≤(M:R):=by
  have:h0≤M:=h6.trans h5.le
  exact_mod_cast this
 have h3:(0:R)≤(M.totient:R)/(M:R)*(rem:R) :=
  Qh (Ql (Qt _) (Qt _)) (Qt _)
 have h4:(M.totient:R)/(M:R)*(rem:R)≤(M:R):=by
  have e9:(M.totient:R)/(M:R)≤1:=(Q7 h8).2 h7;have xd:(rem:R)≤(M:R):=by exact_mod_cast h5.le
  nlinarith
 constructor <;> linarith
lemma tM (S:E) (hS:∀ p∈S,p.Prime) :
  ((∏ p∈S,p).totient:R)/((∏ p∈S,p:ℕ):R)=∏ p∈S,(1-1/(p:R)):=by
 induction S using Finset.induction_on with
 | empty=>simp
 | @insert q S hq ih =>
  have h0:q.Prime:=hS q (Qy q S);have hS' : ∀ p∈S,p.Prime:=fun p hp=>hS p (Qu hp);have h2:Nat.Coprime q (∏ p∈S,p):=by
   refine Za λ p hp↦ ?_;have h1:=hS' p hp;have a6:q≠p:=fun h=>hq (h ▸ hp);exact (QC h0 h1).2 a6
  rw[Q9 hq,Nat.totient_mul h2,Nat.totient_prime h0,
   Q9 hq,Nat.cast_mul,Nat.cast_mul,mul_div_mul_comm,ih hS']
  congr 1
  have g2:(q:R)≠0:=by exact_mod_cast h0.ne_zero
  rw[Qj h0.one_le,Nat.cast_one];field_simp[g2]
noncomputable def yN (S:E):R:=∏ p∈S,(1-1/(p:R))
noncomputable def z5 (S:E) (s:ℕ):R :=
 if z3 S s then yN S/(s:R) else 0
noncomputable def mu (y s:ℕ):R:=z5 (zA y) s
lemma tW (S:E) (hS:∀ p∈S,p.Prime):0≤ yN S:=by
 apply Z4;intro p hp;have c5:(1:R)≤(p:R):=by exact_mod_cast (hS p hp).one_le
 have:1/(p:R)≤1:=div_le_one_of_le₀ c5 (by positivity)
 linarith
lemma zE (S:E) (hS:∀ p∈S,p.Prime) (s:ℕ):0≤ z5 S s:=by
 unfold z5;split_ifs
 ·exact Ql (tW S hS) (Qt s)
 ·exact Qp 0
lemma yF (S:E):z3 S 1 :=
 ⟨Nat.zero_lt_one,λ _ hp a7↦ absurd (XJ a7) hp.ne_one⟩
lemma tG {S1 S2:E} {s1 s2:ℕ}
  (h1:z3 S1 s1) (h2:z3 S2 s2) :
  z3 (S1 ∪ S2) (s1*s2):=by
 refine ⟨Qz h1.1 h2.1,λ p hp a7↦ ?_⟩;rcases hp.dvd_mul.1 a7 with ab | ar
 ·exact Finset.mem_union_left _ (h1.2 p hp ab)
 ·exact Finset.mem_union_right _ (h2.2 p hp ar)
lemma zV {S1 S2:E} (c3:Disjoint S1 S2)
  {s1 s2:ℕ} (h1:z3 S1 s1) (h2:z3 S2 s2) :
  Nat.Coprime s1 s2:=by
 rw[Zw];by_contra a6;obtain ⟨p,hp,a7⟩:=Qx a6;have c5:p∈S1:=h1.2 p hp (a7.trans (Wg s1 s2));have f0:p∈S2:=h2.2 p hp (a7.trans (QU s1 s2));exact Qm.1 c3 c5 f0
lemma wK {f g:ℕ→ R} {a b:R}
  (hf:HasSum f a) (hg:HasSum g b) (g4:∀ x,0≤ f x) (cz:∀ y,0≤ g y) :
  HasSum (λ p:ℕ × ℕ↦ f p.1*g p.2) (a*b):=by
 have dc:0≤  a:=hf.nonneg g4;have  bk:0≤  b:=hg.nonneg cz;have  h0:Summable (λ p:ℕ × ℕ↦ f p.1*g p.2):=by
  refine summable_of_sum_le (λ p↦ Qh (g4 p.1) (cz p.2)) (c:=a*b) λ s↦ ?_;have h1:s ⊆ s.image Prod.fst ×ˢ s.image Prod.snd:=fun p hp =>
   Finset.mem_product.2 ⟨ZV _ hp,ZV _ hp⟩
  calc ∑ p∈s,f p.1*g p.2
      ≤ ∑ p∈s.image Prod.fst ×ˢ s.image Prod.snd,f p.1*g p.2 :=
        Qo h1 (λ p _ _↦ Qh (g4 p.1) (cz p.2))
    _=(∑ x∈s.image Prod.fst,f x)*(∑ y∈s.image Prod.snd,g y):=by
        rw[Finset.sum_product,Finset.sum_mul_sum]
    _≤ a*b:=QV (sum_le_hasSum (s.image Prod.fst) (λ x _↦ g4 x) hf)
        (sum_le_hasSum (s.image Prod.snd) (λ y _↦ cz y) hg)
        (ZC (λ y _↦ cz y)) dc
 rw[h0.hasSum_iff,h0.tsum_prod' (λ b↦ hg.summable.mul_left (f b))];simp_rw[tsum_mul_left];rw[tsum_mul_right,hf.tsum_eq,hg.tsum_eq]
lemma uS (p:ℕ) (hp:p.Prime):HasSum (z5 {p}) 1:=by
 have h0:(0:R)<(p:R):=QZ.2 hp.pos;have a8 : |(1/(p:R))| < 1:=by
  rw[ZY (Zm Xp h0),Zo h0];exact_mod_cast hp.one_lt
 have h3:HasSum (λ e:ℕ↦ (1-1/(p:R))*(1/(p:R))^e) 1:=by
  have h1:=(hasSum_geometric_of_abs_lt_one a8).mul_left (1-1/(p:R));have a6:(1:R)-1/(p:R)≠0:=by
   have:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
   have:1/(p:R)<1:=(Zo h0).2 (by linarith)
   linarith
  rwa [mul_inv_cancel₀ a6] at h1
 have h5:Function.Injective (λ e:ℕ↦ p^e):=ZU hp.two_le;have h4:HasSum (λ e:ℕ↦ z5 {p} (p^e)) 1:=by
  convert h3 using 1
  ext e;have b9:z3 {p} (p^e):=by
   refine ⟨Q3 hp.pos e,λ q hq a7↦ ?_⟩;rw[mem_singleton];exact (QH hq hp).1 (hq.dvd_of_dvd_pow a7)
  simp only[z5,Qf b9,yN,prod_singleton,Nat.cast_pow,div_eq_mul_inv,
   one_mul,inv_pow]
 rw[<-h5.hasSum_iff]
 ·exact h4
 ·intro s hs
  unfold z5;rw[if_neg];intro b9;apply hs;refine ⟨s.factorization p,?_⟩;apply Qi (QP _ hp.ne_zero) b9.1.ne';intro q;rw[Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,hp.factorization,Finsupp.single_apply]
  by_cases c2:p=q
  ·subst c2;simp
  ·rw[Qe c2,mul_zero]
   by_contra a6;have h2:q∈s.primeFactors:=by
    rw[<-Qd];exact Qg.2 (Ne.symm a6)
   have g2:=b9.2 q (Nat.prime_of_mem_primeFactors h2) (Nat.dvd_of_mem_primeFactors h2);rw[mem_singleton] at g2;exact c2 g2.symm
lemma zP (p:ℕ) (hp:p.Prime) (f:ℕ→ R) :
  ∑' s:ℕ,z5 {p} s*f s =
   ∑' e:ℕ,(1-1/(p:R))/(p:R)^e*f (p^e):=by
 have h2:Function.Injective (λ e:ℕ↦ p^e):=ZU hp.two_le;have h1:Function.support (λ s↦ z5 {p} s*f s) ⊆ Set.range (λ e:ℕ↦ p^e):=by
  intro s hs;simp only[Zj,ne_eq] at hs;have b9:z3 {p} s:=by
   by_contra i5;exact hs (by simp[z5,i5])
  refine ⟨s.factorization p,?_⟩;apply Qi (QP _ hp.ne_zero) b9.1.ne';intro q;rw[Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,hp.factorization,Finsupp.single_apply]
  by_cases c2:p=q
  ·subst c2;simp
  ·rw[Qe c2,mul_zero]
   by_contra a6;have h0:q∈s.primeFactors:=by
    rw[<-Qd];exact Qg.2 (Ne.symm a6)
   have g2:=b9.2 q (Nat.prime_of_mem_primeFactors h0) (Nat.dvd_of_mem_primeFactors h0);rw[mem_singleton] at g2;exact c2 g2.symm
 rw[<-h2.tsum_eq h1]
 congr 1;ext e
 have b9:z3 {p} (p^e):=by
  refine ⟨Q3 hp.pos e,λ q hq a7↦ ?_⟩;rw[mem_singleton];exact (QH hq hp).1 (hq.dvd_of_dvd_pow a7)
 simp[z5,Qf b9,yN]
def zH (S:E) (k:ℕ):ℕ:=∏ p∈S,p^(k.factorization p)
lemma zC {S:E} (hS:∀ p∈S,p.Prime) (k:ℕ):0< zH S k :=
 prod_pos (λ p hp↦ Q3 (hS p hp).pos _)
lemma z6 {S:E} (hS:∀ p∈S,p.Prime) (k q:ℕ) :
  (zH S k).factorization q=if q∈S then k.factorization q else 0:=by
 rw[zH,Xb (λ p hp↦ QP _ (hS p hp).ne_zero)];simp only[Finsupp.finsetSum_apply,Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul]
 by_cases hq:q∈S
 ·rw[Qf hq,Wc q]
  ·simp[(hS q hq).factorization]
  ·intro p hp c2;simp[(hS p hp).factorization,c2]
  ·intro h;exact absurd hq h
 ·rw[Qe hq,ZQ]
  intro p hp;have c2:p≠q:=fun h=>hq (h ▸ hp);simp[(hS p hp).factorization,c2]
lemma wS {S:E} (hS:∀ p∈S,p.Prime) (k:ℕ) :
  z3 S (zH S k):=by
 refine ⟨zC hS k,λ p hp a7↦ ?_⟩;have h0:0<(zH S k).factorization p :=
  Zd hp (zC hS k).ne' a7
 rw[z6 hS] at h0;by_contra i5;rw[Qe i5] at h0;omega
lemma uO {S1 S2:E}
  (h1:∀ p∈S1,p.Prime) (h2:∀ p∈S2,p.Prime) (c3:Disjoint S1 S2)
  {s:ℕ} (hs:z3 (S1 ∪ S2) s) :
  zH S1 s*zH S2 s=s:=by
 apply Qi
  (Xg (zC h1 s).ne' (zC h2 s).ne') hs.1.ne'
 intro q;rw[Qn (zC h1 s).ne' (zC h2 s).ne',
  Finsupp.add_apply,z6 h1,z6 h2]
 by_cases e9:q∈S1
 ·have g3:q ∉ S2:=Qm.1 c3 e9
  simp[e9,g3]
 ·by_cases g3:q∈S2
  ·simp[e9,g3]
  ·simp only[e9,g3,↓reduceIte,add_zero]
   by_contra a6;have h0:q∈s.primeFactors:=by
    rw[<-Qd];exact Qg.2 (Ne.symm a6)
   have h3:=hs.2 q (Nat.prime_of_mem_primeFactors h0) (Nat.dvd_of_mem_primeFactors h0);rcases mem_union.1 h3 with h | h
   ·exact e9 h
   ·exact g3 h
lemma uZ {S1 S2:E} (c3:Disjoint S1 S2)
  {s1 s2:ℕ} (b8:z3 S1 s1) (b7:z3 S2 s2) :
  z5 (S1 ∪ S2) (s1*s2)=z5 S1 s1*z5 S2 s2:=by
 have b9:=tG b8 b7;simp only[z5,Qf b9,Qf b8,Qf b7,yN,
  prod_union c3,Nat.cast_mul,mul_div_mul_comm]
def uC {S1 S2:E}
  (h1:∀ p∈S1,p.Prime) (h2:∀ p∈S2,p.Prime) (c3:Disjoint S1 S2) :
  {s // z3 S1 s} × {s // z3 S2 s} ≃ {s // z3 (S1 ∪ S2) s} where
 toFun p:=⟨p.1.1*p.2.1,tG p.1.2 p.2.2⟩
 invFun s:=(⟨zH S1 s.1,wS h1 s.1⟩,
        ⟨zH S2 s.1,wS h2 s.1⟩)
 left_inv:=by
  rintro ⟨⟨s1,hs1'⟩,⟨s2,hs2'⟩⟩
  ext1 <;> apply Subtype.ext
  ·apply Qi (zC h1 _).ne' hs1'.1.ne'
   intro q;rw[z6 h1,Qn hs1'.1.ne' hs2'.1.ne',Finsupp.add_apply];split_ifs with hq
   ·have h20:s2.factorization q=0:=by
     by_contra a6;have k9:q∈s2.primeFactors:=by
      rw[<-Qd];exact Qg.2 a6
     exact Qm.1 c3 hq
      (hs2'.2 q (Nat.prime_of_mem_primeFactors k9) (Nat.dvd_of_mem_primeFactors k9))
    omega
   ·by_contra a6
    have k9:q∈s1.primeFactors:=by
     rw[<-Qd];exact Qg.2 (Ne.symm a6)
    exact hq (hs1'.2 q (Nat.prime_of_mem_primeFactors k9) (Nat.dvd_of_mem_primeFactors k9))
  ·apply Qi (zC h2 _).ne' hs2'.1.ne'
   intro q;rw[z6 h2,Qn hs1'.1.ne' hs2'.1.ne',Finsupp.add_apply];split_ifs with hq
   ·have h10:s1.factorization q=0:=by
     by_contra a6;have k9:q∈s1.primeFactors:=by
      rw[<-Qd];exact Qg.2 a6
     exact Xf.1 c3 hq
      (hs1'.2 q (Nat.prime_of_mem_primeFactors k9) (Nat.dvd_of_mem_primeFactors k9))
    omega
   ·by_contra a6
    have k9:q∈s2.primeFactors:=by
     rw[<-Qd];exact Qg.2 (Ne.symm a6)
    exact hq (hs2'.2 q (Nat.prime_of_mem_primeFactors k9) (Nat.dvd_of_mem_primeFactors k9))
 right_inv:=by
  rintro ⟨s,hs⟩;exact Subtype.ext (uO h1 h2 c3 hs)
lemma sC {S1 S2:E}
  (h1:∀ p∈S1,p.Prime) (h2:∀ p∈S2,p.Prime) (c3:Disjoint S1 S2)
  (b8:HasSum (z5 S1) 1) (b7:HasSum (z5 S2) 1) :
  HasSum (z5 (S1 ∪ S2)) 1:=by
 have h5:HasSum (λ p:ℕ × ℕ↦ z5 S1 p.1*z5 S2 p.2) 1:=by
  simpa only [mul_one] using wK b8 b7 (zE S1 h1) (zE S2 h2)
 let emb:{s // z3 S1 s} × {s // z3 S2 s}→ ℕ × ℕ:=fun p=>(p.1.1,p.2.1)
 have h3:Function.Injective emb:=by
  rintro ⟨⟨a1,_⟩,⟨a2,_⟩⟩ ⟨⟨b1,_⟩,⟨b2,_⟩⟩ h;cases h;rfl
 have h0:HasSum (λ p:{s // z3 S1 s} × {s // z3 S2 s} ↦
   z5 S1 p.1.1*z5 S2 p.2.1) 1:=by
  exact (h3.hasSum_iff (f:=fun p:ℕ × ℕ=>z5 S1 p.1*z5 S2 p.2) (by
   rintro ⟨a,b⟩ g5
   by_cases ha:z3 S1 a
   ·by_cases hb:z3 S2 b
    ·exact absurd ⟨(⟨a,ha⟩,⟨b,hb⟩),rfl⟩ g5
    ·simp[z5,hb]
   ·simp[z5,ha])).2 h5
 let e:=uC h1 h2 c3
 have h4:HasSum (λ s:{s // z3 (S1 ∪ S2) s}↦ z5 (S1 ∪ S2) s.1) 1:=by
  rw[<-e.hasSum_iff]
  convert h0 using 1
  ext ⟨⟨s1,hs1'⟩,⟨s2,hs2'⟩⟩;exact uZ c3 hs1' hs2'
 exact (ZB.hasSum_iff (f:=z5 (S1 ∪ S2)) (by
  intro s hs;have h6 : ¬z3 (S1 ∪ S2) s:=fun h=>hs ⟨⟨s,h⟩,rfl⟩;simp[z5,h6])).1 h4
lemma xL (S:E) (hS:∀ p∈S,p.Prime):HasSum (z5 S) 1:=by
 induction S using Finset.induction_on with
 | empty =>
  have h1:z5 ∅=fun s=>if s=1 then (1:R) else 0:=by
   ext s;unfold z5
   by_cases b9:z3 ∅ s
   ·rw[Qf b9]
    have b8:s=1:=by
     by_contra a6;obtain ⟨p,hp,a7⟩:=Qx a6;exact notMem_empty p (b9.2 p hp a7)
    subst b8;simp[yN]
   ·rw[Qe b9]
    by_cases b8:s=1
    ·subst b8;exact absurd (yF ∅) b9
    ·rw[Qe b8]
  rw[h1];exact hasSum_ite_eq 1 (1:R)
 | @insert p S hp ih =>
  have tx:insert p S={p} ∪ S:=by ext x;simp
  rw[tx];refine sC
   (λ q hq↦ by rw[mem_singleton.1 hq];exact hS p (Qy p S))
   (λ q hq↦ hS q (Qu hq))
   (Qv.2 hp)
   (uS p (hS p (Qy p S)))
   (ih (λ q hq↦ hS q (Qu hq)))
lemma yM (S:E) (hS:∀ p∈S,p.Prime):Summable (z5 S) :=
 (xL S hS).summable
lemma xV (S:E) (hS:∀ p∈S,p.Prime):∑' s,z5 S s=1 :=
 (xL S hS).tsum_eq
lemma z9 {S:E} (hS:∀ p∈S,p.Prime)
  {f:ℕ→ R} {C:R} (g4:∀ s,0≤ f s) (ip:∀ s,f s≤C) :
  Summable (λ s↦ z5 S s*f s):=by
 refine Qq (λ s↦ Qh (zE S hS s) (g4 s))
  (λ s↦ Qa (ip s) (zE S hS s))
  ((yM S hS).mul_right C)
lemma y6 {S1 S2:E}
  (h1:∀ p∈S1,p.Prime) (h2:∀ p∈S2,p.Prime) (c3:Disjoint S1 S2)
  {f:ℕ→ R} {C:R} (g4:∀ s,0≤ f s) (ip:∀ s,f s≤C) :
  ∑' s:ℕ,z5 (S1 ∪ S2) s*f s =
   ∑' s1:ℕ,z5 S1 s1*∑' s2:ℕ,z5 S2 s2*f (s1*s2):=by
 let e:=uC h1 h2 c3
 have h0:Summable (λ p:ℕ × ℕ↦ z5 S1 p.1*(z5 S2 p.2*f (p.1*p.2))):=by
  refine Qq
   (λ p↦ Qh (zE S1 h1 p.1) (Qh (zE S2 h2 p.2) (g4 _)))
   (λ p↦ ?_)
   ((wK (xL S1 h1) (xL S2 h2)
    (zE S1 h1) (zE S2 h2)).summable.mul_right C)
  calc z5 S1 p.1*(z5 S2 p.2*f (p.1*p.2))
      = (z5 S1 p.1*z5 S2 p.2)*f (p.1*p.2):=by ring
    _≤(z5 S1 p.1*z5 S2 p.2)*C :=
        Qa (ip _) (Qh (zE S1 h1 p.1) (zE S2 h2 p.2))
 have h5:∑' s:ℕ,z5 (S1 ∪ S2) s*f s =
   ∑' s:{s // z3 (S1 ∪ S2) s},z5 (S1 ∪ S2) s.1*f s.1:=by
  symm;exact ZB.tsum_eq (f:=fun s=>z5 (S1 ∪ S2) s*f s) (by
   intro s hs;simp only[Zj,ne_eq] at hs;have b9:z3 (S1 ∪ S2) s:=by
    by_contra i5;exact hs (by simp[z5,i5])
   exact ⟨⟨s,b9⟩,rfl⟩)
 rw[h5,<-e.tsum_eq]
 let emb:{s // z3 S1 s} × {s // z3 S2 s}→ ℕ × ℕ:=fun p=>(p.1.1,p.2.1)
 have h3:Function.Injective emb:=by
  rintro ⟨⟨a1,_⟩,⟨a2,_⟩⟩ ⟨⟨b1,_⟩,⟨b2,_⟩⟩ h;cases h;rfl
 have h4:∑' p:{s // z3 S1 s} × {s // z3 S2 s},
   z5 (S1 ∪ S2) (e p).1*f (e p).1 =
   ∑' p:ℕ × ℕ,z5 S1 p.1*(z5 S2 p.2*f (p.1*p.2)):=by
  calc ∑' p:{s // z3 S1 s} × {s // z3 S2 s},
        z5 (S1 ∪ S2) (e p).1*f (e p).1
      = ∑' p:{s // z3 S1 s} × {s // z3 S2 s},
          z5 S1 (emb p).1*(z5 S2 (emb p).2*f ((emb p).1*(emb p).2)):=by
        congr 1;ext ⟨⟨s1,hs1'⟩,⟨s2,hs2'⟩⟩
        change z5 (S1 ∪ S2) (s1*s2)*f (s1*s2)=z5 S1 s1*(z5 S2 s2*f (s1*s2));rw[uZ c3 hs1' hs2',mul_assoc]
    _=∑' p:ℕ × ℕ,z5 S1 p.1*(z5 S2 p.2*f (p.1*p.2)) :=
        h3.tsum_eq (f:=fun p:ℕ × ℕ=>z5 S1 p.1*(z5 S2 p.2*f (p.1*p.2))) (by
          rintro ⟨a,b⟩ g5;simp only[Zj,ne_eq] at g5;have ha:z3 S1 a:=by
            by_contra i5;exact g5 (by simp[z5,i5])
          have hb:z3 S2 b:=by
            by_contra i5;exact g5 (by simp[z5,i5])
          exact ⟨(⟨a,ha⟩,⟨b,hb⟩),rfl⟩)
 rw[h4,h0.tsum_prod' (λ s1 ↦
  (z9 h2 (C:=C) (λ s2↦ g4 (s1*s2)) (λ s2↦ ip (s1*s2))).mul_left (z5 S1 s1))]
 congr 1;ext s1
 dsimp only;exact tsum_mul_left
lemma wJ (y s:ℕ) (hs:vF y s) :
  Filter.Tendsto
   (λ N:ℕ↦ (((Ico 1 N).filter (λ k↦ z7 y k=s)).card:R)/(N:R))
   Filter.atTop (nhds (mu y s)):=by
 have hc:0< yL y:=rV y;have hd:((yL y).totient:R)/(yL y:R)=yN (zA y) :=
  tM (zA y) (λ p hp↦ (zG.1 hp).2)
 have h6:∀ N:ℕ,1≤N →
   ((Ico 1 N).filter (λ k↦ z7 y k=s)).card =
   ((Icc 1 ((N-1)/s)).filter (λ r↦ Nat.Coprime r (yL y))).card:=by
  intro N hN;refine Finset.card_bij (λ k _↦ k/s) ?_ ?_ ?_
  ·intro k hk
   simp only[mem_filter,mem_Ico,mem_Icc] at hk ⊢;obtain ⟨r,hr,d0,pb⟩:=(w6 hk.1.1 hs).1 hk.2;have ha:k/s=r:=by rw[pb,Zl _ hs.1]
   rw[ha];refine ⟨⟨hr,?_⟩,d0⟩;rw[Xc hs.1]
   have:s*r≤N-1:=by omega
   linarith
  ·intro k1 m6 k2 aq a5
   simp only[mem_filter,mem_Ico] at m6 aq;obtain ⟨r1,_,_,fq⟩:=(w6 m6.1.1 hs).1 m6.2;obtain ⟨r2,_,_,fp⟩:=(w6 aq.1.1 hs).1 aq.2;rw[fq,fp,Zl _ hs.1,Zl _ hs.1] at a5;rw[fq,fp,a5]
  ·intro r hr
   simp only[mem_filter,mem_Icc] at hr;refine ⟨s*r,?_,Zl _ hs.1⟩;simp only[mem_filter,mem_Ico];have h0:1≤ s*r:=Qz hs.1 hr.1.1;have h8:s*r<N:=by
    have c0:r*s≤N-1:=(Xc hs.1).1 hr.1.2;have xv:s*r=r*s:=QX s r;omega
   exact ⟨⟨h0,h8⟩,(w6 h0 hs).2 ⟨r,hr.1.1,hr.2,rfl⟩⟩
 rw[Metric.tendsto_atTop];intro ε hε;set C:R:=(yL y:R)+2;obtain ⟨N0,wc⟩:=Z2 (C / ε);refine ⟨max N0 1,λ N hN↦ ?_⟩;have bl:1≤N:=(Q0 N0 1).trans hN;have h3:(0:R)<(N:R):=by exact_mod_cast (by omega:0<N)
 rw[Zy,h6 N bl];have h7:=uI (yL y) ((N-1)/s) hc;rw[hd] at h7;have xz:((N:R)-1)/(s:R)-1≤(((N-1)/s:ℕ):R):=by
  have h5:(0:R)<(s:R):=QZ.2 hs.1;rw[sub_le_iff_le_add,div_le_iff₀ h5];have h1:N-1<((N-1)/s+1)*s:=by
   have:=QW (N-1) s
   have:=Xa (N-1) hs.1
   nlinarith
  have h2:((N-1:ℕ):R)≤((((N-1)/s:ℕ):R)+1)*(s:R):=by
   exact_mod_cast h1.le
  rw[Qj bl,Nat.cast_one] at h2;exact h2
 have ya:(((N-1)/s:ℕ):R)≤(N:R)/(s:R):=by
  have h5:(0:R)<(s:R):=QZ.2 hs.1;rw[le_div_iff₀ h5];have h1:((N-1)/s)*s≤N:=(ZJ (N-1) s).trans (Nat.sub_le N 1);exact_mod_cast h1
 have hb:0≤ yN (zA y) :=
  tW _ (λ p hp↦ (zG.1 hp).2)
 have dd:yN (zA y)≤1:=by
  apply Finset.prod_le_one
  ·intro p hp
   have c5:(1:R)≤(p:R):=by exact_mod_cast (zG.1 hp).2.one_le
   have:1/(p:R)≤1:=div_le_one_of_le₀ c5 (by positivity)
   linarith
  ·intro p hp
   have n0:(0:R)<(p:R):=QZ.2 (zG.1 hp).2.pos
   have:(0:R)<1/(p:R):=Zm Xp n0
   linarith
 have h9:mu y s=yN (zA y)/(s:R):=by
  unfold mu z5;exact Qf hs
 have h4 :
   |(((Icc 1 ((N-1)/s)).filter (λ r↦ Nat.Coprime r (yL y))).card:R) -
    mu y s*(N:R)|≤C:=by
  rw[h9];have yg :
    |(((Icc 1 ((N-1)/s)).filter (λ r↦ Nat.Coprime r (yL y))).card:R) -
     yN (zA y)/(s:R)*(N:R)| ≤
    |(((Icc 1 ((N-1)/s)).filter (λ r↦ Nat.Coprime r (yL y))).card:R) -
     yN (zA y)*(((N-1)/s:ℕ):R)| +
    |yN (zA y)*(((N-1)/s:ℕ):R) -
     yN (zA y)/(s:R)*(N:R)|:=by
   have:=abs_add_le
    ((((Icc 1 ((N-1)/s)).filter (λ r↦ Nat.Coprime r (yL y))).card:R) -
     yN (zA y)*(((N-1)/s:ℕ):R))
    (yN (zA y)*(((N-1)/s:ℕ):R) -
     yN (zA y)/(s:R)*(N:R))
   simpa using this
  have ku : |yN (zA y)*(((N-1)/s:ℕ):R) -
    yN (zA y)/(s:R)*(N:R)|≤2:=by
   have he:yN (zA y)*(((N-1)/s:ℕ):R) -
     yN (zA y)/(s:R)*(N:R) =
     yN (zA y)*((((N-1)/s:ℕ):R)-(N:R)/(s:R)):=by ring
   rw[he,abs_mul,abs_of_nonneg hb];have b8:(1:R)≤(s:R):=by exact_mod_cast hs.1
   have h1s:1/(s:R)≤1:=div_le_one_of_le₀ b8 (by positivity)
   have zi : |(((N-1)/s:ℕ):R)-(N:R)/(s:R)|≤2:=by
    rw[abs_le];constructor
    ·have:((N:R)-1)/(s:R)-1 - (N:R)/(s:R)=-(1/(s:R))-1:=by ring
     linarith
    ·linarith
   nlinarith
  linarith
 have ha :
   |(((Icc 1 ((N-1)/s)).filter (λ r↦ Nat.Coprime r (yL y))).card:R)/(N:R) -
    mu y s|≤C/(N:R):=by
  have:(((Icc 1 ((N-1)/s)).filter (λ r↦ Nat.Coprime r (yL y))).card:R)/(N:R) -
    mu y s =
   ((((Icc 1 ((N-1)/s)).filter (λ r↦ Nat.Coprime r (yL y))).card:R) -
    mu y s*(N:R))/(N:R):=by
   field_simp[h3.ne']
  rw[this,abs_div,ZY h3];exact Qb h4 h3.le
 have wk:C/(N:R) < ε:=by
  rw[div_lt_iff₀ h3];have sb : C / ε < (N:R):=Zc wc (by exact_mod_cast (Q5 N0 1).trans hN)
  have:=(div_lt_iff₀ hε).1 sb
  linarith
 exact lt_of_le_of_lt ha wk
lemma xD (y:ℕ) (P:ℕ→ Prop) [DecidablePred P] :
  Filter.Tendsto
   (λ N:ℕ↦ (((Ico 1 N).filter (λ k↦ P (z7 y k))).card:R)/(N:R))
   Filter.atTop (nhds (∑' s:ℕ,if P s then mu y s else 0)):=by
 have n9:∀ p∈zA y,p.Prime:=fun p hp=>(zG.1 hp).2;have h0:HasSum (mu y) 1:=xL (zA y) n9;have h3:∀ s,0≤ mu y s:=zE (zA y) n9;have hd:Summable (λ s:ℕ↦ if P s then mu y s else 0):=by
  refine Qq (λ s↦ by split_ifs;exact h3 s;exact Qp 0)
   (λ s↦ by split_ifs;exact Qp _;exact h3 s) h0.summable
 rw[Metric.tendsto_atTop];intro ε hε;have hc:=h0.tendsto_sum_nat;rw[Metric.tendsto_atTop] at hc;obtain ⟨B,hB⟩:=hc (ε / 3) (by linarith)
 set F:E:=(range B).filter (λ s↦ vF y s);have kj:1 - ε / 3 < ∑ s∈F,mu y s:=by
  have h1:=hB B (Qp B);rw[Zy,XD] at h1;have a5:∑ s∈range B,mu y s=∑ s∈F,mu y s:=by
   symm;rw[ZD];refine Qs rfl λ s _↦ ?_
   by_cases b9:vF y s
   ·rw[Qf b9]
   ·rw[Qe b9];unfold mu z5;exact (Qe b9).symm
  linarith
 have h7:∀ (f:ℕ→ R),(∀ s,0≤ f s)→ (∀ s,f s≤ mu y s) →
   (∑' s:ℕ,f s) - ∑ s∈F,f s≤1 - ∑ s∈F,mu y s:=by
  intro f g4 nd;have h9:Summable f:=Qq g4 nd h0.summable;have sw:=h9.sum_add_tsum_compl (s:=F);have ha:=h0.summable.sum_add_tsum_compl (s:=F);rw[h0.tsum_eq] at ha;have he:(∑' s:(↑(F:Set ℕ)ᶜ : Set ℕ),f s.1)≤∑' s:(↑(F:Set ℕ)ᶜ : Set ℕ),mu y s.1 :=
   Q1 (λ s↦ nd s.1) (h9.subtype _) (h0.summable.subtype _)
  linarith
 have sd:(∑' s:ℕ,if P s then mu y s else 0) -
   ∑ s∈F.filter P,mu y s < ε / 3:=by
  have hh:∑ s∈F.filter P,mu y s=∑ s∈F,(if P s then mu y s else 0) :=
   ZD _ _
  rw[hh];have c0:=h7 (λ s↦ if P s then mu y s else 0)
   (λ s↦ by split_ifs;exact h3 s;exact Qp 0)
   (λ s↦ by split_ifs;exact Qp _;exact h3 s)
  linarith
 have ok:∑ s∈F.filter P,mu y s≤∑' s:ℕ,if P s then mu y s else 0:=by
  have h1:∑ s∈F.filter P,mu y s=∑ s∈F.filter P,(if P s then mu y s else 0) :=
   Qs rfl (λ s hs↦ by rw[Qf (mem_filter.1 hs).2])
  rw[h1];exact hd.sum_le_tsum (F.filter P) (λ s _↦ by split_ifs;exact h3 s;exact Qp 0)
 have h6:Filter.Tendsto
   (λ N:ℕ↦ (((Ico 1 N).filter (λ k↦ z7 y k∈F)).card:R)/(N:R))
   Filter.atTop (nhds (∑ s∈F,mu y s)):=by
  have h5:Filter.Tendsto
    (λ N:ℕ↦ ∑ s∈F,(((Ico 1 N).filter (λ k↦ z7 y k=s)).card:R)/(N:R))
    Filter.atTop (nhds (∑ s∈F,mu y s)) :=
   XU F (λ s hs↦ wJ y s (mem_filter.1 hs).2)
  refine h5.congr λ N↦ ?_;rw[<-sum_div]
  congr 1
  norm_cast
  have h8:(Ico 1 N).filter (λ k↦ z7 y k∈F) =
    F.biUnion (λ s↦ (Ico 1 N).filter (λ k↦ z7 y k=s)):=by
   ext k;simp only[mem_filter,Finset.mem_biUnion];exact ⟨λ ⟨hk,o8⟩↦ ⟨z7 y k,o8,hk,rfl⟩,
       λ ⟨s,o8,hk,a5⟩↦ ⟨hk,a5 ▸ o8⟩⟩
  rw[h8,Finset.card_biUnion];intro s1 _ s2 _ a6;change Disjoint _ _;rw[Qm];intro k m6 aq;simp only[mem_filter] at m6 aq;exact a6 (m6.2.symm.trans aq.2)
 have h4:Filter.Tendsto
   (λ N:ℕ↦ (((Ico 1 N).filter (λ k↦ z7 y k∈F∧P (z7 y k))).card:R)/(N:R))
   Filter.atTop (nhds (∑ s∈F.filter P,mu y s)):=by
  have h5:Filter.Tendsto
    (λ N:ℕ↦ ∑ s∈F.filter P,(((Ico 1 N).filter (λ k↦ z7 y k=s)).card:R)/(N:R))
    Filter.atTop (nhds (∑ s∈F.filter P,mu y s)) :=
   XU                 (F.filter P) (λ   s hs ↦
    wJ y s (mem_filter.1 (mem_filter.1 hs).1).2)
  refine h5.congr λ N↦ ?_;rw[<-sum_div]
  congr 1
  norm_cast
  have h8:(Ico 1 N).filter (λ k↦ z7 y k∈F∧P (z7 y k)) =
    (F.filter P).biUnion (λ s↦ (Ico 1 N).filter (λ k↦ z7 y k=s)):=by
   ext k;simp only[mem_filter,Finset.mem_biUnion];constructor
   ·rintro ⟨hk,o8,hP⟩;exact ⟨z7 y k,⟨o8,hP⟩,hk,rfl⟩
   ·rintro ⟨s,⟨o8,hP⟩,hk,a5⟩;exact ⟨hk,a5 ▸ o8,a5 ▸ hP⟩
  rw[h8,Finset.card_biUnion];intro s1 _ s2 _ a6;change Disjoint _ _;rw[Qm];intro k m6 aq;simp only[mem_filter] at m6 aq;exact a6 (m6.2.symm.trans aq.2)
 rw[Metric.tendsto_atTop] at h6 h4;obtain ⟨N1,bl⟩:=h6 (ε / 3) (by linarith)
 obtain ⟨N2,nx⟩:=h4 (ε / 3) (by linarith)
 refine ⟨max (max N1 N2) 1,λ N hN↦ ?_⟩;have h1:=bl N ((Q5 N1 N2).trans ((Q5 _ 1).trans hN));have h2:=nx N ((Q0 N1 N2).trans ((Q5 _ 1).trans hN));have hb:(0:R)<(N:R):=by
  exact_mod_cast (Zc Nat.zero_lt_one ((Q0 _ 1).trans hN))
 rw[Zy,XD] at h1 h2 ⊢;have im:(((Ico 1 N).filter (λ k↦ z7 y k∈F∧P (z7 y k))).card:R)/(N:R) ≤
   (((Ico 1 N).filter (λ k↦ P (z7 y k))).card:R)/(N:R):=by
  apply Qb _ hb.le;exact_mod_cast QO (λ k hk↦ by
   simp only[mem_filter] at hk ⊢;exact ⟨hk.1,hk.2.2⟩)
 have io:(((Ico 1 N).filter (λ k↦ P (z7 y k))).card:R)/(N:R) ≤
   (((Ico 1 N).filter (λ k↦ z7 y k∈F∧P (z7 y k))).card:R)/(N:R) +
   (1-(((Ico 1 N).filter (λ k↦ z7 y k∈F)).card:R)/(N:R)):=by
  have hg:((Ico 1 N).filter (λ k↦ P (z7 y k))).card +
    ((Ico 1 N).filter (λ k↦ z7 y k∈F)).card ≤
    ((Ico 1 N).filter (λ k↦ z7 y k∈F∧P (z7 y k))).card+N:=by
   have xu:((Ico 1 N).filter (λ k↦ z7 y k∈F)).card +
     ((Ico 1 N).filter (λ k↦ z7 y k ∉ F)).card=(Ico 1 N).card:=by
    rw[<-ZG (XG.2 (λ _ _ h1 h2↦ h2 h1))]
    congr 1;ext k;simp only[mem_union,mem_filter];tauto
   have qg:(Ico 1 N).card≤N:=by rw[Nat.card_Ico];omega
   have he:(Ico 1 N).filter (λ k↦ P (z7 y k)) ⊆
     (Ico 1 N).filter (λ k↦ z7 y k∈F∧P (z7 y k)) ∪
     (Ico 1 N).filter (λ k↦ z7 y k ∉ F):=by
    intro k hk;simp only[mem_filter,mem_union] at hk ⊢
    by_cases hF:z7 y k∈F
    ·left;exact ⟨hk.1,hF,hk.2⟩
    ·right;exact ⟨hk.1,hF⟩
   have c0:=(QO he).trans (Zk _ _);omega
  have hf:(((Ico 1 N).filter (λ k↦ P (z7 y k))).card:R) +
    (((Ico 1 N).filter (λ k↦ z7 y k∈F)).card:R) ≤
    (((Ico 1 N).filter (λ k↦ z7 y k∈F∧P (z7 y k))).card:R)+(N:R):=by
   exact_mod_cast hg
  have:=Qb hf hb.le
  rw[add_div,add_div,QR hb.ne'] at this;linarith
 constructor <;> linarith
lemma wU (y:ℕ) :
  Filter.Tendsto
   (λ N:ℕ↦ (((Ico 1 N).filter (λ k↦ zD y k=1)).card:R)/(N:R))
   Filter.atTop (nhds 0):=by
 have n9:∀ p∈zA y,p.Prime:=fun p hp=>(zG.1 hp).2;have h3:HasSum (mu y) 1:=xL (zA y) n9;rw[Metric.tendsto_atTop];intro ε hε;have h6:=h3.tendsto_sum_nat;rw[Metric.tendsto_atTop] at h6;obtain ⟨B,hB⟩:=h6 (ε / 3) (by linarith)
 set F:E:=(range B).filter (λ s↦ vF y s);have kj:1 - ε / 3 < ∑ s∈F,mu y s:=by
  have h1:=hB B (Qp B);rw[Zy,XD] at h1;have a5:∑ s∈range B,mu y s=∑ s∈F,mu y s:=by
   symm;rw[ZD];refine Qs rfl λ s _↦ ?_
   by_cases b9:vF y s
   ·rw[Qf b9]
   ·rw[Qe b9];unfold mu z5;exact (Qe b9).symm
  linarith
 have h0:=xD y (λ s↦ s ∉ F);have h4:(∑' s:ℕ,if s ∉ F then mu y s else 0) < ε / 3:=by
  have h1:=h3.summable.sum_add_tsum_compl (s:=F);rw[h3.tsum_eq] at h1;have h2:(∑' s:ℕ,if s ∉ F then mu y s else 0)=∑' s:(↑(F:Set ℕ)ᶜ : Set ℕ),mu y s.1:=by
   symm
   calc ∑' s:(↑(F:Set ℕ)ᶜ : Set ℕ),mu y s.1
       = ∑' s:(↑(F:Set ℕ)ᶜ : Set ℕ),(if s.1 ∉ F then mu y s.1 else 0):=by
         congr 1;ext ⟨s,hs⟩
         simp only[Set.mem_compl_iff,Finset.mem_coe] at hs;rw[Qf hs]
     _=∑' s:ℕ,if s ∉ F then mu y s else 0 :=
         ZB.tsum_eq                    (f:=fun s=>if s ∉ F then mu y s else 0) (by
           intro s hs;simp only[Zj,ne_eq] at hs;have h9:s ∉ F:=by
             intro hF;exact hs (Qe (not_not.2 hF))
           exact ⟨⟨s,h9⟩,rfl⟩)
  linarith
 rw[Metric.tendsto_atTop] at h0;obtain ⟨N1,bl⟩:=h0 (ε / 3) (by linarith)
 obtain ⟨N2,nx⟩:=Z2 ((F.card:R)/(ε / 3));refine ⟨max (max N1 N2) 1,λ N hN↦ ?_⟩;have h7:(0:R)<(N:R):=by
  exact_mod_cast (Zc Nat.zero_lt_one ((Q0 _ 1).trans hN))
 rw[Zy,sub_zero,abs_of_nonneg (by positivity)]
 have h8:(Ico 1 N).filter (λ k↦ zD y k=1) ⊆
   F ∪ (Ico 1 N).filter (λ k↦ z7 y k ∉ F):=by
  intro k hk;simp only[mem_filter,mem_union] at hk ⊢
  by_cases hF:z7 y k∈F
  ·left
   have a5:k=z7 y k:=by
    have:=zT y k
    rw[hk.2,mul_one] at this;exact this.symm
   rwa [a5]
  ·right;exact ⟨hk.1,hF⟩
 have h5:(((Ico 1 N).filter (λ k↦ zD y k=1)).card:R)/(N:R) ≤
   (F.card:R)/(N:R) +
   (((Ico 1 N).filter (λ k↦ z7 y k ∉ F)).card:R)/(N:R):=by
  rw[<-add_div];apply Qb _ h7.le;exact_mod_cast (QO h8).trans (Zk _ _)
 have h1:=bl N ((Q5 N1 N2).trans ((Q5 _ 1).trans hN));rw[Zy,XD] at h1;have wj:(F.card:R)/(N:R) < ε / 3:=by
  rw[div_lt_iff₀ h7];have sa : (F.card:R)/(ε / 3)<(N:R) :=
   Zc nx (by exact_mod_cast (Q0 N1 N2).trans ((Q5 _ 1).trans hN))
  have:=(div_lt_iff₀ (by linarith:0 < ε / 3)).1 sa
  linarith
 linarith [h5,h1.2,h4,wj]
def x9 (N:ℕ):ℕ :=
 ((Ico 1 N).filter (λ k↦ k< nusigma k)).card
lemma sJ (n:ℕ):a n=x9 (10^n):=by
 unfold a x9
 congr 1
 ext k;simp only[mem_filter,mem_range,mem_Ico];constructor
 ·rintro ⟨hk,a8⟩
  have mx:1≤ k:=by
   by_contra h
   have:k=0:=by omega
   subst this;simp[q0] at a8
  exact ⟨⟨mx,hk⟩,a8⟩
 ·rintro ⟨⟨_,hk⟩,a8⟩
  exact ⟨hk,a8⟩
lemma tX {k:ℕ} (hk:1≤ k):1< nu k↔ k< nusigma k:=by
 unfold nu;have h0:(0:R)<(k:R):=by exact_mod_cast hk
 rw[one_lt_div h0];exact_mod_cast Iff.rfl
noncomputable def vM (y:ℕ):R:=∑' s:ℕ,if 1≤ nu s then mu y s else 0
noncomputable def d_lim:R:=⨆ y:ℕ,vM y
lemma q8 (y:ℕ):vM y≤1:=by
 have n9:∀ p∈zA y,p.Prime:=fun p hp=>(zG.1 hp).2;have h0:=xL (zA y) n9
 calc vM y
     ≤ ∑' s,mu y s:=Q1
         (λ s↦ by split_ifs;exact Qp _;exact zE _ n9 s)
         (Qq                       (λ   s↦ by split_ifs;exact zE _ n9 s;exact Qp      0)
           (λ s↦ by split_ifs;exact Qp _;exact zE _ n9 s) h0.summable)
         h0.summable
   _=1:=h0.tsum_eq
lemma qG:Monotone vM:=by
 intro y1 y2 hy;have h8:zA y1 ⊆ zA y2:=by
  intro p hp;rw[zG] at hp ⊢;exact ⟨hp.1.trans hy,hp.2⟩
 set S1:=zA y1;set S2:=zA y2 \ zA y1;have h3:zA y2=S1 ∪ S2:=(QT h8).symm;have h0:Disjoint S1 S2:=ZH;have h1:∀ p∈S1,p.Prime:=fun p hp=>(zG.1 hp).2;have h2:∀ p∈S2,p.Prime:=fun p hp=>(zG.1 (mem_sdiff.1 hp).1).2;have h7:vM y1=∑' s:ℕ,z5 S1 s*(if 1≤ nu s then (1:R) else 0):=by
  unfold vM mu;congr 1;ext s;split_ifs <;> ring
 have h6:vM y2=∑' s:ℕ,z5 (S1 ∪ S2) s*(if 1≤ nu s then (1:R) else 0):=by
  unfold vM mu;rw[h3];congr 1;ext s;split_ifs <;> ring
 rw[h7,h6,y6 h1 h2 h0 (C:=1)
  (λ s↦ by split_ifs <;> norm_num) (λ s↦ by split_ifs <;> norm_num)]
 refine Q1                    (λ   s1↦ ?_)
  (z9 h1 (C:=1) (λ _↦ by split_ifs <;> norm_num) (λ _↦ by split_ifs <;> norm_num))
  (z9 h1 (C:=1)
   (λ s1↦ Z5 (λ s2↦ Qh (zE S2 h2 s2) (by split_ifs <;> norm_num)))
   (λ   s1↦ by
    calc ∑' s2,z5 S2 s2*(if 1≤ nu (s1*s2) then (1:R) else 0)
        ≤ ∑' s2,z5 S2 s2:=Q1
          (λ s2↦ by split_ifs;simp;simp[zE S2 h2 s2])
          (z9 h2 (C:=1) (λ _↦ by split_ifs <;> norm_num) (λ _↦ by split_ifs <;> norm_num))
          (yM S2 h2)
      _=1:=xV S2 h2))
 by_cases b8:z3 S1 s1
 ·apply Qa                        _ (zE S1 h1 s1)
  by_cases h4:1≤ nu s1
  ·rw[Qf     h4]
   calc (1:R)=∑' s2,z5 S2 s2:=(xV S2 h2).symm
     _≤∑' s2,z5 S2 s2*(if 1≤ nu (s1*s2) then (1:R) else 0):=by
       refine Q1 (λ s2↦ ?_) (yM S2 h2)
         (z9 h2 (C:=1) (λ _↦ by split_ifs <;> norm_num) (λ _↦ by split_ifs <;> norm_num))
       by_cases b7:z3 S2 s2
       · have h9:Nat.Coprime s1 s2:=zV h0 b8 b7
         have h5:1≤ nu (s1*s2):=h4.trans (rN h9 b7.1);rw[Qf h5,mul_one]
       · simp[z5,b7]
  ·rw[Qe h4]
   exact Z5 (λ s2↦ Qh (zE S2 h2 s2) (by split_ifs <;> norm_num))
 ·simp[z5,b8]
lemma s3 (y:ℕ):vM y≤ d_lim :=
 le_ciSup ⟨1,Set.forall_mem_range.2 q8⟩ y
lemma vA (y:ℕ) {ε : R} (hε : 0 < ε) :
  ∀ᶠ N in Filter.atTop,vM y - ε < (x9 N:R)/(N:R):=by
 have h1:=xD y (λ s↦ 1≤ nu s);have h2:=wU y;have h0:=h1.sub h2;rw[sub_zero] at h0;have ft:=(Metric.tendsto_atTop.1 h0) ε hε
 filter_upwards [Filter.eventually_ge_atTop (max ft.choose 1)] with N hN
 have h5:(0:R)<(N:R):=by
  exact_mod_cast (Zc Nat.zero_lt_one ((Q0 _ 1).trans hN))
 have h3:=ft.choose_spec N ((Q5 _ 1).trans hN);rw[Zy,XD] at h3;have h6:(Ico 1 N).filter (λ k↦ 1≤ nu (z7 y k)) ⊆
   (Ico 1 N).filter (λ k↦ k< nusigma k) ∪
   (Ico 1 N).filter (λ k↦ zD y k=1):=by
  intro k hk;simp only[mem_filter,mem_Ico,mem_union] at hk ⊢
  by_cases f5:zD y k=1
  ·right;exact ⟨hk.1,f5⟩
  ·left
   refine ⟨hk.1,(tX hk.1.1).1 ?_⟩;have h7:k=z7 y k*zD y k:=(zT y k).symm;rw[h7,xR (w1 (y:=y) hk.1.1)];have tq:0< zD y k:=(yD (y:=y) hk.1.1).1;have i7:2≤ zD y k:=by omega
   have k6:=qH i7;have zk:0≤ gU (z7 y k)*nu (zD y k) :=
    Qh (v9 _) (yT _)
   nlinarith
 have h4:=(QO h6).trans (Zk _ _);have xe:(((Ico 1 N).filter (λ k↦ 1≤ nu (z7 y k))).card:R)/(N:R) -
   (((Ico 1 N).filter (λ k↦ zD y k=1)).card:R)/(N:R) ≤
   (x9 N:R)/(N:R):=by
  rw[<-sub_div];apply Qb _ h5.le
  have:(((Ico 1 N).filter (λ k↦ 1≤ nu (z7 y k))).card:R) ≤
    (x9 N:R) +
    (((Ico 1 N).filter (λ k↦ zD y k=1)).card:R):=by
   exact_mod_cast h4
  linarith
 unfold vM at *
 linarith
noncomputable def q9 (p e:ℕ):R :=
 if e=0 then 1 else if e=1 then ((p:R)+1)/(p:R) else (p:R)/((p:R)-1)
noncomputable def G (r:ℕ):R :=
 ∏ p∈r.primeFactors,q9 p (r.factorization p)
noncomputable def wT (t p e:ℕ):R :=
 if e=0 then 1
 else if e=1 then (((p:R)+1)/(p:R))^t-1
 else if e=2 then ((p:R)/((p:R)-1))^t-(((p:R)+1)/(p:R))^t
 else 0
noncomputable def H (t d:ℕ):R :=
 ∏ p∈d.primeFactors,wT t p (d.factorization p)
lemma tR {p:ℕ} (hp:p.Prime) (e:ℕ):g (p^e)≤ q9 p e:=by
 unfold q9;split_ifs with h0 h1
 ·subst h0;simp[r6]
 ·subst h1;rw[pow_one,wM hp]
 ·exact (wD hp).le
lemma qJ {r:ℕ} (hr:0< r):g r≤G r:=by
 rw[uT hr,G];exact Z7 (λ p _↦ yQ _)
  (λ p hp↦ tR (Nat.prime_of_mem_primeFactors hp) _)
lemma u8 (t:ℕ) {p:ℕ} (hp:p.Prime) (e:ℕ):0≤ wT t p e:=by
 unfold wT;have f0:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have h2:(0:R)<(p:R):=by linarith
 have h3:(0:R)<(p:R)-1:=by linarith
 split_ifs
 ·norm_num
 ·have h1:(1:R)≤((p:R)+1)/(p:R):=by rw[le_div_iff₀ h2];linarith
  have:(1:R)≤(((p:R)+1)/(p:R))^t:=one_le_pow₀ h1
  linarith
 ·have h1:((p:R)+1)/(p:R)≤(p:R)/((p:R)-1):=by
   rw[div_le_div_iff₀ h2 h3];nlinarith
  have h0:(0:R)≤((p:R)+1)/(p:R):=by positivity
  have:=pow_le_pow_left₀ h0 h1 t
  linarith
 ·norm_num
lemma rT (t d:ℕ):0≤H t d:=by
 unfold H;exact Z4 (λ p hp↦ u8 t (Nat.prime_of_mem_primeFactors hp) _)
lemma qF (t:ℕ):H t 1=1:=by simp[H]
lemma qI (t:ℕ) {m n:ℕ} (hm:m≠0) (hn:n≠0) (d0:Nat.Coprime m n) :
  H t (m*n)=H t m*H t n:=by
 unfold H;rw[Nat.primeFactors_mul hm hn];have h1:Disjoint m.primeFactors n.primeFactors:=d0.disjoint_primeFactors;rw[prod_union h1]
 congr 1
 ·refine ZW rfl λ p hp↦ ?_
  rw[Qn hm hn,Finsupp.add_apply];have h0:n.factorization p=0 :=
   Finsupp.notMem_support_iff.1 (by rw[Qd];exact Qm.1 h1 hp)
  rw[h0,add_zero]
 ·refine ZW rfl λ p hp↦ ?_
  rw[Qn hm hn,Finsupp.add_apply];have h0:m.factorization p=0 :=
   Finsupp.notMem_support_iff.1 (by rw[Qd];exact Xf.1 h1 hp)
  rw[h0,zero_add]
lemma r7 (t:ℕ) {p:ℕ} (hp:p.Prime) (e:ℕ):H t (p^e)=wT t p e:=by
 by_cases he:e=0
 ·subst he;simp[H,wT]
 ·unfold H
  rw[Nat.primeFactors_pow p he,hp.primeFactors,prod_singleton,
   Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,hp.factorization_self,mul_one]
lemma r8 (t:ℕ) {p:ℕ} (hp:p.Prime) (e:ℕ) :
  ∑ d∈(p^e).divisors,H t d=q9 p e^t:=by
 rw[Nat.divisors_prime_pow hp,sum_map];simp only[Function.Embedding.coeFn_mk,r7 t hp];rcases e with _ | _ | e
 ·simp[wT,q9]
 ·simp[Finset.sum_range_succ,wT,q9]
 ·rw[Finset.sum_range_succ',Finset.sum_range_succ',Finset.sum_range_succ']
  have h0:∑ x∈range e,wT t p (x+1+1+1)=0 :=
   ZQ (λ x _↦ by simp[wT])
  rw[h0,zero_add];simp[wT,q9]
lemma rU (t:ℕ) {r:ℕ} (hr:0< r) :
  G r^t=∑ d∈r.divisors,H t d:=by
 have h2:∀ {m n:ℕ},m≠0→ n≠0→ Nat.Coprime m n →
   ∑ d∈(m*n).divisors,H t d=(∑ d∈m.divisors,H t d)*(∑ d∈n.divisors,H t d):=by
  intro m n hm hn h1;have h9:Set.InjOn (λ p:ℕ × ℕ↦ p.1*p.2) ↑(m.divisors ×ˢ n.divisors):=by
   rintro ⟨a1,a2⟩ ha ⟨b1,b2⟩ hb a5;dsimp only at a5;simp only[Finset.coe_product,Set.mem_prod,Finset.mem_coe,Nat.mem_divisors] at ha hb;have ix:a1 ∣ b1 :=
    ((h1.coprime_dvd_left ha.1.1).coprime_dvd_right hb.2.1).dvd_of_dvd_mul_right (a5 ▸ dvd_mul_right a1 a2)
   have wu:b1 ∣ a1 :=
    ((h1.coprime_dvd_left hb.1.1).coprime_dvd_right ha.2.1).dvd_of_dvd_mul_right (a5.symm ▸ dvd_mul_right b1 b2)
   have eq1:a1=b1:=Xt ix wu;have h3:0< a1:=QA ha.1.1 (Q8 hm);exact Prod.ext eq1 (ZR h3 (eq1 ▸ a5))
  have hc:(m.divisors ×ˢ n.divisors).image (λ p:ℕ × ℕ↦ p.1*p.2)=(m*n).divisors:=by
   ext d;simp only[mem_image,Finset.mem_product,Nat.mem_divisors];constructor
   ·rintro ⟨⟨a,b⟩,⟨⟨ha,_⟩,⟨hb,_⟩⟩,rfl⟩
    exact ⟨Xz ha hb,Xg hm hn⟩
   ·rintro ⟨hd,_⟩
    have ha:d.gcd m ∣ m:=QU d m;have hb:d.gcd n ∣ n:=QU d n;have a5:d.gcd m*d.gcd n=d:=by
     have:=Nat.Coprime.gcd_mul d h1
     rw[X1 hd] at this;exact this.symm
    exact ⟨(d.gcd m,d.gcd n),⟨⟨ha,hm⟩,⟨hb,hn⟩⟩,a5⟩
  rw[<-hc,sum_image h9,Finset.sum_mul_sum,<-Finset.sum_product'];refine Qs rfl λ p hp↦ ?_;rcases Finset.mem_product.1 hp with ⟨c5,f0⟩;have ab:=Nat.mem_divisors.1 c5;have ar:=Nat.mem_divisors.1 f0;have h6:p.1≠0:=(QA ab.1 (Q8 hm)).ne';have h5:p.2≠0:=(QA ar.1 (Q8 hn)).ne';exact qI t h6 h5 ((h1.coprime_dvd_left ab.1).coprime_dvd_right ar.1)
 have h0:∀ (S:E) (f:ℕ→ ℕ),(∀ p∈S,p.Prime) →
   ∑ d∈(∏ p∈S,p^f p).divisors,H t d=∏ p∈S,q9 p (f p)^t:=by
  intro S f hS
  induction S using Finset.induction_on with
  | empty=>simp[qF]
  | @insert q S hq ih =>
   have h4:=hS q (Qy q S);have hS' : ∀ p∈S,p.Prime:=fun p hp=>hS p (Qu hp);have h1:Nat.Coprime (q^f q) (∏ p∈S,p^f p):=by
    refine Za λ p hp↦ ?_;exact ((QC h4 (hS' p hp)).2 (λ h↦ hq (h ▸ hp))).pow _ _
   have h8:q^f q≠0:=QP _ h4.ne_zero;have h7:∏ p∈S,p^f p≠0 :=
    Finset.prod_ne_zero_iff.2 (λ p hp↦ QP _ (hS' p hp).ne_zero)
   rw[Q9 hq,h2 h8 h7 h1,r8 t h4,ih hS',
    Q9 hq]
 rw[G,<-Finset.prod_pow]
 conv_rhs=>rw[<-Xl hr.ne',Finsupp.prod,Qd]
 exact (h0 r.primeFactors (λ p↦ r.factorization p)
  (λ p hp↦ Nat.prime_of_mem_primeFactors hp)).symm
def z0 (y D:ℕ):E:=(Ioc y D).filter Nat.Prime
lemma sL (t y D:ℕ) :
  ∑ d∈(Icc 1 D).filter (λ d↦ x8 y d),H t d/(d:R) ≤
   ∏ p∈z0 y D,(1+wT t p 1/(p:R)+wT t p 2/(p:R)^2):=by
 suffices h:∀ (S:E),(∀ p∈S,p.Prime) →
   ∀ (A:E),(∀ d∈A,z3 S d) →
    ∑ d∈A,H t d/(d:R) ≤
     ∏ p∈S,(1+wT t p 1/(p:R)+wT t p 2/(p:R)^2) by
  refine h (z0 y D) (λ p hp↦ (mem_filter.1 hp).2)
   ((Icc 1 D).filter (λ d↦ x8 y d)) ?_
  intro d hd;simp only[mem_filter,mem_Icc] at hd;refine ⟨hd.2.1,λ p hp a7↦ ?_⟩;simp only[z0,mem_filter,mem_Ioc];exact ⟨⟨hd.2.2 p hp a7,(Zt hd.2.1 a7).trans hd.1.2⟩,hp⟩
 intro S hS
 induction S using Finset.induction_on with
 | empty =>
  intro A hA;rw[prod_empty];have hn:A ⊆ {1}:=by
   intro d hd;rw[mem_singleton];have b9:=hA d hd;by_contra a6;obtain ⟨p,hp,a7⟩:=Qx a6;exact notMem_empty p (b9.2 p hp a7)
  calc ∑ d∈A,H t d/(d:R)
      ≤ ∑ d∈({1}:E),H t d/(d:R) :=
        Qo hn (λ d _ _↦ Ql (rT t d) (Qt d))
    _=1:=by simp[qF]
 | @insert q S hq ih =>
  intro A hA;have h6:q.Prime:=hS q (Qy q S);have hS' : ∀ p∈S,p.Prime:=fun p hp=>hS p (Qu hp);rw[Q9 hq];set A0:=A.filter (λ d↦ d.factorization q=0);set A1:=A.filter (λ d↦ d.factorization q=1);set A2:=A.filter (λ d↦ d.factorization q=2);have h5:∑ d∈A,H t d/(d:R) =
    ∑ d∈A0,H t d/(d:R)+∑ d∈A1,H t d/(d:R)+∑ d∈A2,H t d/(d:R):=by
   have hc:∑ d∈A,H t d/(d:R) =
     ∑ d∈A.filter (λ d↦ d.factorization q≤2),H t d/(d:R):=by
    symm;refine Wb (QM _ _) λ d hd i5↦ ?_;simp only[mem_filter,not_and,not_le] at i5;have k6:2< d.factorization q:=i5 hd;have hi:q∈d.primeFactors:=by
     rw[<-Qd];exact Qg.2 (by omega)
    have h0:H t d=0:=by
     unfold H;refine Finset.prod_eq_zero hi ?_;unfold wT
     have:d.factorization q≠0:=by omega
     have:d.factorization q≠1:=by omega
     have:d.factorization q≠2:=by omega
     simp[*]
    rw[h0,zero_div]
   rw[hc];have hb:Disjoint A0 A1:=XG.2 (λ _ _ h0 h1↦ by omega)
   have h8:Disjoint (A0 ∪ A1) A2:=Qm.2 λ d ab ar↦ by
    simp only[mem_union,A0,A1,A2,mem_filter] at ab ar;omega
   have hh:A.filter (λ d↦ d.factorization q≤2)=(A0 ∪ A1) ∪ A2:=by
    ext d;simp only[mem_union,A0,A1,A2,mem_filter];constructor
    ·rintro ⟨hd,c0⟩
     have:d.factorization q=0∨d.factorization q=1∨d.factorization q=2:=by omega
     rcases this with h | h | h
     ·exact Or.inl (Or.inl ⟨hd,h⟩)
     ·exact Or.inl (Or.inr ⟨hd,h⟩)
     ·exact Or.inr ⟨hd,h⟩
    ·rintro ((⟨hd,h⟩ | ⟨hd,h⟩) | ⟨hd,h⟩) <;> exact ⟨hd,by omega⟩
   rw[hh,sum_union h8,sum_union hb]
  rw[h5];have h7:∀ (e:ℕ) (Ae:E),Ae ⊆ A→ (∀ d∈Ae,d.factorization q=e) →
    ∑ d∈Ae,H t d/(d:R) ≤
     (wT t q e/(q:R)^e) *
      ∏ p∈S,(1+wT t p 1/(p:R)+wT t p 2/(p:R)^2):=by
   intro e Ae qp he;set Be:=Ae.image (λ d↦ d/q^e);have h9:∀ m∈Be,z3 S m:=by
    intro m hm;rcases mem_image.1 hm with ⟨d,hd,rfl⟩;have b9:=hA d (qp hd);have h3:q^e ∣ d:=by rw[<-he d hd];exact Nat.ordProj_dvd d q
    have h4:0< d/q^e:=XM (Zt b9.1 h3) (Q3 h6.pos e);refine ⟨h4,λ p hp a7↦ ?_⟩;have hj:=b9.2 p hp (a7.trans (Xn h3));rcases mem_insert.1 hj with c2 | aa
    ·exfalso
     subst c2;have ho:p^e*(d/p^e)=d:=QN h3;have hs:=congrArg (λ n↦ n.factorization p) ho;rw[Qn (QP _ hp.ne_zero) h4.ne',Finsupp.add_apply,
      Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,hp.factorization_self,mul_one,
      he d hd] at hs
     have n7:=Zd hp h4.ne' a7;omega
    ·exact aa
   have hr:Set.InjOn (λ d↦ d/q^e) ↑Ae:=by
    intro d1 ab d2 ar a5;dsimp only at a5;have h1:q^e ∣ d1:=by rw[<-he d1 ab];exact Nat.ordProj_dvd d1 q
    have h2:q^e ∣ d2:=by rw[<-he d2 ar];exact Nat.ordProj_dvd d2 q
    rw[<-QN h1,<-QN h2,a5]
   have ha:∑ d∈Ae,H t d/(d:R) =
     (wT t q e/(q:R)^e)*∑ m∈Be,H t m/(m:R):=by
    rw[Z8,sum_image hr];refine Qs rfl λ d hd↦ ?_;have b9:=hA d (qp hd);have h3:q^e ∣ d:=by rw[<-he d hd];exact Nat.ordProj_dvd d q
    have h4:0< d/q^e:=XM (Zt b9.1 h3) (Q3 h6.pos e);have ht:Nat.Coprime (q^e) (d/q^e):=by
     have hk:=h9 (d/q^e) (ZV _ hd)
     by_cases bi:e=0
     ·subst bi;simp
     ·rw[Nat.coprime_pow_left_iff (Q8 bi)]
      exact h6.coprime_iff_not_dvd.2 (λ a7↦ hq (hk.2 q h6 a7))
    have hl:d=q^e*(d/q^e):=(QN h3).symm
    conv_lhs=>rw[hl]
    rw[qI t (QP _ h6.ne_zero) h4.ne' ht,r7 t h6 e,
     Nat.cast_mul,Nat.cast_pow]
    ring
   rw[ha];exact Qa (ih hS' Be h9)
    (Ql (u8 t h6 e) (by positivity))
  have bk:=h7 0 A0 (QM _ _) (λ d hd↦ (mem_filter.1 hd).2);have vw:=h7 1 A1 (QM _ _) (λ d hd↦ (mem_filter.1 hd).2);have hb2:=h7 2 A2 (QM _ _) (λ d hd↦ (mem_filter.1 hd).2);have hg:wT t q 0/(q:R)^0=1:=by simp[wT]
  have hf:wT t q 1/(q:R)^1=wT t q 1/(q:R):=by rw[pow_one]
  rw[hg,one_mul] at bk;rw[hf] at vw;linarith
lemma sK {p:ℕ} (hp:p.Prime) :
  wT 1 p 1/(p:R)+wT 1 p 2/(p:R)^2≤1/((p:R)*((p:R)-1)):=by
 have f0:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have b0:(0:R)<(p:R):=by linarith
 have c5:(0:R)<(p:R)-1:=by linarith
 simp only[wT,show (1:ℕ)≠0 by omega,show (2:ℕ)≠0 by omega,
  show (2:ℕ)≠1 by omega,↓reduceIte,pow_one]
 rw[div_add_div _ _ b0.ne' (QP 2 b0.ne')];rw[div_le_div_iff₀ (by positivity) (by positivity)]
 field_simp[b0.ne',c5.ne'];nlinarith
lemma uN (y D:ℕ) (hy:1≤ y) :
  ∑ n∈Ioc y D,1/((n:R)*((n:R)-1))≤1/(y:R):=by
 by_cases hDy:D≤ y
 ·rw[Finset.Ioc_eq_empty (by omega),sum_empty]
  positivity
 ·have h0:∀ k,∑ n∈Ioc y (y+k),1/((n:R)*((n:R)-1)) =
    1/(y:R)-1/((y+k:ℕ):R):=by
   intro k
   induction k with
   | zero=>simp
   | succ k ihk =>
    have o6:Ioc y (y+(k+1))=insert (y+k+1) (Ioc y (y+k)):=by
     ext x;simp only[mem_Ioc,mem_insert];omega
    have h3:y+k+1 ∉ Ioc y (y+k):=by simp
    rw[o6,QB h3,ihk];have h1:(0:R)<((y+k:ℕ):R):=by exact_mod_cast (by omega:0< y+k)
    have h2:(0:R)<((y+k+1:ℕ):R):=by exact_mod_cast (by omega:0< y+k+1)
    push_cast at h1 h2 ⊢;field_simp[h1.ne',h2.ne'];ring
  have h4:D=y+(D-y):=by omega
  rw[h4,h0 (D-y)]
  have:(0:R)≤1/((y+(D-y):ℕ):R):=by positivity
  linarith
lemma w4 (y D:ℕ) (hy:1≤ y) :
  ∑ p∈z0 y D,1/((p:R)*((p:R)-1))≤1/(y:R):=by
 calc ∑ p∈z0 y D,1/((p:R)*((p:R)-1))
     ≤ ∑ n∈Ioc y D,1/((n:R)*((n:R)-1)) :=
       Qo                                    (QM            _ _) (λ   n hn _↦ by
         have h1:(2:R)≤(n:R):=by
           have:=(mem_Ioc.1 hn).1;exact_mod_cast (by omega:2≤ n)
         have:(0:R)<(n:R)-1:=by linarith
         positivity)
   _≤1/(y:R):=uN y D hy
lemma tB (y D:ℕ) (hy:2≤ y) :
  ∑ d∈(Icc 1 D).filter (λ d↦ x8 y d),H 1 d/(d:R) ≤
   exp (1/(y:R)):=by
 calc ∑ d∈(Icc 1 D).filter (λ d↦ x8 y d),H 1 d/(d:R)
     ≤ ∏ p∈z0 y D,(1+wT 1 p 1/(p:R)+wT 1 p 2/(p:R)^2) :=
       sL 1 y D
   _≤∏ p∈z0 y D,exp (1/((p:R)*((p:R)-1))):=by
       refine Z7 (λ p hp↦ ?_) (λ p hp↦ ?_)
       · have h0:=(mem_filter.1 hp).2
         have:=u8 1 h0 1
         have:=u8 1 h0 2
         positivity
       · have h0:=(mem_filter.1 hp).2
         calc 1+wT 1 p 1/(p:R)+wT 1 p 2/(p:R)^2
             ≤ 1+1/((p:R)*((p:R)-1)):=by linarith [sK h0]
           _≤ exp (1/((p:R)*((p:R)-1))):=by
               linarith [Z0 (1/((p:R)*((p:R)-1)))]
   _=exp (∑ p∈z0 y D,1/((p:R)*((p:R)-1))):=(ZZ _ _).symm
   _≤ exp (1/(y:R)):=Q2.2 (w4 y D (by omega))
lemma sD {u:R} (hu:u<1):exp u≤1/(1-u):=by
 have h1:1-u≤ exp (-u):=by linarith [Z0 (-u)]
 rw[ZA] at h1;have h2:0<1-u:=by linarith
 have h0:0< exp u:=QG u;rw[le_div_iff₀ h2]
 have:=Qa h1 h0.le
 rw[mul_inv_cancel₀ h0.ne'] at this;linarith
lemma tQ {y N:ℕ} (hy:2≤ y) (hN:1≤N) {δ : R} (hδ : 0 < δ) :
  (((Ico 1 N).filter (λ k↦ 1+δ < g (zD y k))).card:R)/(N:R) ≤
   1/(δ*((y:R)-1)):=by
 have h8:(0:R)<(N:R):=by exact_mod_cast hN
 have ey:(0:R)<(y:R)-1:=by
  have:(2:R)≤(y:R):=by exact_mod_cast hy
  linarith
 have h9:∑ k∈Ico 1 N,(g (zD y k)-1) ≤
   (N:R)*(exp (1/(y:R))-1):=by
  have hh:∑ k∈Ico 1 N,(g (zD y k)-1) ≤
    ∑ k∈Ico 1 N,∑ d∈(zD y k).divisors.erase 1,H 1 d:=by
   refine QE λ k hk↦ ?_;have hl:0< k:=(mem_Ico.1 hk).1;have h5:0< zD y k:=(yD (y:=y) hl).1;have hq:1∈(zD y k).divisors:=Nat.one_mem_divisors.2 h5.ne';have sh:∑ d∈(zD y k).divisors,H 1 d =
     ∑ d∈(zD y k).divisors.erase 1,H 1 d+1:=by
    rw[<-qF 1];exact (Finset.sum_erase_add _ _ hq).symm
   have hg:=qJ h5;have hG:=rU 1 h5;rw[pow_one] at hG;linarith
  have hf:∑ k∈Ico 1 N,∑ d∈(zD y k).divisors.erase 1,H 1 d ≤
    ∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),
     H 1 d*(((Ico 1 N).filter (λ k↦ d ∣ k)).card:R):=by
   have hm:∀ k∈Ico 1 N,
     ∑ d∈(zD y k).divisors.erase 1,H 1 d ≤
     ∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),
      if d ∣ k then H 1 d else 0:=by
    intro k hk;rw[<-ZD];refine Qo ?_ (λ d _ _↦ rT 1 d);intro d hd;simp only[mem_erase,Nat.mem_divisors,mem_filter,mem_Icc] at hd ⊢;have m6:=(mem_Ico.1 hk).1;have va:=(mem_Ico.1 hk).2;have h7:zD y k ∣ k:=⟨z7 y k,by rw[QX,zT]⟩
    have h3:d ∣ k:=hd.2.1.trans h7;have h4:0< d:=QA h3 m6;have ht:d≤N:=(Zt m6 h3).trans va.le;have hj:x8 y d:=⟨h4,λ p hp mg ↦
     (yD (y:=y) m6).2 p hp (mg.trans hd.2.1)⟩
    exact ⟨⟨⟨by omega,ht⟩,hj⟩,h3⟩
   calc ∑ k∈Ico 1 N,∑ d∈(zD y k).divisors.erase 1,H 1 d
       ≤ ∑ k∈Ico 1 N,∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),
           if d ∣ k then H 1 d else 0:=QE hm
     _=∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),
           ∑ k∈Ico 1 N,if d ∣ k then H 1 d else 0:=Finset.sum_comm
     _=∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),
           H 1 d*(((Ico 1 N).filter (λ k↦ d ∣ k)).card:R):=by
         refine Qs rfl λ d _↦ ?_;rw[Finset.sum_ite,sum_const,nsmul_eq_mul,Finset.sum_const_zero,add_zero,QX]
  have he:∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),
     H 1 d*(((Ico 1 N).filter (λ k↦ d ∣ k)).card:R) ≤
    (N:R)*∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),H 1 d/(d:R):=by
   rw[Z8];refine      QE         λ   d hd↦ ?_;have h4:0< d:=(mem_filter.1 hd).2.1;have hb:(0:R)<(d:R):=QZ.2           h4;have h6:((Ico 1 N).filter (λ   k↦ d ∣ k)).card≤N/d:=by
    calc ((Ico 1 N).filter (λ k↦ d ∣ k)).card
        ≤ ((Icc 1 (N/d)).image (λ m↦ d*m)).card:=by
          refine QO λ k hk↦ ?_;simp only[mem_filter,mem_Ico,mem_image,mem_Icc] at hk ⊢;rcases hk.2 with ⟨m,rfl⟩;have mq:1≤ m:=by
            by_contra h0;have:m=0:=by omega
            rw[this,mul_zero] at hk;omega
          have hv:m≤N/d:=(Xc h4).2 (by linarith)
          exact ⟨m,⟨mq,hv⟩,rfl⟩
      _≤(Icc 1 (N/d)).card:=Finset.card_image_le
      _=N/d:=by rw[Nat.card_Icc,Nat.add_sub_cancel]
   have hw:(((Ico 1 N).filter (λ k↦ d ∣ k)).card:R)≤(N:R)/(d:R):=by
    calc (((Ico 1 N).filter (λ k↦ d ∣ k)).card:R)
        ≤ ((N/d:ℕ):R):=by exact_mod_cast h6
      _≤(N:R)/(d:R):=by
          rw[le_div_iff₀ hb];exact_mod_cast ZJ N d
   have:=Qa hw (rT 1 d)
   linarith [show H 1 d*((N:R)/(d:R))=(N:R)*(H 1 d/(d:R)) by ring]
  have hc:∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),H 1 d/(d:R) ≤
    exp (1/(y:R))-1:=by
   have hi:(Icc 1 N).filter (λ d↦ x8 y d) =
     insert 1 ((Icc 2 N).filter (λ d↦ x8 y d)):=by
    ext d;simp only[mem_filter,mem_Icc,mem_insert];constructor
    ·rintro ⟨⟨h1,h2⟩,hr⟩
     by_cases ab:d=1
     ·left;exact ab
     ·right;exact ⟨⟨by omega,h2⟩,hr⟩
    ·rintro (rfl | ⟨⟨h2,hN'⟩,hr⟩)
     ·exact ⟨⟨Qp 1,hN⟩,⟨Nat.zero_lt_one,λ _ hp a7↦ absurd (XJ a7) hp.ne_one⟩⟩
     ·exact ⟨⟨by omega,hN'⟩,hr⟩
   have hs:1 ∉ (Icc 2 N).filter (λ d↦ x8 y d):=by simp
   have ho:=tB y N hy;rw[hi,QB hs,qF,Nat.cast_one,div_one] at ho;linarith
  calc ∑ k∈Ico 1 N,(g (zD y k)-1)
      ≤ (N:R)*∑ d∈(Icc 2 N).filter (λ d↦ x8 y d),H 1 d/(d:R) :=
        hh.trans (hf.trans he)
    _≤(N:R)*(exp (1/(y:R))-1):=Qa hc h8.le
 have hn:exp (1/(y:R))-1≤1/((y:R)-1):=by
  have a8:1/(y:R)<1:=by
   rw[Zo (by positivity)];exact_mod_cast (by omega:1< y)
  have h1:=sD a8;have ez:(y:R)≠0:=by exact_mod_cast (by omega:y≠0)
  have:1/(1-1/(y:R))-1=1/((y:R)-1):=by field_simp[ez,ey.ne'];ring
  linarith
 have ha : δ*(((Ico 1 N).filter (λ k↦ 1+δ < g (zD y k))).card:R) ≤
   ∑ k∈Ico 1 N,(g (zD y k)-1):=by
  calc δ*(((Ico 1 N).filter (λ k↦ 1+δ < g (zD y k))).card:R)
      = ∑ _k∈(Ico 1 N).filter (λ k↦ 1+δ < g (zD y k)),δ:=by
        rw[sum_const,nsmul_eq_mul,QX]
    _≤∑ k∈(Ico 1 N).filter (λ k↦ 1+δ < g (zD y k)),
          (g (zD y k)-1) :=
        QE (λ k hk↦ by linarith [(mem_filter.1 hk).2])
    _≤∑ k∈Ico 1 N,(g (zD y k)-1) :=
        Qo                                    (QM            _ _) (λ   k hk _↦ by
          have:=w0 (yD (y:=y) (mem_Ico.1 hk).1).1;linarith)
 rw[div_le_div_iff₀ h8 (by positivity)]
 have hu : δ*(((Ico 1 N).filter (λ k↦ 1+δ < g (zD y k))).card:R) ≤
   (N:R)*(1/((y:R)-1)) :=
  ha.trans (h9.trans (Qa hn h8.le))
 have:=Qc hu ey.le
 have:(N:R)*(1/((y:R)-1))*((y:R)-1)=(N:R):=by field_simp[ey.ne']
 nlinarith
lemma wZ {y N:ℕ} (hy:1≤ y) (hN:1≤N) :
  (((Ico 1 N).filter (λ k↦ ¬ Squarefree (zD y k))).card:R)/(N:R) ≤
   1/(y:R):=by
 have h9:(0:R)<(N:R):=by exact_mod_cast hN
 have hd:(Ico 1 N).filter (λ k↦ ¬ Squarefree (zD y k)) ⊆
   ((Icc (y+1) N).filter Nat.Prime).biUnion
    (λ p↦ (Ico 1 N).filter (λ k↦ p^2 ∣ k)):=by
  intro k hk;simp only[mem_filter,mem_Ico] at hk;have hr:=yD (y:=y) hk.1.1;rw[Q6] at hk;have hb:=hk.2;push Not at hb;obtain ⟨p,hp,f0⟩:=hb;have h5:p ∣ zD y k:=Zs (dvd_mul_left p p) f0;have n9:y< p:=hr.2 p hp h5;have h4:p^2 ∣ k:=by
   have hg:zD y k ∣ k:=⟨z7 y k,by rw[QX,zT]⟩
   rw[sq];exact Zs f0 hg
  have h7:p≤N:=by
   have c0:p*p≤ k:=Zt hk.1.1 (by rwa [<-sq])
   have c5:p≤ p*p:=Nat.le_mul_self p;omega
  exact Finset.mem_biUnion.2 ⟨p,mem_filter.2 ⟨mem_Icc.2 ⟨by omega,h7⟩,hp⟩,
   mem_filter.2 ⟨mem_Ico.2 hk.1,h4⟩⟩
 have hc:(((Ico 1 N).filter (λ k↦ ¬ Squarefree (zD y k))).card:R) ≤
   ∑ p∈(Icc (y+1) N).filter Nat.Prime,(N:R)/((p:R)^2):=by
  calc (((Ico 1 N).filter (λ k↦ ¬ Squarefree (zD y k))).card:R)
      ≤ ((((Icc (y+1) N).filter Nat.Prime).biUnion
          (λ p↦ (Ico 1 N).filter (λ k↦ p^2 ∣ k))).card:R):=by
        exact_mod_cast QO hd
    _≤∑ p∈(Icc (y+1) N).filter Nat.Prime,
          (((Ico 1 N).filter (λ k↦ p^2 ∣ k)).card:R):=by
        exact_mod_cast Finset.card_biUnion_le
    _≤∑ p∈(Icc (y+1) N).filter Nat.Prime,(N:R)/((p:R)^2):=by
        refine QE         λ   p hp↦ ?_;have he:p.Prime:=(mem_filter.1 hp).2;have h3:0< p^2:=Q3      he.pos 2;have hh:((Ico 1 N).filter (λ   k↦ p^2 ∣ k)).card≤N/(p^2):=by
          have hf:((Ico 1 N).filter (λ k↦ p^2 ∣ k)).card ≤
              (Icc 1 (N/(p^2))).card:=by
            refine Finset.card_le_card_of_injOn (λ k↦ k/p^2) ?_ ?_
            · intro k hk
              simp only[Finset.mem_coe,mem_filter,mem_Ico,mem_Icc] at hk ⊢;refine ⟨?_,Xi hk.1.2.le⟩;rcases hk.2 with ⟨m,rfl⟩;have hm:0< m:=by
                by_contra h;have h0:m=0:=by omega
                subst h0;simp at hk
              rw[Zl _ h3];omega
            · intro k1 m6 k2 aq a5
              simp only[Finset.mem_coe,mem_filter] at m6 aq;have h1:=QN m6.2;have h2:=QN aq.2;rw[<-h1,<-h2];exact congrArg (p^2*·) a5
          simpa using hf
        have ha:(0:R)<(p:R)^2:=by exact_mod_cast h3
        have h8:((N/(p^2):ℕ):R)≤(N:R)/((p:R)^2):=by
          rw[le_div_iff₀ ha];exact_mod_cast ZJ N (p^2)
        exact Zg (by exact_mod_cast hh) h8
 have h6:∑ p∈(Icc (y+1) N).filter Nat.Prime,(1:R)/((p:R)^2)≤1/(y:R):=by
  calc ∑ p∈(Icc (y+1) N).filter Nat.Prime,(1:R)/((p:R)^2)
      ≤ ∑ p∈(Icc (y+1) N).filter Nat.Prime,(1:R)/((p:R)*((p:R)-1)):=by
        refine QE λ p hp↦ ?_;have f0:(2:R)≤(p:R):=by exact_mod_cast (mem_filter.1 hp).2.two_le
        rw[sq];exact QD (by nlinarith) (by nlinarith)
    _≤1/(y:R):=by
        have a5:(Icc (y+1) N).filter Nat.Prime=z0 y N:=by
          ext p;simp only[mem_filter,mem_Icc,z0,mem_Ioc];constructor <;> rintro ⟨⟨h1,h2⟩,hp⟩ <;> exact ⟨⟨by omega,h2⟩,hp⟩
        rw[a5];exact w4 y N hy
 calc (((Ico 1 N).filter (λ k↦ ¬ Squarefree (zD y k))).card:R)/(N:R)
     ≤ (∑ p∈(Icc (y+1) N).filter Nat.Prime,(N:R)/((p:R)^2))/(N:R) :=
       Qb hc h9.le
   _=∑ p∈(Icc (y+1) N).filter Nat.Prime,(1:R)/((p:R)^2):=by
       rw[sum_div];refine Qs rfl λ p _↦ ?_;field_simp[h9.ne']
   _≤1/(y:R):=h6
lemma vK (p:ℕ) (hp:p.Prime) :
  (∑' s:ℕ,z5 {p} s*(if p^2 ∣ s then (1:R) else 0))=1/((p:R)^2):=by
 rw[zP p hp];have c5:(1:R)<(p:R):=by exact_mod_cast hp.one_lt
 have b0:(p:R)≠0:=by linarith
 have h4:0≤1-1/(p:R):=by
  have:1/(p:R)≤1:=by rw[Q7 (by linarith)];linarith
  linarith
 have h5:(∑' e:ℕ,(1-1/(p:R))/(p:R)^e*(if p^2 ∣ p^e then (1:R) else 0)) =
   ∑' e:ℕ,(1-1/(p:R))*(1/(p:R))^e*(if p^2 ∣ p^e then (1:R) else 0):=by
  congr 1;ext e;rw[one_div,inv_pow,div_eq_mul_inv]
 rw[h5];have h1:∑' e:ℕ,(1-1/(p:R))*(1/(p:R))^e*(if p^2 ∣ p^e then (1:R) else 0) =
   ∑' e:ℕ,(1-1/(p:R))*(1/(p:R))^(e+2):=by
  have h2:Summable (λ e:ℕ↦ (1-1/(p:R))*(1/(p:R))^e*(if p^2 ∣ p^e then (1:R) else 0)):=by
   refine Qq
    (λ e↦ Qh (Qh h4 (by positivity)) (by split_ifs <;> norm_num))
    (λ e↦ by
     have dm:0≤(1-1/(p:R))*(1/(p:R))^e:=Qh h4 (by positivity)
     split_ifs
     ·exact le_of_eq (mul_one _)
     ·rw[mul_zero];exact dm)
    ((summable_geometric_of_lt_one (by positivity) (by rw[Zo (by linarith)];exact c5)).mul_left _)
  have h0:=h2.sum_add_tsum_nat_add 2;have oh:∑ i∈range 2,(1-1/(p:R))*(1/(p:R))^i*(if p^2 ∣ p^i then (1:R) else 0)=0:=by
   simp only[Finset.sum_range_succ,Finset.sum_range_zero,zero_add,pow_zero,pow_one];have h7 : ¬ p^2 ∣ 1:=by
    intro h;have:=Zt (by omega) h;nlinarith [hp.two_le]
   have h6 : ¬ p^2 ∣ p:=by
    intro h;have:=Zt hp.pos h;nlinarith [hp.two_le]
   simp[h7,h6]
  rw[oh,zero_add] at h0;rw[<-h0]
  congr 1;ext e
  have h8:p^2 ∣ p^(e+2):=ZI p (by omega)
  rw[Qf h8,mul_one]
 rw[h1];have h3:∑' e:ℕ,(1-1/(p:R))*(1/(p:R))^(e+2) =
   (1-1/(p:R))*(1/(p:R))^2*∑' e:ℕ,(1/(p:R))^e:=by
  rw[<-tsum_mul_left]
  congr 1;ext e;rw[pow_add];ring
 rw[h3,tsum_geometric_of_lt_one (by positivity) (by rw[Zo (by linarith)];exact c5)]
 have a6:1-1/(p:R)≠0:=by
  have:1/(p:R)<1:=by rw[Zo (by linarith)];exact c5
  linarith
 field_simp[b0,a6];exact QR (by linarith:(p:R)-1≠0)
lemma vH {S:E} {M0:ℕ} (nz:1≤M0)
  (hS:∀ p∈S,p.Prime∧M0< p) :
  (∑' s:ℕ,z5 S s*(if ¬ Squarefree s then (1:R) else 0))≤1/(M0:R):=by
 have ei:∀ p∈S,p.Prime:=fun p hp=>(hS p hp).1;have he:∀ s:ℕ,z5 S s*(if ¬ Squarefree s then (1:R) else 0) ≤
   ∑ p∈S,z5 S s*(if p^2 ∣ s then (1:R) else 0):=by
  intro s
  by_cases hs:z3 S s
  ·by_cases b3:Squarefree s
   ·rw[Qe (not_not.2 b3),mul_zero]
    exact ZC λ p _↦ Qh (zE S ei s) (by split_ifs <;> norm_num)
   ·rw[Qf b3,mul_one]
    rw[Q6] at b3;push Not at b3;obtain ⟨p,hp,f0⟩:=b3;have h5:p ∣ s:=Zs (dvd_mul_left p p) f0;have aa:p∈S:=hs.2 p hp h5;have gp : p^2 ∣ s:=by rwa [sq]
    have c0:=X2 (f:=fun q=>z5 S s*(if q^2 ∣ s then (1:R) else 0))
     (λ q _↦ Qh (zE S ei s) (by split_ifs <;> norm_num)) aa
    simpa [gp] using c0
  ·simp[z5,hs]
 have h0:∀ p∈S,Summable (λ s↦ z5 S s*(if p^2 ∣ s then (1:R) else 0)) :=
  λ p _↦ z9 ei (C:=1) (λ _↦ by split_ifs <;> norm_num) (λ _↦ by split_ifs <;> norm_num)
 have ha:(∑' s:ℕ,z5 S s*(if ¬ Squarefree s then (1:R) else 0)) ≤
   ∑ p∈S,∑' s:ℕ,z5 S s*(if p^2 ∣ s then (1:R) else 0):=by
  calc (∑' s:ℕ,z5 S s*(if ¬ Squarefree s then (1:R) else 0))
      ≤ ∑' s:ℕ,∑ p∈S,z5 S s*(if p^2 ∣ s then (1:R) else 0) :=
        Q1                    he
          (z9 ei (C:=1) (λ _↦ by split_ifs <;> norm_num) (λ _↦ by split_ifs <;> norm_num))
          (summable_sum h0)
    _=∑ p∈S,∑' s:ℕ,z5 S s*(if p^2 ∣ s then (1:R) else 0) :=
        Summable.tsum_finsetSum h0
 have h7:∀ p∈S,(∑' s:ℕ,z5 S s*(if p^2 ∣ s then (1:R) else 0))=1/((p:R)^2):=by
  intro p hp;have h3:p.Prime:=ei p hp;set S':=S.erase p;have h4:S={p} ∪ S':=by
   ext q;simp only[mem_union,mem_singleton,S',mem_erase]
   by_cases g2:q=p
   ·subst g2;simp[hp]
   ·simp[g2]
  have h9:Disjoint ({p}:E) S':=by
   rw[Qv];exact notMem_erase p S
  have h1:∀ q∈({p}:E),q.Prime:=fun q hq=>by rw[mem_singleton.1 hq];exact h3
  have h2:∀ q∈S',q.Prime:=fun q hq=>ei q (Qr hq);rw[h4,y6 h1 h2 h9 (C:=1) (λ _↦ by split_ifs <;> norm_num) (λ _↦ by split_ifs <;> norm_num)]
  have h6:∀ s1:ℕ,z5 {p} s1*(∑' s2:ℕ,z5 S' s2*(if p^2 ∣ s1*s2 then (1:R) else 0)) =
    z5 {p} s1*(if p^2 ∣ s1 then (1:R) else 0):=by
   intro s1
   by_cases b8:z3 {p} s1
   ·congr 1
    have hb:(∑' s2:ℕ,z5 S' s2*(if p^2 ∣ s1*s2 then (1:R) else 0)) =
      ∑' s2:ℕ,z5 S' s2*(if p^2 ∣ s1 then (1:R) else 0):=by
     congr 1;ext s2
     by_cases b7:z3 S' s2
     ·have hd:Nat.Coprime (p^2) s2:=by
       refine (h3.coprime_iff_not_dvd.2 ?_).pow_left 2;intro a7;exact notMem_erase p S (b7.2 p h3 a7)
      have hc:p^2 ∣ s1*s2↔ p^2 ∣ s1 :=
       ⟨λ h↦ hd.dvd_of_dvd_mul_right h,λ h↦ Qw h s2⟩
      simp[hc]
     ·simp[z5,b7]
    rw[hb,tsum_mul_right,xV S' h2,one_mul]
   ·simp[z5,b8]
  simp_rw[h6];exact vK p h3
 calc (∑' s:ℕ,z5 S s*(if ¬ Squarefree s then (1:R) else 0))
     ≤ ∑ p∈S,1/((p:R)^2):=by
       rw[<-Qs rfl h7];exact ha
   _≤∑ p∈z0 M0 (S.sup id),(1:R)/((p:R)*((p:R)-1)):=by
       have h8:S ⊆ z0 M0 (S.sup id):=by
         intro p hp;refine mem_filter.2 ⟨mem_Ioc.2 ⟨(hS p hp).2,ZS (f:=id) hp⟩,(hS p hp).1⟩
       refine (Qo h8 (λ _ _ _↦ by positivity)).trans ?_
       refine QE λ p hp↦ ?_;have f0:(2:R)≤(p:R):=by exact_mod_cast (mem_filter.1 hp).2.two_le
       rw[sq];exact QD (by nlinarith) (by nlinarith)
   _≤1/(M0:R):=w4 M0 (S.sup id) nz
lemma uR (M:ℕ) :
  ¬Summable (λ n:ℕ↦ if n.Prime∧M< n then (1:R)/(n:R) else 0):=by
 intro n6;have h2:Summable (λ n:ℕ↦ if n.Prime∧n≤M then (1:R)/(n:R) else 0):=by
  refine X3 (s:=range (M+1)) ?_;intro n hn;rw[mem_range] at hn;rw[Qe (by omega)]
 have h3:Summable (λ n:ℕ↦ if n.Prime then (1:R)/(n:R) else 0):=by
  have h4:=n6.add h2;refine h4.congr λ n↦ ?_
  by_cases hp:n.Prime
  ·by_cases a8:M< n
   ·rw[Qf ⟨hp,a8⟩,Qe (by omega),Qf hp,add_zero]
   ·rw[Qe (by omega),Qf ⟨hp,by omega⟩,Qf hp,zero_add]
  ·simp[hp]
 have h0:Summable (λ p:Nat.Primes↦ (1:R)/(p:ℕ)):=by
  have h1:=h3.comp_injective (ZB (p:=Nat.Prime));refine h1.congr λ p↦ ?_;simp[p.prop]
 exact Nat.Primes.not_summable_one_div h0
lemma sF (M:ℕ) (hM:3≤M) :
  ∃ I:E,(∀ p∈I,p.Prime∧M< p) ∧
   (1/2:R)≤∑ p∈I,(1/(p:R))∧(∑ p∈I,(1/(p:R)))≤1:=by
 let f:ℕ→ R:=fun n=>if n.Prime∧M< n then (1:R)/(n:R) else 0
 have h6:∀ n,0≤ f n:=fun n=>by dsimp only[f];split_ifs <;> positivity
 have nh:∃ N:ℕ,(1/2:R)≤∑ n∈range N,f n:=by
  by_contra d4;push Not at d4;exact uR M (summable_of_sum_range_le h6 (λ N↦ (d4 N).le))
 let N0:=Nat.find nh
 have h1:(1/2:R)≤∑ n∈range N0,f n:=Nat.find_spec nh;have h4:0<N0:=by
  by_contra h0
  have:N0=0:=by omega
  rw[this,Finset.range_zero,sum_empty] at h1;norm_num at h1
 have xi:∑ n∈range (N0-1),f n<1/2:=by
  have:=Nat.find_min nh (Nat.sub_lt h4 Nat.zero_lt_one)
  linarith
 have xp:f (N0-1)≤1/3:=by
  dsimp only[f];split_ifs with h
  ·have h3:(3:R)≤((N0-1:ℕ):R):=by exact_mod_cast (by omega:3≤N0-1)
   exact QD (by norm_num) h3
  ·norm_num
 have h2:∑ n∈range N0,f n≤1:=by
  have h5:N0=(N0-1)+1:=by omega
  conv_lhs=>rw[h5,Finset.sum_range_succ]
  linarith
 refine ⟨(range N0).filter (λ n↦ n.Prime∧M< n),?_,?_,?_⟩
 ·intro p hp;exact (mem_filter.1 hp).2
 ·rw[ZD];exact h1
 ·rw[ZD];exact h2
lemma u0 (M0:ℕ) (nz:3≤M0) (K:ℕ) :
  ∃ I:Fin K→ E,
   (∀ r,∀ p∈I r,p.Prime∧M0< p) ∧
   Pairwise (λ r1 r2↦ Disjoint (I r1) (I r2)) ∧
   (∀ r,(1/2:R)≤∑ p∈I r,(1/(p:R))∧(∑ p∈I r,(1/(p:R)))≤1):=by
 induction K with
 | zero =>
  exact ⟨λ r↦ Fin.elim0 r,λ r↦ Fin.elim0 r,λ r↦ Fin.elim0 r,λ r↦ Fin.elim0 r⟩
 | succ K ih =>
  obtain ⟨I,k3,o4,cm⟩:=ih
  let M:=max M0 ((Finset.univ.biUnion I).sup id)
  have wd:3≤M:=nz.trans (Q5 M0 _);obtain ⟨J,gz,pl,pm⟩:=sF M wd
  let I' : Fin (K+1)→ E:=Fin.snoc I J
  refine ⟨I',?_,?_,?_⟩
  ·intro r p
   refine Fin.lastCases ?_ ?_ r
   ·intro hp
    simp only[I',Fin.snoc_last] at hp;have ⟨g6,k6⟩:=gz p hp;have zj:M0≤M:=Q5 M0 _;exact ⟨g6,by omega⟩
   ·intro r0 hp
    simp only[I',Fin.snoc_castSucc] at hp;exact k3 r0 p hp
  ·intro r1 r2
   refine Fin.lastCases ?_ ?_ r1 <;> refine Fin.lastCases ?_ ?_ r2
   ·intro h;exact absurd rfl h
   ·intro r0 _
    change Disjoint (I' (Fin.last K)) (I' r0.castSucc);simp only[I',Fin.snoc_last,Fin.snoc_castSucc];rw[Qm];intro p mi mj;have k6:=(gz p mi).2;have h0:p∈Finset.univ.biUnion I:=Finset.mem_biUnion.2 ⟨r0,Finset.mem_univ r0,mj⟩;have c0:p≤(Finset.univ.biUnion I).sup id:=ZS (f:=id) h0
    have:p≤M:=c0.trans (Q0 M0 _)
    omega
   ·intro r0 _
    change Disjoint (I' r0.castSucc) (I' (Fin.last K));simp only[I',Fin.snoc_last,Fin.snoc_castSucc];rw[Xf];intro p mi mj;have k6:=(gz p mi).2;have h0:p∈Finset.univ.biUnion I:=Finset.mem_biUnion.2 ⟨r0,Finset.mem_univ r0,mj⟩;have c0:p≤(Finset.univ.biUnion I).sup id:=ZS (f:=id) h0
    have:p≤M:=c0.trans (Q0 M0 _)
    omega
   ·intro r0 s0 bo
    change Disjoint (I' s0.castSucc) (I' r0.castSucc);simp only[I',Fin.snoc_castSucc];exact o4 (λ h↦ bo (congrArg Fin.castSucc h))
  ·intro r
   refine Fin.lastCases ?_ ?_ r
   ·simp only[I',Fin.snoc_last];exact ⟨pl,pm⟩
   ·intro r0;simp only[I',Fin.snoc_castSucc];exact cm r0
lemma uA (m:ℕ) :
  (m.choose (m/2):R)/(2:R)^m≤1/Real.sqrt ((m:R)+1):=by
 have h7:∀ k:ℕ,((2*k).choose k:R)^2*(2*(k:R)+1)≤((2:R)^(2*k))^2:=by
  intro k
  induction k with
  | zero=>norm_num
  | succ k ih =>
   have h5:(2*k+1).choose k=(2*k+1).choose (k+1):=by
    have:=Nat.choose_symm (by omega:k≤2*k+1)
    simpa [show 2*k+1-k=k+1 by omega] using this.symm
   have h2:(2*k+2).choose (k+1)=2*(2*k+1).choose (k+1):=by
    rw[Nat.choose_succ_succ,h5];ring
   have h0:(k+1)*(2*k+2).choose (k+1)=2*(2*k+1)*(2*k).choose k:=by
    have hc:∀ n j,(n+1)*n.choose j=(j+1)*(n+1).choose (j+1):=by
     intro n
     induction n with
     | zero =>
      intro j;cases j with
      | zero=>simp
      | succ j=>simp[Nat.choose_eq_zero_of_lt (by omega:1< j+2)]
     | succ n ihn =>
      intro j
      cases j with
      | zero=>simp
      | succ j =>
       have h1:=ihn (j+1);have h2:=ihn j;have h3:(n+1).choose (j+1)=n.choose j+n.choose (j+1) :=
        Nat.choose_succ_succ n j
       have h4:(n+2).choose (j+2)=(n+1).choose (j+1)+(n+1).choose (j+2) :=
        Nat.choose_succ_succ (n+1) (j+1)
       calc (n+1+1)*(n+1).choose (j+1)
           = (n+1)*(n+1).choose (j+1)+(n+1).choose (j+1):=by ring
         _=(n+1)*n.choose j+(n+1)*n.choose (j+1)+(n+1).choose (j+1):=by
             rw[h3];ring
         _=(j+1)*(n+1).choose (j+1)+(j+1+1)*(n+1).choose (j+1+1) +
             (n+1).choose (j+1):=by rw[h2,h1]
         _=(j+1+1)*((n+1).choose (j+1)+(n+1).choose (j+2)):=by ring
         _=(j+1+1)*(n+1+1).choose (j+1+1):=by rw[<-h4]
    have h1:=hc (2*k) k;rw[h2];linarith
   have h8:((k:R)+1)*((2*(k+1)).choose (k+1):R) =
     2*(2*(k:R)+1)*((2*k).choose k:R):=by
    have:(2*(k+1)).choose (k+1)=(2*k+2).choose (k+1):=rfl
    rw[this];exact_mod_cast h0
   have h6:(0:R)<((k:R)+1)^2:=by positivity
   have ha:(((k:R)+1)^2)*(((2*(k+1)).choose (k+1):R)^2*(2*((k+1:ℕ):R)+1)) ≤
     (((k:R)+1)^2)*((2:R)^(2*(k+1)))^2:=by
    have hb:(((k:R)+1)^2)*(((2*(k+1)).choose (k+1):R)^2*(2*((k+1:ℕ):R)+1)) =
      4*(2*(k:R)+1)*(2*(k:R)+3)*(((2*k).choose k:R)^2*(2*(k:R)+1)):=by
     push_cast
     calc ((k:R)+1)^2*(((2*(k+1)).choose (k+1):R)^2*(2*((k:R)+1)+1))
         = (((k:R)+1)*((2*(k+1)).choose (k+1):R))^2*(2*(k:R)+3):=by ring
       _=(2*(2*(k:R)+1)*((2*k).choose k:R))^2*(2*(k:R)+3):=by rw[h8]
       _=4*(2*(k:R)+1)*(2*(k:R)+3)*(((2*k).choose k:R)^2*(2*(k:R)+1)):=by ring
    rw[hb];have h1:4*(2*(k:R)+1)*(2*(k:R)+3)*(((2*k).choose k:R)^2*(2*(k:R)+1)) ≤
      4*(2*(k:R)+1)*(2*(k:R)+3)*((2:R)^(2*k))^2 :=
     Qa ih (by positivity)
    have h2:(2*(k:R)+1)*(2*(k:R)+3)≤(2*(k:R)+2)^2:=by nlinarith
    have h3:4*(2*(k:R)+1)*(2*(k:R)+3)*((2:R)^(2*k))^2 ≤
      4*(2*(k:R)+2)^2*((2:R)^(2*k))^2:=by
     have:0≤4*((2:R)^(2*k))^2:=by positivity
     nlinarith
    have h4:4*(2*(k:R)+2)^2*((2:R)^(2*k))^2 =
      ((k:R)+1)^2*((2:R)^(2*(k+1)))^2:=by
     rw[show 2*(k+1)=2*k+2 by ring,pow_add];norm_num;ring
    linarith
   exact XH ha h6
 have b3:((m.choose (m/2):R)/(2:R)^m)^2≤1/((m:R)+1):=by
  rw[div_pow,div_le_div_iff₀ (by positivity) (by positivity),one_mul]
  rcases Nat.even_or_odd m with ⟨k,rfl⟩ | ⟨k,rfl⟩
  ·have hk:(k+k)/2=k:=by omega
   rw[hk,show k+k=2*k by ring]
   simpa [Nat.cast_mul,Nat.cast_ofNat] using h7 k
  ·have hk:(2*k+1)/2=k:=by omega
   rw[hk];have h5:(2*k+1).choose k=(2*k+1).choose (k+1):=by
    have:=Nat.choose_symm (by omega:k≤2*k+1)
    simpa [show 2*k+1-k=k+1 by omega] using this.symm
   have h2:(2*(k+1)).choose (k+1)=2*(2*k+1).choose k:=by
    rw[show 2*(k+1)=(2*k+1)+1 by ring,Nat.choose_succ_succ,<-h5];ring
   have wo:((2*(k+1)).choose (k+1):R)=2*((2*k+1).choose k:R):=by
    exact_mod_cast h2
   have ft:=h7 (k+1);rw[wo,show 2*(k+1)=(2*k+1)+1 by ring,pow_succ (2:R) (2*k+1)] at ft
   have yz : 4*((2*k+1).choose k:R)^2*(2*(k:R)+3) ≤
     4*((2:R)^(2*k+1))^2:=by
    push_cast at ft;nlinarith
   have dm:0≤((2*k+1).choose k:R)^2:=Z6 _;push_cast;nlinarith
 have h9:(m.choose (m/2):R)/(2:R)^m≤Real.sqrt (1/((m:R)+1)) :=
  Real.le_sqrt_of_sq_le b3
 rwa [Real.sqrt_div Q4,Real.sqrt_one] at h9
lemma uB {n:ℕ} {𝒜 : Finset (Finset (Fin n))}
  (hA:IsAntichain (· ⊆ ·) (𝒜 : Set (Finset (Fin n)))) :
  (𝒜.card:R)/(2:R)^n≤1/Real.sqrt ((n:R)+1):=by
 have h6:=Finset.sum_card_slice_div_choose_le_one (𝕜:=R) hA;simp only[Fintype.card_fin] at h6;have h2:(𝒜.card:R)=∑ r∈range (n+1),((𝒜.slice r).card:R):=by
  norm_cast
  have vv : 𝒜=(range (n+1)).biUnion (λ r↦ 𝒜.slice r):=by
   ext s;simp only[Finset.mem_biUnion,mem_range,Xw];constructor
   ·intro hs
    have c0:s.card≤ n:=by
     calc s.card≤(Finset.univ:Finset (Fin n)).card:=QO (Finset.subset_univ s)
       _=n:=Finset.card_fin n
    exact ⟨s.card,Nat.lt_succ_of_le c0,hs,rfl⟩
   ·rintro ⟨_,_,hs,_⟩;exact hs
  conv_lhs=>rw[vv]
  rw[Finset.card_biUnion];intro r1 _ r2 _ a6;change Disjoint _ _;rw[Qm];intro s b8 b7;exact a6 ((Xw.1 b8).2.symm.trans (Xw.1 b7).2)
 have h0:(0:R)<(n.choose (n/2):R) :=
  QZ.2 (Nat.choose_pos (Nat.div_le_self n 2))
 have h1:(𝒜.card:R)≤(n.choose (n/2):R):=by
  rw[<-Q7 h0,h2,sum_div];refine Zg ?_ h6;refine QE λ r hr↦ ?_;have h5:r≤ n:=Nat.lt_succ_iff.1 (mem_range.1 hr);have h3:(0:R)<(n.choose r:R):=QZ.2 (Nat.choose_pos h5);have h4:(n.choose r:R)≤(n.choose (n/2):R):=by
   exact_mod_cast Nat.choose_le_middle r n
  exact div_le_div_of_nonneg_left (Qt _) h3 h4
 calc (𝒜.card:R)/(2:R)^n
     ≤ (n.choose (n/2):R)/(2:R)^n:=Qb h1 (by positivity)
   _≤1/Real.sqrt ((n:R)+1):=uA n
noncomputable def xG:List R→ (R→ R)→ R
 | [],f=>f 1
 | a :: as,f=>(1/2:R)*xG as f+(1/2:R)*xG as (λ x↦ f (a*x))
lemma t8 (as:List R) (f:R→ R) :
  xG as f =
   (∑ T:Finset (Fin as.length),f (∏ i∈T,as.get i))/(2:R)^as.length:=by
 induction as generalizing f with
 | nil =>
  have h2:(Finset.univ:Finset (Finset (Fin 0)))={∅}:=by
   ext T;simp only[Finset.mem_univ,mem_singleton,true_iff];ext i;exact Fin.elim0 i
  change f 1=(∑ T:Finset (Fin 0),f (∏ i∈T,[].get i))/(2:R)^0;rw[pow_zero,div_one,h2,sum_singleton,prod_empty]
 | cons a as ih =>
  simp only[xG,List.length_cons,ih]
  let succE:Fin as.length ↪ Fin (as.length+1):=⟨Fin.succ,Zr _⟩
  let e0:Finset (Fin as.length) ↪ Finset (Fin (as.length+1)) :=
   ⟨λ T↦ T.map succE,λ T1 T2 h↦ XP _ h⟩
  let e1:Finset (Fin as.length) ↪ Finset (Fin (as.length+1)) :=
   ⟨λ   T↦ insert 0 (T.map succE),λ   T1 T2 h↦ by
    have oh:(0:Fin (as.length+1)) ∉ T1.map succE:=by
     simp[succE]
    have wx:(0:Fin (as.length+1)) ∉ T2.map succE:=by
     simp[succE]
    have qa:=congrArg (λ S↦ S.erase 0) h;simp only[ZT oh,ZT wx] at qa;exact XP _ qa⟩
  have h1:(Finset.univ:Finset (Finset (Fin (as.length+1)))) =
    Finset.univ.map e0 ∪ Finset.univ.map e1:=by
   ext T;simp only[Finset.mem_univ,mem_union,Finset.mem_map,true_and,true_iff]
   by_cases h0:(0:Fin (as.length+1))∈T
   ·right
    refine ⟨(T.erase 0).preimage Fin.succ (λ _ _ _ _ h↦ Zr _ h),?_⟩;ext i;refine Fin.cases ?_ ?_ i
    ·change (0:Fin (as.length+1))∈insert 0 _↔ 0∈T
     simp[h0]
    ·intro j
     change j.succ∈insert 0 (((T.erase 0).preimage Fin.succ _).map succE)↔ j.succ∈T;rw[mem_insert,or_iff_right (Xx j),Finset.mem_map];constructor
     ·rintro ⟨k,hk,mw⟩
      have gt : k.succ=j.succ:=mw;rw[<-Zr _ gt];exact (mem_erase.1 (ZK.1 hk)).2
     ·intro hj
      exact ⟨j,ZK.2 (mem_erase.2 ⟨Xx j,hj⟩),rfl⟩
   ·left
    refine ⟨T.preimage Fin.succ (λ _ _ _ _ h↦ Zr _ h),?_⟩;ext i;refine Fin.cases ?_ ?_ i
    ·change (0:Fin (as.length+1))∈(T.preimage Fin.succ _).map succE↔ 0∈T
     simp[succE,h0]
    ·intro j
     change j.succ∈(T.preimage Fin.succ _).map succE↔ j.succ∈T;rw[Finset.mem_map];constructor
     ·rintro ⟨k,hk,mw⟩
      have gt : k.succ=j.succ:=mw;rw[<-Zr _ gt];exact ZK.1 hk
     ·intro hj
      exact ⟨j,ZK.2 hj,rfl⟩
  have h3:Disjoint (Finset.univ.map e0) (Finset.univ.map e1):=by
   rw[Qm];intro T vy dw;rcases Finset.mem_map.1 vy with ⟨S0,_,rfl⟩;rcases Finset.mem_map.1 dw with ⟨S1,_,a5⟩;have h0:(0:Fin (as.length+1))∈e1 S1:=Qy 0 _;rw[a5] at h0;change (0:Fin (as.length+1))∈S0.map succE at h0;simp[succE] at h0
  rw[h1,sum_union h3,sum_map,sum_map];have ie:∑ T:Finset (Fin as.length),f (∏ i∈e0 T,(a :: as).get i) =
    ∑ T:Finset (Fin as.length),f (∏ i∈T,as.get i):=by
   refine Qs rfl λ T _↦ ?_
   congr 1
   change ∏ i∈T.map succE,(a :: as).get i=_;rw[Finset.prod_map];rfl
  have b8:∑ T:Finset (Fin as.length),f (∏ i∈e1 T,(a :: as).get i) =
    ∑ T:Finset (Fin as.length),f (a*∏ i∈T,as.get i):=by
   refine Qs rfl λ T _↦ ?_
   congr 1
   have h4:(0:Fin (as.length+1)) ∉ T.map succE:=by simp[succE]
   change ∏ i∈insert 0 (T.map succE),(a :: as).get i=_;rw[Q9 h4,Finset.prod_map];rfl
  rw[ie,b8,pow_succ];ring
noncomputable def yI (L δ x:R):R :=
 if L< x∧x≤(1+δ)*L then 1 else 0
lemma yH (L δ x:R):0≤ yI L δ x:=by
 unfold yI;split_ifs <;> norm_num
lemma yP (L δ x:R):yI L δ x≤1:=by
 unfold yI;split_ifs <;> norm_num
lemma v0 (as:List R) {f:R→ R} (hf:∀ x,0≤ f x):0≤ xG as f:=by
 induction as generalizing f with
 | nil=>exact hf 1
 | cons a as ih =>
  simp only[xG];exact add_nonneg (Qh (by norm_num) (ih hf))
   (Qh (by norm_num) (ih (λ x↦ hf (a*x))))
lemma vW (as:List R) {f:R→ R} (hf:∀ x,f x≤1):xG as f≤1:=by
 induction as generalizing f with
 | nil=>exact hf 1
 | cons a as ih =>
  simp only[xG];have h1:=ih hf;have h2:=ih (λ x↦ hf (a*x));linarith
lemma sU {L δ c:R} (hL:0<L) (hδ : 0 < δ) (hc:0< c)
  (as:List R) (p6:∀ a∈as,1+δ < a) :
  xG as (λ x↦ yI L δ (c*x))≤1/Real.sqrt ((as.length:R)+1):=by
 rw[t8];set 𝒜 : Finset (Finset (Fin as.length)) :=
  Finset.univ.filter (λ T↦ L< c*∏ i∈T,as.get i∧c*∏ i∈T,as.get i≤(1+δ)*L)
 have h2:∑ T:Finset (Fin as.length),yI L δ (c*∏ i∈T,as.get i)=(𝒜.card:R):=by
  simp only[yI,𝒜,Finset.sum_boole]
 rw[h2];refine uB ?_;intro T1 dw T2 fz a6 aj;simp only[Finset.mem_coe,𝒜,mem_filter,Finset.mem_univ,true_and] at dw fz;have h4:T1 ⊂ T2:=Finset.ssubset_iff_subset_ne.2 ⟨aj,a6⟩;obtain ⟨i0,kc,kb⟩:=Finset.exists_of_ssubset h4;have h1:(1+δ)*(∏ i∈T1,as.get i) < ∏ i∈T2,as.get i:=by
  have h3:T2=T1 ∪ (T2 \ T1):=(QT aj).symm;have h5:Disjoint T1 (T2 \ T1):=ZH;rw[h3,prod_union h5];have ot:0 < ∏ i∈T1,as.get i :=
   prod_pos (λ i _↦ by linarith [p6 (as.get i) (XF as i)])
  have h0:i0∈T2 \ T1:=mem_sdiff.2 ⟨kc,kb⟩;have qz:1≤∏ i∈(T2 \ T1).erase i0,as.get i :=
   Finset.one_le_prod (λ i _↦ by linarith [p6 (as.get i) (XF as i)])
  have pn:1+δ < ∏ i∈T2 \ T1,as.get i:=by
   rw[<-XT _ _ h0];have dc:1+δ < as.get i0:=p6 (as.get i0) (XF as i0);nlinarith
  nlinarith
 have:=mul_lt_mul_of_pos_left h1 hc
 nlinarith
lemma uU (n:ℕ) (p:R) (F:ℕ→ R) :
  (1-p)*(∑ j∈range (n+1),(n.choose j:R)*p^j*(1-p)^(n-j)*F j) +
  p*(∑ j∈range (n+1),(n.choose j:R)*p^j*(1-p)^(n-j)*F (j+1)) =
  ∑ j∈range (n+2),((n+1).choose j:R)*p^j*(1-p)^(n+1-j)*F j:=by
 rw[Z8,Z8];rw[Finset.sum_range_succ' (f:=fun j=>((n+1).choose j:R)*p^j*(1-p)^(n+1-j)*F j)];rw[Finset.sum_range_succ' (f:=fun j=>(1-p)*((n.choose j:R)*p^j*(1-p)^(n-j)*F j))];rw[Finset.sum_range_succ (f:=fun j=>p*((n.choose j:R)*p^j*(1-p)^(n-j)*F (j+1)))];simp only[Nat.choose_zero_right,Nat.cast_one,pow_zero,Nat.sub_zero,Nat.choose_self,
  Nat.sub_self,one_mul,mul_one]
 have h3:∑ k∈range n,
   (1-p)*((n.choose (k+1):R)*p^(k+1)*(1-p)^(n-(k+1))*F (k+1)) +
   ∑ k∈range n,
   p*((n.choose k:R)*p^k*(1-p)^(n-k)*F (k+1)) =
   ∑ k∈range n,
   (((n+1).choose (k+1):R)*p^(k+1)*(1-p)^(n+1-(k+1))*F (k+1)):=by
  rw[<-sum_add_distrib];refine Qs rfl λ k hk↦ ?_;have xq:k< n:=mem_range.1 hk;have nk:((n+1).choose (k+1):R)=(n.choose k:R)+(n.choose (k+1):R):=by
   exact_mod_cast Nat.choose_succ_succ n k
  have h2:n+1-(k+1)=n-k:=by omega
  have h1:n-k=(n-(k+1))+1:=by omega
  rw[nk,h2,h1,pow_succ,pow_succ];ring
 have h0:∑ k∈range (n+1),
   ((n+1).choose (k+1):R)*p^(k+1)*(1-p)^(n+1-(k+1))*F (k+1) =
   (∑ k∈range n,
    ((n+1).choose (k+1):R)*p^(k+1)*(1-p)^(n+1-(k+1))*F (k+1)) +
   p^(n+1)*F (n+1):=by
  rw[Finset.sum_range_succ];simp[Nat.choose_self]
 rw[h0,<-h3,pow_succ,pow_succ];ring
lemma vB (K:ℕ) (p:R) :
  ∑ j∈range (K+1),(K.choose j:R)*p^j*(1-p)^(K-j)=1:=by
 induction K with
 | zero=>simp
 | succ K ih =>
  have h:=uU K p (λ _↦ 1);simp only[mul_one] at h;rw[<-h,ih];ring
lemma tK (K:ℕ) (p:R) :
  ∑ j∈range (K+1),(K.choose j:R)*p^j*(1-p)^(K-j)*(j:R)=(K:R)*p:=by
 induction K with
 | zero=>simp
 | succ K ih =>
  have h:=uU K p (λ j↦ (j:R));rw[<-h,ih];have h0:∑ j∈range (K+1),(K.choose j:R)*p^j*(1-p)^(K-j)*((j+1:ℕ):R) =
    (K:R)*p+1:=by
   have:∀ j,(K.choose j:R)*p^j*(1-p)^(K-j)*((j+1:ℕ):R) =
     (K.choose j:R)*p^j*(1-p)^(K-j)*(j:R) +
     (K.choose j:R)*p^j*(1-p)^(K-j):=fun j=>by push_cast;ring
   simp_rw[this];rw[sum_add_distrib,ih,vB]
  rw[h0];push_cast;ring
lemma q4 (K:ℕ) (p:R) :
  ∑ j∈range (K+1),(K.choose j:R)*p^j*(1-p)^(K-j)*(j:R)^2 =
   (K:R)*p*(1-p)+((K:R)*p)^2:=by
 induction K with
 | zero=>simp
 | succ K ih =>
  have h:=uU K p (λ j↦ (j:R)^2);rw[<-h,ih];have h0:∑ j∈range (K+1),(K.choose j:R)*p^j*(1-p)^(K-j)*((j+1:ℕ):R)^2 =
    ((K:R)*p*(1-p)+((K:R)*p)^2)+2*((K:R)*p)+1:=by
   have:∀ j,(K.choose j:R)*p^j*(1-p)^(K-j)*((j+1:ℕ):R)^2 =
     (K.choose j:R)*p^j*(1-p)^(K-j)*(j:R)^2 +
     2*((K.choose j:R)*p^j*(1-p)^(K-j)*(j:R)) +
     (K.choose j:R)*p^j*(1-p)^(K-j):=fun j=>by push_cast;ring
   simp_rw[this];rw[sum_add_distrib,sum_add_distrib,<-Z8,ih,tK,vB]
  rw[h0];push_cast;ring
lemma tL (K:ℕ) (hK:1≤K) :
  ∑ j∈range (K+1),
   (K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)/Real.sqrt ((j:R)+1) ≤
   40/(K:R)+1/Real.sqrt ((K:R)/20+1):=by
 have h3:(0:R)<(K:R):=QZ.2 hK;have h4:∑ j∈range (K+1),
   (K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)*((j:R)-(K:R)/10)^2 =
   (K:R)*(1/10)*(9/10):=by
  have h1:∀ j,(K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)*((j:R)-(K:R)/10)^2 =
    (K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)*(j:R)^2 -
    2*((K:R)/10)*((K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)*(j:R)) +
    ((K:R)/10)^2*((K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)):=fun j=>by ring
  simp_rw[h1];rw[sum_add_distrib,sum_sub_distrib,<-Z8,<-Z8];have h2:(1:R)-1/10=9/10:=by norm_num
  have b3:=q4 K (1/10);rw[h2] at b3;have px:=tK K (1/10);rw[h2] at px;have fl:=vB K (1/10);rw[h2] at fl;rw[b3,px,fl];ring
 have m0:∀ j:ℕ,1/Real.sqrt ((j:R)+1) ≤
   ((j:R)-(K:R)/10)^2/((K:R)/20)^2+1/Real.sqrt ((K:R)/20+1):=by
  intro j
  by_cases hj:(j:R)<(K:R)/20
  ·have h6:((K:R)/20)^2≤((j:R)-(K:R)/10)^2:=by nlinarith
   have rs:1≤((j:R)-(K:R)/10)^2/((K:R)/20)^2 :=
    (Zb (by positivity)).2 h6
   have ms:1/Real.sqrt ((j:R)+1)≤1:=by
    rw[Q7 (XA.2 (by positivity))]
    exact Real.one_le_sqrt.2 (by linarith [Qt (α:=R) j])
   have xj:0≤1/Real.sqrt ((K:R)/20+1):=by positivity
   linarith
  ·push Not at hj
   have h0:Real.sqrt ((K:R)/20+1)≤Real.sqrt ((j:R)+1) :=
    Real.sqrt_le_sqrt (by linarith)
   have su:1/Real.sqrt ((j:R)+1)≤1/Real.sqrt ((K:R)/20+1) :=
    QD (XA.2 (by linarith)) h0
   have dm:0≤((j:R)-(K:R)/10)^2/((K:R)/20)^2:=by positivity
   linarith
 calc ∑ j∈range (K+1),
       (K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)/Real.sqrt ((j:R)+1)
     ≤ ∑ j∈range (K+1),
         ((K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j) *
           (((j:R)-(K:R)/10)^2/((K:R)/20)^2+1/Real.sqrt ((K:R)/20+1))):=by
       refine QE λ j _↦ ?_;rw[div_eq_mul_inv,<-one_div];exact Qa (m0 j) (by positivity)
   _=(∑ j∈range (K+1),
         (K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)*((j:R)-(K:R)/10)^2) /
         ((K:R)/20)^2 +
       (∑ j∈range (K+1),
         (K.choose j:R)*(1/10:R)^j*(9/10:R)^(K-j)) *
         (1/Real.sqrt ((K:R)/20+1)):=by
       simp_rw[mul_add];rw[sum_add_distrib,sum_div,sum_mul]
       congr 1
       refine Qs rfl λ j _↦ by ring
   _=((K:R)*(1/10)*(9/10))/((K:R)/20)^2+1/Real.sqrt ((K:R)/20+1):=by
       have h2:(1:R)-1/10=9/10:=by norm_num
       have fl:=vB K (1/10);rw[h2] at fl;rw[h4,fl,one_mul]
   _≤40/(K:R)+1/Real.sqrt ((K:R)/20+1):=by
       have h5:((K:R)*(1/10)*(9/10))/((K:R)/20)^2=36/(K:R):=by
         field_simp[h3.ne'];ring
       rw[h5]
       have:36/(K:R)≤40/(K:R):=Qb (by norm_num) h3.le
       linarith
noncomputable def zO:List (ℕ→ R)→ (R→ R)→ R
 | [],f=>f 1
 | w :: ws,f=>∑' s:ℕ,w s*zO ws (λ x↦ f (g s*x))
lemma w7 (ws:List (ℕ→ R)) (fb:∀ w∈ws,∀ s,0≤ w s)
  {f:R→ R} (hf:∀ x,0≤ f x):0≤ zO ws f:=by
 induction ws generalizing f with
 | nil=>exact hf 1
 | cons w ws ih =>
  simp only[zO];exact Z5 (λ s↦ Qh (fb w (Zq ..) s)
   (ih (λ w' o5↦ fb w' (Zi w o5)) (λ x↦ hf (g s*x))))
lemma wX (ws:List (ℕ→ R))
  (fa:∀ w∈ws,∀ s,0≤ w s) (dy:∀ w∈ws,HasSum w 1)
  {f:R→ R} (g4:∀ x,0≤ f x) (fs:∀ x,f x≤1) :
  zO ws f≤1:=by
 induction ws generalizing f with
 | nil=>exact fs 1
 | cons w ws ih =>
  simp only[zO];have h2:=fa w (Zq ..);have h0:=dy w (Zq ..);have dz:=fun w' o5=>fa w' (Zi w o5);have gf:=fun w' o5=>dy w' (Zi w o5);have c0:∀ s,w s*zO ws (λ x↦ f (g s*x))≤ w s:=fun s=>by
   have h1:=ih dz gf (λ x↦ g4 (g s*x)) (λ x↦ fs (g s*x))
   calc w s*zO ws (λ x↦ f (g s*x))≤ w s*1:=Qa h1 (h2 s)
     _=w s:=mul_one _
  calc ∑' s,w s*zO ws (λ x↦ f (g s*x))
      ≤ ∑' s,w s:=Q1 c0
        (Qq                       (λ   s↦ Qh         (h2 s) (w7 ws dz (λ   x↦ g4 _)))
          c0 h0.summable)
        h0.summable
    _=1:=h0.tsum_eq
def v3 (δ : R) (w:ℕ→ R):Prop :=
 ∃ nu rho:ℕ→ R,
  (∀ s,0≤ nu s)∧HasSum nu 1∧(∀ s,0< nu s→ 1+δ < g s) ∧
  (∀ s,0≤ rho s)∧HasSum rho 1∧(∀ s,0< rho s→ 0< g s) ∧
  ∀ s,w s=(1/10:R)*((1/2:R)*(if s=1 then 1 else 0)+(1/2:R)*nu s) +
   (9/10:R)*rho s
lemma tS {L δ : R} (hL:0<L) (hδ : 0 < δ)
  (ws:List (ℕ→ R)) (fb:∀ w∈ws,v3 δ w)
  (as:List R) (p6:∀ a∈as,1+δ < a) {c:R} (hc:0< c) :
  zO ws (λ x↦ xG as (λ y↦ yI L δ (c*x*y))) ≤
   ∑ j∈range (ws.length+1),
    (ws.length.choose j:R)*(1/10:R)^j*(9/10:R)^(ws.length-j) /
     Real.sqrt (((as.length+j:ℕ):R)+1):=by
 induction ws generalizing as c with
 | nil =>
  simp only[zO,List.length_nil,Nat.zero_add,Finset.range_one,sum_singleton,
   Nat.choose_self,Nat.cast_one,pow_zero,Nat.sub_self,mul_one,add_zero,one_mul]
  exact sU hL hδ hc as p6
 | cons w ws ih =>
  obtain ⟨nu,rho,k7,n8,mm,er,dd,gi,ki⟩ :=
   fb w (Zq ..)
  have ep : ∀ w'∈ws,v3 δ w':=fun w' o5=>fb w' (Zi w o5);have h8:∀ w'∈ws,∀ s,0≤ w' s:=by
   intro w' o5 s;obtain ⟨nu',rho',ig,_,_,kz,_,_,cg⟩:=ep w' o5;rw[cg s]
   have:(0:R)≤ if s=1 then 1 else 0:=by split_ifs <;> norm_num
   have:=ig s;have:=kz s;linarith
  have h9:∀ w'∈ws,HasSum w' 1:=by
   intro w' o5;obtain ⟨nu',rho',_,oy,_,_,ky,_,cg⟩:=ep w' o5;have h1:HasSum (λ s:ℕ↦ (1/2:R)*(if s=1 then (1:R) else 0)) (1/2):=by
    simpa using (hasSum_ite_eq 1 (1:R)).mul_left (1/2:R)
   have h2:HasSum (λ s:ℕ↦ (1/2:R)*nu' s) (1/2):=by
    simpa using oy.mul_left (1/2:R)
   have h3:HasSum (λ s:ℕ↦ (1/10:R)*((1/2:R)*(if s=1 then (1:R) else 0)+(1/2:R)*nu' s)) (1/10):=by
    have ix:=(h1.add h2).mul_left (1/10:R);have hv:(1/10:R)*(1/2+1/2)=1/10:=by norm_num
    rwa [hv] at ix
   have h4:HasSum (λ s:ℕ↦ (9/10:R)*rho' s) (9/10):=by
    simpa using ky.mul_left (9/10:R)
   have hq:=h3.add h4;have hp:(1/10:R)+9/10=1:=by norm_num
   rw[hp] at hq;exact hq.congr_fun (λ s↦ cg s)
  set G:ℕ→ R:=fun s=>zO ws (λ x↦ xG as (λ y↦ yI L δ (c*(g s*x)*y)));have ek:∀ s,0≤G s:=fun s =>
   w7 ws h8 (λ x↦ v0 as (λ y↦ yH ..))
  have ej:∀ s,G s≤1:=fun s =>
   wX ws h8 h9
    (λ x↦ v0 as (λ y↦ yH ..))
    (λ x↦ vW as (λ y↦ yP ..))
  have he:Summable (λ s:ℕ↦ (if s=1 then (1:R) else 0)*G s):=by
   refine X3 (s:={1}) ?_;intro s hs;rw[mem_singleton] at hs;simp[hs]
  have h6:Summable (λ s:ℕ↦ nu s*G s) :=
   Qq                       (λ   s↦ Qh         (k7 s) (ek s))
    (λ s↦ by calc nu s*G s≤ nu s*1:=Qa (ej s) (k7 s)
     _=nu s:=mul_one _) n8.summable
  have h7:Summable (λ s:ℕ↦ rho s*G s) :=
   Qq                       (λ   s↦ Qh         (er s) (ek s))
    (λ s↦ by calc rho s*G s≤ rho s*1:=Qa (ej s) (er s)
     _=rho s:=mul_one _) dd.summable
  have hl:zO (w :: ws) (λ x↦ xG as (λ y↦ yI L δ (c*x*y))) =
    (1/10:R)*(∑' s:ℕ,nu s*((1/2:R)*G 1+(1/2:R)*G s)) +
    (9/10:R)*(∑' s:ℕ,rho s*G s):=by
   change ∑' s:ℕ,w s*G s=_;have hr:∀ s,w s*G s =
     (1/10:R)*((1/2:R)*((if s=1 then (1:R) else 0)*G s)+(1/2:R)*(nu s*G s)) +
     (9/10:R)*(rho s*G s):=fun s=>by rw[ki s];ring
   simp_rw[hr];rw[Z9 (((he.mul_left _).add (h6.mul_left _)).mul_left _) (h7.mul_left _),
    tsum_mul_left,tsum_mul_left,
    Z9 (he.mul_left _) (h6.mul_left _),
    tsum_mul_left,tsum_mul_left]
   have hj:(∑' s:ℕ,(if s=1 then (1:R) else 0)*G s)=G 1:=by
    have:(λ s:ℕ↦ (if s=1 then (1:R) else 0)*G s)=fun s=>if s=1 then G 1 else 0:=by
     ext s;split_ifs with h <;> simp[h]
    rw[this,tsum_ite_eq]
   rw[hj]
   congr 1
   have hh:∑' s:ℕ,nu s*((1/2:R)*G 1+(1/2:R)*G s) =
     (1/2:R)*G 1+(1/2:R)*∑' s:ℕ,nu s*G s:=by
    have h1:∀ s,nu s*((1/2:R)*G 1+(1/2:R)*G s) =
      ((1/2:R)*G 1)*nu s+(1/2:R)*(nu s*G s):=fun s=>by ring
    simp_rw[h1];rw[Z9 (n8.summable.mul_left _) (h6.mul_left _),
     tsum_mul_left,tsum_mul_left,n8.tsum_eq,mul_one]
   rw[hh]
  rw[hl];set B0:=∑ j∈range (ws.length+1),
   (ws.length.choose j:R)*(1/10:R)^j*(9/10:R)^(ws.length-j) /
    Real.sqrt (((as.length+j:ℕ):R)+1)
  set B1:=∑ j∈range (ws.length+1),
   (ws.length.choose j:R)*(1/10:R)^j*(9/10:R)^(ws.length-j) /
    Real.sqrt ((((as.length+1)+j:ℕ):R)+1)
  have sj:∑' s:ℕ,rho s*G s≤B0:=by
   have m0:∀ s,rho s*G s≤ rho s*B0:=by
    intro s
    by_cases kx:0< rho s
    ·refine Qa ?_ kx.le
     have vt : 0< c*g s:=ZE hc (gi s kx);have b6:=ih ep as p6 vt;have hu:G s=zO ws (λ x↦ xG as (λ y↦ yI L δ (c*g s*x*y))):=by
      dsimp only[G];congr 1;ext x;congr 1;ext y;congr 1;ring
     rw[hu];exact b6
    ·have be:rho s=0:=Xh (not_lt.1 kx) (er s)
     rw[be,zero_mul,zero_mul]
   calc ∑' s,rho s*G s
       ≤ ∑' s,rho s*B0:=Q1 m0 h7 (dd.summable.mul_right B0)
     _=B0:=by rw[tsum_mul_right,dd.tsum_eq,one_mul]
  have ul:∑'     s:ℕ,nu s*((1/2:R)*G 1+(1/2:R)*G s)≤B1:=by
   have hy:∀ (ws' : List (ℕ→ R)),(∀ w'∈ws',∀ s,0≤ w' s)→ (∀ w'∈ws',HasSum w' 1) →
     ∀ (f1 f2:R→ R),(∀ x,0≤ f1 x)→ (∀ x,f1 x≤1)→ (∀ x,0≤ f2 x)→ (∀ x,f2 x≤1) →
     (1/2:R)*zO ws' f1+(1/2:R)*zO ws' f2 =
      zO ws' (λ x↦ (1/2:R)*f1 x+(1/2:R)*f2 x):=by
    intro ws' mn ib
    induction ws' with
    | nil=>intro f1 f2 _ _ _ _;rfl
    | cons u us ihu =>
     intro f1 f2 gw ng gv nf;simp only[zO];have hb:=mn u (Zq ..);have hf:=ib u (Zq ..);have h0:=fun w' o5=>mn w' (Zi u o5);have h5:=fun w' o5=>ib w' (Zi u o5);have b8:Summable (λ s↦ u s*zO us (λ x↦ f1 (g s*x))) :=
      Qq
       (λ s↦ Qh (hb s) (w7 us h0 (λ x↦ gw _)))
       (λ   s↦ by
        have c0:=wX us h0 h5 (λ x↦ gw (g s*x)) (λ x↦ ng (g s*x))
        calc u s*zO us (λ x↦ f1 (g s*x))≤ u s*1:=Qa c0 (hb s)
          _=u s:=mul_one _) hf.summable
     have b7:Summable (λ s↦ u s*zO us (λ x↦ f2 (g s*x))) :=
      Qq
       (λ s↦ Qh (hb s) (w7 us h0 (λ x↦ gv _)))
       (λ   s↦ by
        have c0:=wX us h0 h5 (λ x↦ gv (g s*x)) (λ x↦ nf (g s*x))
        calc u s*zO us (λ x↦ f2 (g s*x))≤ u s*1:=Qa c0 (hb s)
          _=u s:=mul_one _) hf.summable
     rw[<-tsum_mul_left,<-tsum_mul_left,<-Z9 (b8.mul_left _) (b7.mul_left _)]
     congr 1;ext s
     have hx:=ihu h0 h5 (λ x↦ f1 (g s*x)) (λ x↦ f2 (g s*x))
      (λ x↦ gw _) (λ x↦ ng _) (λ x↦ gv _) (λ x↦ nf _)
     calc (1/2:R)*(u s*zO us (λ x↦ f1 (g s*x))) +
           (1/2:R)*(u s*zO us (λ x↦ f2 (g s*x)))
         = u s*((1/2:R)*zO us (λ x↦ f1 (g s*x)) +
           (1/2:R)*zO us (λ x↦ f2 (g s*x))):=by ring
       _=u s*zO us (λ x↦ (1/2:R)*f1 (g s*x)+(1/2:R)*f2 (g s*x)):=by rw[hx]
   have m0:∀ s,nu s*((1/2:R)*G 1+(1/2:R)*G s)≤ nu s*B1:=by
    intro s
    by_cases c8:0< nu s
    ·refine Qa ?_ c8.le
     have hm:=hy ws h8 h9
      (λ x↦ xG as (λ y↦ yI L δ (c*(g 1*x)*y)))
      (λ x↦ xG as (λ y↦ yI L δ (c*(g s*x)*y)))
      (λ x↦ v0 as (λ y↦ yH ..))
      (λ x↦ vW as (λ y↦ yP ..))
      (λ x↦ v0 as (λ y↦ yH ..))
      (λ x↦ vW as (λ y↦ yP ..))
     rw[show (1/2:R)*G 1+(1/2:R)*G s =
       zO ws (λ x↦ xG (g s :: as) (λ y↦ yI L δ (c*x*y))) from by
      dsimp only[G];rw[hm]
      congr 1;ext x
      simp only[xG,r6,one_mul]
      congr 1;congr 1;congr 1;ext y;congr 1;ring]
     have m8 : ∀ a∈g s :: as,1+δ < a:=by
      intro a ha;rcases List.mem_cons.1 ha with rfl | h
      ·exact mm s c8
      ·exact p6 a h
     simpa only [List.length_cons] using ih ep (g s :: as) m8 hc
    ·have uq:nu s=0:=Xh (not_lt.1 c8) (k7 s)
     rw[uq,zero_mul,zero_mul]
   have hg:Summable (λ s↦ nu s*((1/2:R)*G 1+(1/2:R)*G s)) :=
    Qq
     (λ s↦ Qh (k7 s) (by linarith [ek 1,ek s]))
     (λ   s↦ by
      have h1:(1/2:R)*G 1+(1/2:R)*G s≤1:=by linarith [ej 1,ej s]
      calc nu s*_≤ nu s*1:=Qa h1 (k7 s)
        _=nu s:=mul_one _)
     n8.summable
   calc ∑' s,nu s*((1/2:R)*G 1+(1/2:R)*G s)
       ≤ ∑' s,nu s*B1:=Q1 m0 hg (n8.summable.mul_right B1)
     _=B1:=by rw[tsum_mul_right,n8.tsum_eq,one_mul]
  have ht:(1/10:R)*(∑' s,nu s*((1/2:R)*G 1+(1/2:R)*G s)) +
    (9/10:R)*(∑' s,rho s*G s)≤(9/10:R)*B0+(1/10:R)*B1:=by
   linarith
  refine ht.trans ?_;have hk:=uU ws.length (1/10:R) (λ j↦ 1/Real.sqrt (((as.length+j:ℕ):R)+1));have hz:(1:R)-1/10=9/10:=by norm_num
  rw[hz] at hk;simp only[List.length_cons];have ho:B0=∑ j∈range (ws.length+1),
    (ws.length.choose j:R)*(1/10:R)^j*(9/10:R)^(ws.length-j) *
     (1/Real.sqrt (((as.length+j:ℕ):R)+1)):=by
   refine Qs rfl λ j _↦ by ring
  have hn:B1=∑ j∈range (ws.length+1),
    (ws.length.choose j:R)*(1/10:R)^j*(9/10:R)^(ws.length-j) *
     (1/Real.sqrt (((as.length+(j+1):ℕ):R)+1)):=by
   refine Qs rfl λ j _↦ by
    rw[show (as.length+1)+j=as.length+(j+1) by omega];ring
  have hi:∑ j∈range (ws.length+2),
    ((ws.length+1).choose j:R)*(1/10:R)^j*(9/10:R)^(ws.length+1-j) /
     Real.sqrt (((as.length+j:ℕ):R)+1) =
    ∑ j∈range (ws.length+2),
    ((ws.length+1).choose j:R)*(1/10:R)^j*(9/10:R)^(ws.length+1-j) *
     (1/Real.sqrt (((as.length+j:ℕ):R)+1)):=by
   refine Qs rfl λ j _↦ by ring
  rw[ho,hn,hi,hk]
lemma tE {I:E} {y0:ℕ} (ez:3≤ y0)
  (k3:∀ p∈I,p.Prime∧3≤ p∧p≤ y0)
  (yd:(1/2:R)≤∑ p∈I,(1/(p:R)))
  (ye:(∑ p∈I,(1/(p:R)))≤1) :
  v3 (1/(2*(y0:R))) (z5 I):=by
 have h0:∀ p∈I,p.Prime:=fun p hp=>(k3 p hp).1;have hb:HasSum (z5 I) 1:=xL I h0;have h6:∀ s,0≤ z5 I s:=zE I h0;have tg:(1/10:R)≤ z5 I 1:=by
  have h1:z5 I 1=yN I:=by
   unfold z5;rw[if_pos (yF I),Nat.cast_one,div_one]
  rw[h1,yN];have re:exp (-2*∑ p∈I,(1/(p:R)))≤∏ p∈I,(1-1/(p:R)):=by
   rw[Z8,ZZ];refine Z7 (λ _ _↦ (QG _).le) (λ p hp↦ ?_);have fk:(3:R)≤(p:R):=by exact_mod_cast (k3 p hp).2.1
   have b0:(0:R)<(p:R):=by linarith
   have h1:exp (-2*(1/(p:R)))=(exp (2/(p:R)))⁻¹:=by
    rw[<-ZA];congr 1;ring
   rw[h1];have h2:1+2/(p:R)≤ exp (2/(p:R)):=by
    linarith [Z0 (2/(p:R))]
   have h4:(1-1/(p:R))*(1+2/(p:R))≥1:=by
    have:(1-1/(p:R))*(1+2/(p:R))-1=(1/(p:R))*(1-2/(p:R)):=by ring
    have iw:2/(p:R)≤1:=by rw[Q7 b0];linarith
    nlinarith [Zm Xp b0]
   have f3:(exp (2/(p:R)))⁻¹≤(1+2/(p:R))⁻¹ :=
    inv_anti₀ (by positivity) h2
   have so:(1+2/(p:R))⁻¹≤1-1/(p:R):=by
    rw[inv_le_iff_one_le_mul₀ (by positivity)];linarith
   linarith
  have ke:(1/10:R)≤ exp (-2):=by
   rw[ZA];have da:exp 1≤3:=by linarith [XV]
   have db:exp 2≤9:=by
    rw[show (2:R)=1+1 by norm_num,ZL];nlinarith [QG 1]
   rw[div_le_iff₀ (by norm_num:(0:R)<10)]
   have:=inv_anti₀ (QG 2) db
   linarith
  have pz:exp (-2)≤ exp (-2*∑ p∈I,(1/(p:R))) :=
   Q2.2 (by linarith)
  linarith
 set Q:R:=∑ p∈I,z5 I p;have hg:Q=z5 I 1*∑ p∈I,(1/(p:R)):=by
  rw[Z8];refine Qs rfl λ p hp↦ ?_;have hd:z3 I p:=by
   refine ⟨(h0 p hp).pos,λ q hq a7↦ ?_⟩;rwa [(QH hq (h0 p hp)).1 a7]
  have h1:z5 I 1=yN I:=by
   unfold z5;rw[if_pos (yF I),Nat.cast_one,div_one]
  unfold z5;rw[if_pos hd,if_pos (yF I),Nat.cast_one,div_one];ring
 have hf:(1/20:R)≤Q:=by rw[hg];nlinarith
 have h3:0<Q:=by linarith
 have h7:(1:ℕ) ∉ I:=fun h=>(h0 1 h).ne_one rfl
 let nu:ℕ→ R:=fun s=>if s∈I then z5 I s/Q else 0
 let rho:ℕ→ R:=fun s =>
  (z5 I s-(1/20:R)*(if s=1 then 1 else 0)-(1/20:R)*nu s)/(9/10:R)
 refine ⟨nu,rho,?_,?_,?_,?_,?_,?_,?_⟩
 ·intro s;dsimp only[nu];split_ifs
  ·exact Ql (h6 s) h3.le
  ·exact Qp 0
 ·have hc:HasSum nu (∑ s∈I,nu s) :=
   hasSum_sum_of_ne_finset_zero (λ s hs↦ by simp[nu,hs])
  have h5:∑ s∈I,nu s=1:=by
   have a5:∑ s∈I,nu s=(∑ s∈I,z5 I s)/Q:=by
    rw[sum_div];refine Qs rfl λ s hs↦ by simp[nu,hs]
   rw[a5,QR h3.ne']
  rwa [h5] at hc
 ·intro s hs
  dsimp only[nu] at hs;split_ifs at hs with ic
  ·have ⟨hp,_,rd⟩:=k3 s ic
   rw[wM hp];have h9:(0:R)<(s:R):=QZ.2 hp.pos;have ha:(0:R)<(y0:R):=by exact_mod_cast (by omega:0< y0)
   have hi:(s:R)≤(y0:R):=by exact_mod_cast rd
   have:((s:R)+1)/(s:R)=1+1/(s:R):=by field_simp[h9.ne']
   rw[this];have h1:1/(y0:R)≤1/(s:R):=QD h9 hi;have h2:1/(2*(y0:R))<1/(y0:R):=by
    rw[div_lt_div_iff₀ (by positivity) ha];linarith
   linarith
  ·linarith
 ·intro s
  dsimp only[rho];apply Ql _ (by norm_num)
  by_cases b8:s=1
  ·subst b8
   simp only[↓reduceIte,mul_one,nu,h7,mul_zero,sub_zero];linarith
  ·by_cases ic:s∈I
   ·simp only[b8,↓reduceIte,mul_zero,sub_zero,nu,ic]
    have h1:(1/20:R)*(z5 I s/Q)≤ z5 I s:=by
     rw[show (1/20:R)*(z5 I s/Q)=z5 I s*((1/20)/Q) by ring]
     have ms:(1/20:R)/Q≤1:=(Q7 h3).2 hf;nlinarith [h6 s]
    linarith
   ·simp only[b8,↓reduceIte,mul_zero,sub_zero,nu,ic]
    exact h6 s
 ·have h1:HasSum (λ s:ℕ↦ (1/20:R)*(if s=1 then (1:R) else 0)) (1/20):=by
   simpa using (hasSum_ite_eq 1 (1:R)).mul_left (1/20:R)
  have h8:HasSum nu 1:=by
   have hc:HasSum nu (∑ s∈I,nu s) :=
    hasSum_sum_of_ne_finset_zero (λ s hs↦ by simp[nu,hs])
   have h5:∑ s∈I,nu s=1:=by
    have a5:∑ s∈I,nu s=(∑ s∈I,z5 I s)/Q:=by
     rw[sum_div];refine Qs rfl λ s hs↦ by simp[nu,hs]
    rw[a5,QR h3.ne']
   rwa [h5] at hc
  have h2:HasSum (λ s:ℕ↦ (1/20:R)*nu s) (1/20):=by
   simpa using h8.mul_left (1/20:R)
  have hj:=(hb.sub h1).sub h2;have he:=hj.div_const (9/10:R);have hh:(1-(1/20:R)-1/20)/(9/10:R)=1:=by norm_num
  rw[hh] at he;exact he
 ·intro s hs
  have tf:0< z5 I s:=by
   by_contra c0;have zm:z5 I s=0:=Xh (not_lt.1 c0) (h6 s);have ig : 0≤ nu s:=by dsimp only[nu];split_ifs;exact Ql (h6 s) h3.le;exact Qp 0
   have zg : (0:R)≤ if s=1 then 1 else 0:=by split_ifs <;> norm_num
   have:rho s≤0:=by
    dsimp only[rho];apply div_nonpos_of_nonpos_of_nonneg (by linarith) (by norm_num)
   linarith
  have b9:z3 I s:=by
   by_contra i5
   have:z5 I s=0:=by simp[z5,i5]
   linarith
  linarith [w0 b9.1]
 ·intro s
  dsimp only[rho];ring
lemma vL {K:ℕ} (I:Fin K→ E)
  (k3:∀ r,∀ p∈I r,p.Prime)
  (o4:Pairwise (λ r1 r2↦ Disjoint (I r1) (I r2)))
  {f:R→ R} (g4:∀ x,0≤ f x) (fs:∀ x,f x≤1) :
  ∑' s:ℕ,z5 (Finset.univ.biUnion I) s*f (g s) =
   zO (List.ofFn (λ r↦ z5 (I r))) f:=by
 induction K generalizing f with
 | zero =>
  simp only[Finset.univ_eq_empty,Finset.biUnion_empty,List.ofFn_zero,zO];have h1:(λ s:ℕ↦ z5 ∅ s*f (g s))=fun s=>if s=1 then f 1 else 0:=by
   ext s;unfold z5
   by_cases b9:z3 ∅ s
   ·have b8:s=1:=by
     by_contra a6;obtain ⟨p,hp,a7⟩:=Qx a6;exact notMem_empty p (b9.2 p hp a7)
    subst b8;rw[Qf b9];simp[yN,r6]
   ·rw[Qe b9,zero_mul]
    by_cases b8:s=1
    ·subst b8;exact absurd (yF ∅) b9
    ·rw[Qe b8]
  rw[h1,tsum_ite_eq]
 | succ K ih =>
  let I0:=I 0
  let Irest:Fin K→ E:=fun r=>I r.succ
  have h5:Finset.univ.biUnion I=I0 ∪ Finset.univ.biUnion Irest:=by
   ext p;simp only[Finset.mem_biUnion,Finset.mem_univ,true_and,mem_union];constructor
   ·rintro ⟨r,hr⟩
    refine Fin.cases ?_ ?_ r hr
    ·intro h;exact Or.inl h
    ·intro r' h;exact Or.inr ⟨r',h⟩
   ·rintro (h | ⟨r',h⟩)
    ·exact ⟨0,h⟩
    ·exact ⟨r'.succ,h⟩
  have h3:Disjoint I0 (Finset.univ.biUnion Irest):=by
   rw[Finset.disjoint_biUnion_right];intro r _;exact o4 (Xx r).symm
  have h4:∀ p∈Finset.univ.biUnion Irest,p.Prime:=by
   intro p hp;rcases Finset.mem_biUnion.1 hp with ⟨r,_,g6⟩;exact k3 r.succ p g6
  rw[h5,y6 (k3 0) h4 h3 (C:=1)
   (λ s↦ g4 (g s)) (λ s↦ fs (g s)),List.ofFn_succ,zO]
  congr 1;ext s1
  by_cases b8:z3 I0 s1
  ·congr 1
   have h2:∑' s2:ℕ,z5 (Finset.univ.biUnion Irest) s2*f (g (s1*s2)) =
     ∑' s2:ℕ,z5 (Finset.univ.biUnion Irest) s2*f (g s1*g s2):=by
    congr 1;ext s2
    by_cases b7:z3 (Finset.univ.biUnion Irest) s2
    ·rw[v6 (zV h3 b8 b7)]
    ·simp[z5,b7]
   rw[h2];exact ih Irest (λ r↦ k3 r.succ)
    (λ r1 r2 a6↦ o4 (λ h↦ a6 (Zr _ h)))
    (λ x↦ g4 (g s1*x)) (λ x↦ fs (g s1*x))
  ·have h0:z5 (I 0) s1=0:=by unfold z5;exact Qe b8
   rw[h0,zero_mul,zero_mul]
lemma vO {η : R} (hη : 0 < η) :
  ∃ (y0:ℕ) (δ : R),3≤ y0∧0 < δ ∧
   ∀ y≥ y0,(∑' s:ℕ,if 1/(1+δ)< nu s∧nu s<1 then mu y s else 0) < η:=by
 obtain ⟨K1,oc⟩:=Z2 (160 / η);obtain ⟨K2,ob⟩:=Z2 (320/(η^2));obtain ⟨M1,ny⟩:=Z2 (2 / η)
 let K:=max (max K1 K2) 1
 let M0:=max M1 3
 have qn:1≤K:=Q0 _ 1;have hk:3≤M0:=Q0 M1 3;have wh:(0:R)<(K:R):=by exact_mod_cast qn
 have hr:(0:R)<(M0:R):=by exact_mod_cast (by omega:0<M0)
 have hi:160 / η < (K:R) :=
  Zc oc (by exact_mod_cast (Q5 K1 K2).trans (Q5 _ 1))
 have hh:320/(η^2)<(K:R) :=
  Zc ob (by exact_mod_cast (Q0 K1 K2).trans (Q5 _ 1))
 have h40:40/(K:R) < η / 4:=by
  rw[div_lt_iff₀ wh]
  have:=(div_lt_iff₀ hη).1 hi
  linarith
 have xb:1/Real.sqrt ((K:R)/20+1) < η / 4:=by
  have b3:16/(η^2)<(K:R)/20+1:=by
   have:=(div_lt_iff₀ (sq_pos_of_pos hη)).1 hh
   rw[div_lt_iff₀ (sq_pos_of_pos hη)];nlinarith
  have ux:(4 / η)^2<(Real.sqrt ((K:R)/20+1))^2:=by
   rw[Real.sq_sqrt (by positivity),div_pow];norm_num;linarith
  have a8:4 / η < Real.sqrt ((K:R)/20+1):=by
   nlinarith [Real.sqrt_nonneg ((K:R)/20+1),Zm (by norm_num:(0:R)<4) hη]
  rw[div_lt_iff₀ (XA.2 (by positivity))]
  have:=(div_lt_iff₀ hη).1 a8
  linarith
 have wg:1/(M0:R) < η / 2:=by
  have k6:2 / η < (M0:R):=Zc ny (by exact_mod_cast Q5 M1 3)
  rw[div_lt_iff₀ hr]
  have:=(div_lt_iff₀ hη).1 k6
  linarith
 obtain ⟨I,k3,o4,cm⟩:=u0 M0 hk K
 let y0:=max 3 ((Finset.univ.biUnion I).sup id)
 have hb:3≤ y0:=Q5 3 _
 let δ : R:=1/(2*(y0:R))
 have hδ : 0 < δ:=by
  have:(3:R)≤(y0:R):=by exact_mod_cast hb
  positivity
 refine ⟨y0,δ,hb,hδ,λ y hy↦ ?_⟩
 let S_blocks:=Finset.univ.biUnion I
 have hl:S_blocks ⊆ zA y:=by
  intro p hp;rcases Finset.mem_biUnion.1 hp with ⟨r,_,g6⟩;have c0:p≤(Finset.univ.biUnion I).sup id:=ZS (f:=id) hp;exact zG.2 ⟨(c0.trans (Q0 3 _)).trans hy,(k3 r p g6).1⟩
 let S_rest:=zA y \ S_blocks
 have h7:zA y=S_rest ∪ S_blocks:=by
  rw[Wa];exact (QT hl).symm
 have hf:Disjoint S_rest S_blocks:=Finset.sdiff_disjoint;have h3:∀ p∈S_rest,p.Prime:=fun p hp=>(zG.1 (mem_sdiff.1 hp).1).2;have h0:∀ p∈S_blocks,p.Prime:=fun p hp=>by
  rcases Finset.mem_biUnion.1 hp with ⟨r,_,g6⟩;exact (k3 r p g6).1
 have h8:∀ p∈S_blocks,p.Prime∧M0< p:=fun p hp=>by
  rcases Finset.mem_biUnion.1 hp with ⟨r,_,g6⟩;exact k3 r p g6
 have n9:∀ p∈zA y,p.Prime:=fun p hp=>(zG.1 hp).2;set L:R:=1/(1+δ);have hL:0<L:=by positivity
 have hs:(1+δ)*L=1:=by
  dsimp only[L];field_simp[(by linarith:1+δ≠0)]
 have hd:(∑' s:ℕ,if 1/(1+δ)< nu s∧nu s<1 then mu y s else 0) ≤
   ∑' s:ℕ,z5 (S_rest ∪ S_blocks) s*yI L δ (nu s):=by
  have h1:∀ s,(if 1/(1+δ)< nu s∧nu s<1 then mu y s else 0) ≤
    z5 (S_rest ∪ S_blocks) s*yI L δ (nu s):=by
   intro s;unfold mu;rw[h7];have dm:=zE (S_rest ∪ S_blocks) (by rw[<-h7];exact n9) s
   unfold yI;rw[hs];split_ifs with h1 h2
   ·rw[mul_one]
   ·exfalso;exact h2 ⟨h1.1,h1.2.le⟩
   ·rw[mul_one];exact dm
   ·rw[mul_zero]
  refine Q1 h1 ?_ (z9 (by rw[<-h7];exact n9)
   (C:=1) (λ s↦ yH ..) (λ s↦ yP ..))
  refine Qq
   (λ s↦ by split_ifs;exact zE _ n9 s;exact Qp 0)
   (λ s↦ by split_ifs;exact Qp _;exact zE _ n9 s)
   (yM _ n9)
 have ho:=y6 h3 h0 hf (C:=1)
  (λ s↦ yH L δ (nu s)) (λ s↦ yP L δ (nu s))
 rw[ho] at hd;set B1:R:=40/(K:R)+1/Real.sqrt ((K:R)/20+1);set B:R:=B1+1/(M0:R);have hc:(∑' s2:ℕ,z5 S_blocks s2*(if ¬ Squarefree s2 then (1:R) else 0))≤1/(M0:R) :=
  vH (by omega:1≤M0) h8
 have h9:∀ s1:ℕ,z3 S_rest s1 →
   (∑' s2:ℕ,z5 S_blocks s2*yI L δ (nu (s1*s2)))≤B:=by
  intro s1 b8;have m0:∀ s2:ℕ,z5 S_blocks s2*yI L δ (nu (s1*s2)) ≤
    (if 0< nu s1 then z5 S_blocks s2*yI L δ (nu s1*g s2) else 0) +
    z5 S_blocks s2*(if ¬ Squarefree s2 then (1:R) else 0):=by
   intro s2
   by_cases b7:z3 S_blocks s2
   ·by_cases b3:Squarefree s2
    ·have hq:=zV hf b8 b7
     rw[vE hq b3,Qe (not_not.2 b3),mul_zero,add_zero]
     by_cases h4:0< nu s1
     ·rw[Qf h4]
     ·rw[Qe h4]
      have hm:nu s1=0:=Xh (not_lt.1 h4) (yT s1);rw[hm,zero_mul];unfold yI;rw[if_neg (λ h↦ not_lt.2 hL.le h.1),mul_zero]
    ·rw[Qf     b3,mul_one]
     have h1:z5 S_blocks s2*yI L δ (nu (s1*s2))≤ z5 S_blocks s2:=by
      calc z5 S_blocks s2*yI L δ (nu (s1*s2))
          ≤ z5 S_blocks s2*1:=Qa (yP ..) (zE _ h0 s2)
        _=z5 S_blocks s2:=mul_one _
     have dm:0≤(if 0< nu s1 then z5 S_blocks s2*yI L δ (nu s1*g s2) else 0):=by
      split_ifs;exact Qh (zE _ h0 s2) (yH ..);exact Qp 0
     linarith
   ·simp[z5,b7]
  have h6:Summable (λ s2↦ if 0< nu s1 then z5 S_blocks s2*yI L δ (nu s1*g s2) else 0):=by
   by_cases h4:0< nu s1
   ·simp_rw[Qf h4]
    exact z9 h0 (C:=1) (λ _↦ yH ..) (λ _↦ yP ..)
   ·simp_rw[Qe h4];exact summable_zero
  have h5:Summable (λ s2↦ z5 S_blocks s2*(if ¬ Squarefree s2 then (1:R) else 0)) :=
   z9 h0 (C:=1) (λ _↦ by split_ifs <;> norm_num) (λ _↦ by split_ifs <;> norm_num)
  have hg:(∑' s2:ℕ,z5 S_blocks s2*yI L δ (nu (s1*s2))) ≤
    (∑' s2:ℕ,if 0< nu s1 then z5 S_blocks s2*yI L δ (nu s1*g s2) else 0) +
    (∑' s2:ℕ,z5 S_blocks s2*(if ¬ Squarefree s2 then (1:R) else 0)):=by
   calc (∑' s2:ℕ,z5 S_blocks s2*yI L δ (nu (s1*s2)))
       ≤ ∑' s2:ℕ,((if 0< nu s1 then z5 S_blocks s2*yI L δ (nu s1*g s2) else 0) +
           z5 S_blocks s2*(if ¬ Squarefree s2 then (1:R) else 0)) :=
         Q1                    m0
           (z9 h0 (C:=1) (λ _↦ yH ..) (λ _↦ yP ..))
           (h6.add h5)
     _=_:=Z9 h6 h5
  have ha:(∑' s2:ℕ,if 0< nu s1 then z5 S_blocks s2*yI L δ (nu s1*g s2) else 0)≤B1:=by
   by_cases h4:0< nu s1
   ·simp_rw[Qf h4]
    rw[vL I (λ r p hp↦ (k3 r p hp).1) o4
     (λ x↦ yH L δ (nu s1*x)) (λ x↦ yP L δ (nu s1*x))]
    have he:∀ w∈List.ofFn (λ r↦ z5 (I r)),v3 δ w:=by
     intro w hw;rcases List.mem_ofFn.1 hw with ⟨r,rfl⟩;refine tE hb ?_ (cm r).1 (cm r).2;intro p hp;have hn:p∈Finset.univ.biUnion I:=Finset.mem_biUnion.2 ⟨r,Finset.mem_univ r,hp⟩;have fk:3≤ p:=by have:=(k3 r p hp).2;omega
     exact ⟨(k3 r p hp).1,fk,(ZS (f:=id) hn).trans (Q0 3 _)⟩
    have hj:=tS hL hδ (List.ofFn (λ r↦ z5 (I r))) he [] (by simp) h4
    simp only[xG,mul_one,List.length_ofFn,List.length_nil,zero_add] at hj;exact hj.trans (tL K qn)
   ·simp_rw[Qe h4];rw[tsum_zero];positivity
  linarith [hg,ha,hc]
 have uk:(∑'     s1:ℕ,z5 S_rest s1*∑' s2:ℕ,z5 S_blocks s2*yI L δ (nu (s1*s2)))≤B:=by
  calc ∑' s1:ℕ,z5 S_rest s1*∑' s2:ℕ,z5 S_blocks s2*yI L δ (nu (s1*s2))
      ≤ ∑' s1:ℕ,z5 S_rest s1*B:=by
        refine Q1 (λ s1↦ ?_) ?_ ((yM S_rest h3).mul_right B)
        · by_cases b8:z3 S_rest s1
          · exact Qa (h9 s1 b8) (zE S_rest h3 s1)
          · simp[z5,b8]
        · refine z9 h3 (C:=1)
            (λ s1↦ Z5 (λ s2↦ Qh (zE S_blocks h0 s2) (yH ..)))
            (λ   s1↦ by
              calc ∑' s2,z5 S_blocks s2*yI L δ (nu (s1*s2))
                  ≤ ∑' s2,z5 S_blocks s2:=Q1
                    (λ   s2↦ by
                      calc z5 S_blocks s2*yI L δ (nu (s1*s2))
                          ≤ z5 S_blocks s2*1:=Qa (yP ..) (zE _ h0 s2)
                        _=z5 S_blocks s2:=mul_one _)
                    (z9 h0 (C:=1) (λ _↦ yH ..) (λ _↦ yP ..))
                    (yM S_blocks h0)
                _=1:=xV S_blocks h0)
    _=B:=by rw[tsum_mul_right,xV S_rest h3,one_mul]
 linarith
lemma t4 :
  Filter.Tendsto (λ N:ℕ↦ (x9 N:R)/(N:R)) Filter.atTop (nhds d_lim):=by
 rw[Metric.tendsto_atTop];intro ε hε;have hl:∃ y_lo:ℕ,d_lim - ε / 2< vM y_lo:=by
  by_contra d4;push Not at d4;have c0:d_lim≤ d_lim - ε / 2:=ciSup_le d4;linarith
 obtain ⟨y_lo,ol⟩:=hl;have hb:=vA y_lo (ε:=ε / 2) (by linarith)
 obtain ⟨y0,δ,wz,hδ,ph⟩:=vO (η:=ε / 5) (by linarith)
 obtain ⟨y1,ey⟩:=Z2 (5/(ε*δ)+1);obtain ⟨y2,td⟩:=Z2 (5 / ε)
 let y:=max (max y0 y1) (max y2 2)
 have h8:y0≤ y:=(Q5 y0 y1).trans (Q5 _ _);have h5:2≤ y:=(Q0 y2 2).trans (Q0 _ _);have he:=ph y h8;have h0:1/(δ*((y:R)-1)) < ε / 5:=by
  have te:(y1:R)≤(y:R):=by
   exact_mod_cast (Q0 y0 y1).trans (Q5 _ _)
  have k6:5/(ε*δ)<(y:R)-1:=by linarith
  have hi:0<(y:R)-1:=by
   have:(2:R)≤(y:R):=by exact_mod_cast h5
   linarith
  rw[div_lt_iff₀ (ZE hδ hi)]
  have:=(div_lt_iff₀ (ZE hε hδ)).1 k6
  nlinarith
 have h4:1/(y:R) < ε / 5:=by
  have hh:(y2:R)≤(y:R):=by
   exact_mod_cast (Q5 y2 2).trans (Q0 _ _)
  have hn:(0:R)<(y:R):=by exact_mod_cast (by omega:0< y)
  have k6:5 / ε < (y:R):=Zc td hh;rw[div_lt_iff₀ hn]
  have:=(div_lt_iff₀ hε).1 k6
  linarith
 have h9:=xD y (λ s↦ 1≤ nu s);have h7:=xD y (λ s↦ 1/(1+δ)< nu s∧nu s<1);have hc:=(Metric.tendsto_atTop.1 h9) (ε / 5) (by linarith)
 have h6:=(Metric.tendsto_atTop.1 h7) (ε / 5) (by linarith)
 rw[Filter.eventually_atTop] at hb;obtain ⟨N_lo,pk⟩:=hb;refine ⟨max (max N_lo 1) (max hc.choose h6.choose),λ N hN↦ ?_⟩;have bl:1≤N:=(Q0 N_lo 1).trans ((Q5 _ _).trans hN);have hq:(0:R)<(N:R):=by exact_mod_cast bl
 have hp:=pk N ((Q5 N_lo 1).trans ((Q5 _ _).trans hN));have hg:=hc.choose_spec N ((Q5 _ _).trans ((Q0 _ _).trans hN));have ha:=h6.choose_spec N ((Q0 _ _).trans ((Q0 _ _).trans hN));rw[Zy,XD] at hg ha ⊢;have ho:(Ico 1 N).filter (λ k↦ k< nusigma k) ⊆
   (((Ico 1 N).filter (λ k↦ 1≤ nu (z7 y k)) ∪
    (Ico 1 N).filter (λ k↦ 1/(1+δ)< nu (z7 y k)∧nu (z7 y k)<1)) ∪
    (Ico 1 N).filter (λ k↦ ¬ Squarefree (zD y k))) ∪
   (Ico 1 N).filter (λ k↦ 1+δ < g (zD y k)):=by
  intro k hk;simp only[mem_filter,mem_Ico,mem_union] at hk ⊢;have hs:1< nu k:=(tX hk.1.1).2 hk.2
  by_cases h1:1≤ nu (z7 y k)
  ·exact Or.inl (Or.inl (Or.inl ⟨hk.1,h1⟩))
  ·push Not at h1
   by_cases h2:1/(1+δ)< nu (z7 y k)
   ·exact Or.inl (Or.inl (Or.inr ⟨hk.1,h2,h1⟩))
   ·push Not at h2
    by_cases b3:Squarefree (zD y k)
    ·right
     refine ⟨hk.1,?_⟩;by_contra h3;push Not at h3;have ht:k=z7 y k*zD y k:=(zT y k).symm;rw[ht,vE (w1 (y:=y) hk.1.1) b3] at hs;have hf:0<1+δ:=by linarith
     have ou:nu (z7 y k)*g (zD y k)≤(1/(1+δ))*(1+δ) :=
      QV h2 h3 (yQ _) (by positivity)
     have:(1/(1+δ))*(1+δ)=1:=div_mul_cancel₀ 1 hf.ne'
     linarith
    ·exact Or.inl (Or.inr ⟨hk.1,b3⟩)
 have hm:x9 N ≤
   ((Ico 1 N).filter (λ k↦ 1≤ nu (z7 y k))).card +
   ((Ico 1 N).filter (λ k↦ 1/(1+δ)< nu (z7 y k)∧nu (z7 y k)<1)).card +
   ((Ico 1 N).filter (λ k↦ ¬ Squarefree (zD y k))).card +
   ((Ico 1 N).filter (λ k↦ 1+δ < g (zD y k))).card:=by
  calc x9 N
      ≤ _:=QO ho
    _≤_:=Zk _ _
    _≤_:=QL (Zk _ _) _
    _≤_:=QL (QL (Zk _ _) _) _
 have hj:(x9 N:R)/(N:R) ≤
   (((Ico 1 N).filter (λ k↦ 1≤ nu (z7 y k))).card:R)/(N:R) +
   (((Ico 1 N).filter (λ k↦ 1/(1+δ)< nu (z7 y k)∧nu (z7 y k)<1)).card:R)/(N:R) +
   (((Ico 1 N).filter (λ k↦ ¬ Squarefree (zD y k))).card:R)/(N:R) +
   (((Ico 1 N).filter (λ k↦ 1+δ < g (zD y k))).card:R)/(N:R):=by
  rw[<-add_div,<-add_div,<-add_div];apply Qb _ hq.le;exact_mod_cast hm
 have ut:=tQ h5 bl hδ;have hr:=wZ (by omega:1≤ y) bl
 have hd:(∑' s:ℕ,if 1≤ nu s then mu y s else 0)≤ d_lim:=s3 y;constructor
 ·linarith [ol,hp]
 ·linarith [hj,hg.2,ha.2,he,ut,h0,hr,h4,hd]
lemma tendsto_a_div_ten_pow :
  Filter.Tendsto (λ n:ℕ↦ (a n:R)/(10:R)^n) Filter.atTop (nhds d_lim):=by
 have h1:Filter.Tendsto (λ n:ℕ↦ (10:ℕ)^n) Filter.atTop Filter.atTop :=
  Filter.tendsto_atTop_atTop.2 (λ b↦ ⟨b,λ n hn↦ hn.trans (Nat.lt_pow_self (by omega:1<10)).le⟩)
 have h0:=t4.comp h1;refine h0.congr λ n↦ ?_;simp[Function.comp,sJ]
end Analytic
def D_sc:ℕ:=100000000
def S_sc:ℕ:=1000000000000
def SQ_sc:ℕ:=1000000000
noncomputable abbrev sR:R:=S_sc
noncomputable abbrev dR:R:=D_sc
noncomputable abbrev qR:R:=SQ_sc
def Z_sc:ℕ:=1000000
def z2 (a b:ℕ):ℕ:=(a+b-1)/b
def rF:ℕ→ ℕ
 | 0=>1 | 1=>2 | 2=>4 | 3=>8 | 4=>16 | 5=>32 | 6=>64
 | 7=>128 | 8=>256 | 9=>512 | 10=>1024 | 11=>2048 | _=>4096
def wH:List ℕ :=
 [3,5,7,11,13,17,19,23,29,31,37,41,43,47,53,59,61,67,71,73,79,83,89,97,101,103,107,109,113]
def x3 (n:ℕ):Bool :=
 if n≤113 then wH.contains n
 else wH.all (λ q↦ n % q != 0)
def zL (lo hi:ℕ):List ℕ :=
 let start:=if hi % 2 == 1 then hi else hi-1
 let steps:=if start>lo then (start-lo+1)/2 else 0
 let rec go:ℕ→ ℕ→ List ℕ→ List ℕ
  | 0,_,acc=>acc
  | fuel+1,n,acc =>
   if n≤ lo then acc
   else if x3 n then go fuel (n-2) (n :: acc)
   else go fuel (n-2) acc
 go steps start []
def v7:ℕ:=z2 (8*S_sc) (35*16000)+z2 (48*S_sc) (16000*16000)
def y3:ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ :=
 let rec go:ℕ→ ℕ→ ℕ→ ℕ→ ℕ→ ℕ→ ℕ→ ℕ→ ℕ→ ℕ →
   ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ
  | 0,_,a1,a2,a3,a4,p1,p2,p3,p4 =>
   let s2_4:=v7;let s2_3:=s2_4+a4;let s2_2:=s2_3+a3
   let s2_1:=s2_2+a2;let s2_0:=s2_1+a1
   (s2_0,s2_1,s2_2,s2_3,s2_4,p1,p1+p2,p1+p2+p3,p1+p2+p3+p4)
  | fuel+1,n,a1,a2,a3,a4,p1,p2,p3,p4 =>
   if x3 n then
    let sq:=z2 S_sc (n*n);let inv:=z2 SQ_sc n
    if n≤3500 then go fuel (n+2) (a1+sq) a2 a3 a4 (p1+inv) p2 p3 p4
    else if n≤5500 then go fuel (n+2) a1 (a2+sq) a3 a4 p1 (p2+inv) p3 p4
    else if n≤9000 then go fuel (n+2) a1 a2 (a3+sq) a4 p1 p2 (p3+inv) p4
    else go fuel (n+2) a1 a2 a3 (a4+sq) p1 p2 p3 (p4+inv)
   else go fuel (n+2) a1 a2 a3 a4 p1 p2 p3 p4
 go 6900 2201 0 0 0 0 0 0 0 0
inductive z1 where
 | leaf:ℕ→ z1
 | node:z1→ z1→ z1
def z1.zero:ℕ→ z1
 | 0=>.leaf 0
 | d+1=>let z:=z1.zero d;.node z z
def z1.add:ℕ→ z1→ ℕ→ ℕ→ z1
 | 0,.leaf v,_,w=>.leaf (v+w)
 | d+1,.node l r,i,w =>
  let np:=rF d
  if i< np then .node (z1.add d l i w) r
  else .node l (z1.add d r (i-np) w)
 | _,t,_,_=>t
def z1.ofListGo (defVal:ℕ):ℕ→ List ℕ→ z1 × List ℕ
 | 0,[]=>(.leaf defVal,[])
 | 0,x :: xs=>(.leaf x,xs)
 | d+1,xs =>
  let (l,xs1):=z1.ofListGo defVal d xs
  let (r,xs2):=z1.ofListGo defVal d xs1
  (.node l r,xs2)
def z1.ofList (d defVal:ℕ) (xs:List ℕ):z1 :=
 (z1.ofListGo defVal d xs).1
def z1.zipDotFloor:z1→ z1→ ℕ→ ℕ
 | .leaf a,.leaf b,acc=>acc+a*b/S_sc
 | .node l1 r1,.node l2 r2,acc =>
  z1.zipDotFloor r1 r2 (z1.zipDotFloor l1 l2 acc)
 | _,_,acc=>acc
def z1.zipDotCeil2:z1→ z1→ z1→ ℕ→ ℕ→ ℕ × ℕ
 | .leaf a1,.leaf a2,.leaf b,acc1,acc2 =>
  (acc1+z2 (a1*b) S_sc,acc2+z2 (a2*b) S_sc)
 | .node l1 r1,.node l2 r2,.node lb rb,acc1,acc2 =>
  let p:=z1.zipDotCeil2 l1 l2 lb acc1 acc2
  z1.zipDotCeil2 r1 r2 rb p.1 p.2
 | _,_,_,acc1,acc2=>(acc1,acc2)
def sM:List ℕ→ ℕ→ ℕ
 | [],acc=>acc
 | x :: xs,acc=>sM xs (acc+x)
def zZ (d p0 p1 den cap:ℕ) (r:List ℕ):List ℕ :=
 let rec go (as bs:List ℕ) (rem capRem:ℕ) (acc:List ℕ):List ℕ :=
  match capRem with
  | 0=>acc.reverse
  | c+1 =>
   match as,rem with
   | a :: as',k+1=>go as' bs k c ((a*p0/den) :: acc)
   | a :: as',0 =>
    match bs with
    | b :: bs'=>go as' bs' 0 c (((a*p0+b*p1)/den) :: acc)
    | []=>go as' [] 0 c ((a*p0/den) :: acc)
   | [],k+1=>go [] bs k c (0 :: acc)
   | [],0 =>
    match bs with
    | b :: bs'=>go [] bs' 0 c ((b*p1/den) :: acc)
    | []=>acc.reverse
 go r r d (cap+1) []
def yC (d p0 p1 den cap:ℕ) (r:List ℕ) (ov:ℕ):List ℕ × ℕ :=
 let rec go (as bs:List ℕ) (rem capRem:ℕ) (acc:List ℕ):List ℕ × List ℕ :=
  match capRem with
  | 0=>(acc.reverse,bs)
  | c+1 =>
   match as,rem with
   | a :: as',k+1=>go as' bs k c (z2 (a*p0) den :: acc)
   | a :: as',0 =>
    match bs with
    | b :: bs'=>go as' bs' 0 c (z2 (a*p0+b*p1) den :: acc)
    | []=>go as' [] 0 c (z2 (a*p0) den :: acc)
   | [],k+1=>go [] bs k c (0 :: acc)
   | [],0 =>
    match bs with
    | b :: bs'=>go [] bs' 0 c (z2 (b*p1) den :: acc)
    | []=>(acc.reverse,[])
 let (out,bsRem):=go r r d (cap+1) []
 (out,ov+z2 (sM bsRem 0*p1) den)
def xB (p B:ℕ):ℕ :=
 if p>500 then 15*B/1000
 else if p>150 then 45*B/1000
 else if p>47 then 105*B/1000
 else 205*B/1000
def x5 (p B:ℕ):ℕ:=(B*(12*p^3-6*p^2+4*p-3))/(12*p^4)
def xF (p B:ℕ):ℕ:=z2 (B*(6*p^2-3*p+2)) (6*p^3)
def wR (nu B:ℕ):ℕ :=
 if nu≥D_sc then 0
 else
  let u1:=D_sc-nu
  let u2:=u1*u1/D_sc
  let u3:=u2*u1/D_sc
  let u4:=u3*u1/D_sc
  let u5:=u4*u1/D_sc
  let u6:=u5*u1/D_sc
  B*(60*u1+30*u2+20*u3+15*u4+12*u5+10*u6)/(60*D_sc)
def tZ (nu B:ℕ):ℕ :=
 if nu≥D_sc then 0
 else if nu == 0 then 1000000000
 else
  let u1:=D_sc-nu
  let u2:=z2 (u1*u1) D_sc
  let u3:=z2 (u2*u1) D_sc
  let u4:=z2 (u3*u1) D_sc
  let u5:=z2 (u4*u1) D_sc
  let u6:=z2 (u5*u1) D_sc
  let t6:=z2 (10*u6*D_sc) nu
  z2 (B*(60*u1+30*u2+20*u3+15*u4+12*u5+t6)) (60*D_sc)
def y5 (isUB:Bool) (p me:ℕ) (st:List (ℕ × ℕ × ℕ)) (ge1:ℕ) :
  List (ℕ × ℕ × ℕ) × ℕ :=
 let rec goStates:List (ℕ × ℕ × ℕ)→ List (ℕ × ℕ × ℕ)→ ℕ→ List (ℕ × ℕ × ℕ) × ℕ
  | [],acc,g=>(acc,g)
  | (nu,sg,pr) :: rest,acc,g =>
   let rec goE:ℕ→ ℕ→ ℕ→ List (ℕ × ℕ × ℕ)→ ℕ→ List (ℕ × ℕ × ℕ) × ℕ
    | 0,_,_,a,g'=>(a,g')
    | fuel+1,e,pe,a,g' =>
     let pr2 :=
      if e< me then
       if isUB then z2 (pr*(p-1)) (pe*p) else pr*(p-1)/(pe*p)
      else
       if isUB then z2 pr pe else pr/pe
     let (nu2,sg2) :=
      if e == 0 then (nu,sg)
      else if e< me || !isUB then
       let den:=(p-1)*pe
       let numNu:=nu*(pe*p-1)+sg*(pe-p)
       let n2:=if isUB then z2 numNu den else numNu/den
       let s2 :=
        if isUB then z2 (sg*(pe+1)) pe
        else if e< me then sg*(pe+1)/pe
        else sg
       (n2,s2)
      else
       let n2:=z2 (nu*p+sg) (p-1)
       let s2:=z2 (sg*(pe+1)) pe
       (n2,s2)
     if nu2≥D_sc then goE fuel (e+1) (pe*p) a (g'+pr2)
     else goE fuel (e+1) (pe*p) ((nu2,sg2,pr2) :: a) g'
   let (acc',g'):=goE (me+1) 0 1 acc g
   goStates rest acc' g'
 goStates st [] ge1
def wG:List (ℕ × ℕ):=[(2,16),(3,8),(5,5),(7,4),(11,3),(13,3)]
def wF (isUB:Bool):List (ℕ × ℕ × ℕ) × ℕ :=
 wG.foldl (λ (st,g) (p,me)↦ y5 isUB p me st g) ([(0,D_sc,S_sc)],0)
def wY:ℕ→ ℕ
 | 2=>6389056100
 | 3=>19085536927
 | 4=>53598150045
 | _=>1000000000000
def zY (z:ℕ):ℕ :=
 let rec go:ℕ→ ℕ→ ℕ→ ℕ→ ℕ
  | 0,_,_,sm=>sm
  | fuel+1,k,tk,sm =>
   let tk':=tk*z/(k*Z_sc)
   go fuel (k+1) tk' (sm+tk')
 go 16 1 Z_sc Z_sc
def sS (Y s2S phQ u d:ℕ):ℕ :=
 let t1:=Y*u*d*Z_sc/12000
 let t2:=z2 (Y*wY u*s2S*Z_sc) (SQ_sc*S_sc)
 if t1≤ t2 then SQ_sc
 else
  let q_s:=z2 (SQ_sc*Z_sc) (zY (t1-t2))
  min SQ_sc (phQ+q_s)
def v8:List (ℕ × ℕ) :=
 [(4,2),(4,2),(3,3),(3,3),(2,3),(2,3),(1,3),(1,3),(1,3),
  (0,3),(0,3),(0,3),(0,3),(0,3),(0,3),(0,3),(0,3),(0,3),
  (0,3),(0,3),(0,3),(0,3),(0,3),(0,3),(0,3),(0,4),(0,4),
  (0,4),(0,4),(0,4),(0,4),(0,4),(0,4),(0,4),(0,4),(0,4)]
def yV (xs:List ℕ):List ℕ :=
 let rec go:List ℕ→ ℕ→ List ℕ→ List ℕ
  | [],_,acc=>acc
  | x :: rest,s,acc=>let s':=s+x;go rest s' (s' :: acc)
 go xs.reverse 0 []
def y4 (r ws:List ℕ):List ℕ :=
 let m:=ws.length
 let rec dot:List ℕ→ List ℕ→ ℕ→ ℕ
  | [],_,acc=>acc
  | _,[],acc=>acc
  | a :: as,b :: bs,acc=>dot as bs (acc+a*b)
 let rec go:List ℕ→ List ℕ→ List ℕ→ List ℕ
  | [],_,acc=>acc.reverse
  | x :: xs,win,acc=>go xs ((x :: win).take m) (dot win ws 0 :: acc)
 go r [] []
def x7 (r:List ℕ) (ov:ℕ) (qt:List ℕ) (qRem:ℕ):List ℕ :=
 let sufs:=yV r
 let convs:=y4 r qt
 let qRemS:=z2 (qRem*S_sc) SQ_sc
 let rec combine:List ℕ→ List ℕ→ List ℕ→ List ℕ
  | s :: ss,c :: cs,acc=>combine ss cs (min S_sc (ov+s+z2 c SQ_sc+qRemS) :: acc)
  | _,_,acc=>acc.reverse
 combine sufs convs []
def xC (r:List ℕ) (lt:List ℕ):List ℕ :=
 let sufs:=yV r
 let convs:=y4 r lt
 let rec combine:List ℕ→ List ℕ→ List ℕ→ List ℕ
  | s :: ss,c :: cs,acc=>combine ss cs ((s+c/SQ_sc) :: acc)
  | _,_,acc=>acc.reverse
 combine sufs convs []
def x4:List ℕ × ℕ :=
 let rec go:ℕ→ ℕ→ ℕ→ ℕ→ ℕ→ ℕ→ ℕ→ List ℕ × ℕ
  | 0,_,p1,p2,p3,p4,p1Lo=>([SQ_sc-p1,SQ_sc-p2,SQ_sc-p3,SQ_sc-p4],p1Lo)
  | fuel+1,q,p1,p2,p3,p4,p1Lo =>
   if x3 q then
    let q2:=2*q*q;let lhs:=4000*(2*q-1)
    let p1':=if lhs≥ q2 then z2 (p1*(q-1)) q else p1
    let p2':=if lhs≥2*q2 then z2 (p2*(q-1)) q else p2
    let p3':=if lhs≥3*q2 then z2 (p3*(q-1)) q else p3
    let p4':=if lhs≥4*q2 then z2 (p4*(q-1)) q else p4
    let p1Lo':=if lhs≥ q2 then p1Lo*(q-1)/q else p1Lo
    go fuel (q+2) p1' p2' p3' p4' p1Lo'
   else go fuel (q+2) p1 p2 p3 p4 p1Lo
 go 1600 801 SQ_sc SQ_sc SQ_sc SQ_sc SQ_sc
def zB (ps:List ℕ):ℕ :=
 ps.foldl (λ acc p↦ acc+z2 S_sc (p*p)) 0
def w8 (ps:List ℕ):ℕ :=
 ps.foldl (λ acc p↦ acc+z2 S_sc (p*p*p)) 0
def wV (prMin:ℕ) (st:List (ℕ × ℕ × ℕ)):List (ℕ × ℕ × ℕ) × ℕ :=
 let rec go:List (ℕ × ℕ × ℕ)→ List (ℕ × ℕ × ℕ)→ ℕ→ List (ℕ × ℕ × ℕ) × ℕ
  | [],acc,drop=>(acc,drop)
  | (nu,sg,pr) :: rest,acc,drop =>
   if pr≥ prMin then go rest ((nu,sg,pr) :: acc) drop
   else go rest acc (drop+pr)
 go st [] 0
def zU (d:ℕ) (acc:ℕ × ℕ × z1) (nu w:ℕ):ℕ × ℕ × z1 :=
 let (g1,lo,tr):=acc
 if nu≥D_sc then (g1+w,lo,tr)
 else if nu == 0 then acc
 else if nu<81000000 then (g1,lo+w,tr)
 else if wR nu 12000≤2460 then (g1,lo,z1.add d tr (wR nu 12000) w)
 else (g1,lo+w,tr)
def xH (st1:List (ℕ × ℕ × ℕ)) (acc:ℕ × ℕ × z1) (q1 q2m wp:ℕ):ℕ × ℕ × z1 :=
 let fNum:=q1*q2m;let fDen:=(q1-1)*(q2m-1)
 let cNum:=q1*q1*q2m*q2m;let cDen:=(q1*q1-1)*(q2m*q2m-1)
 st1.foldl (λ a (nu,sg,pr) ↦
  let nuU:=z2 (nu*fNum+sg*(fNum-fDen)) fDen
  let pt:=z2 (pr*wp) S_sc
  let w:=if nuU≥D_sc then pt else z2 (pt*cNum) cDen
  zU 12 a nuU w) acc
def yX (s2_0:ℕ) (ps13_2200:List ℕ):ℕ × ℕ × z1 :=
 let (stUB,ge1UB):=wF true
 let acc0:=stUB.foldl (λ acc (nu,_,pr)↦ zU 12 acc nu pr) (ge1UB,0,z1.zero 12)
 let (st1,dropMass):=wV 500000 stUB
 let ps13_100:=ps13_2200.filter (·≤100)
 let s2_tail:=zB (ps13_2200.filter (· > 100))+s2_0
 let s2_13:=zB ps13_2200+s2_0
 let dropBound:=z2 (dropMass*s2_13) S_sc
 let acc1:=ps13_100.foldl (λ acc q ↦
  st1.foldl (λ a (nu,sg,pr) ↦
   let nu2:=z2 (nu*(q*q+q+1)+sg*q) (q*q)
   let pe2:=z2 (pr*(q-1)) (q*q*q)
   let w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1)
   let a1:=zU 12 a nu2 w2
   if q≤31 then
    let nu3:=z2 (nu*q+sg) (q-1)
    let pe3:=z2 pr (q*q*q)
    let w3:=if nu3≥D_sc then pe3 else z2 (pe3*q*q) (q*q-1)
    zU 12 a1 nu3 w3
   else a1) acc) acc0
 let s3_37_100:=w8 (ps13_100.filter (·≥37))
 let acc1e3:=st1.foldl (λ acc (nu,sg,pr) ↦
  let nuU:=z2 (nu*37+sg) 36
  let pt:=z2 (pr*s3_37_100) S_sc
  let w:=if nuU≥D_sc then pt else z2 (pt*37*37) (37*37-1)
  zU 12 acc nuU w) acc1
 let acc1t:=st1.foldl (λ acc (nu,sg,pr) ↦
  let nuU:=z2 (nu*101+sg) 100
  let pt:=z2 (pr*s2_tail) S_sc
  let w:=if nuU≥D_sc then pt else z2 (pt*101*101) (101*101-1)
  zU 12 acc nuU w) acc1e3
 let s2_17:=zB (ps13_2200.filter (· > 17))+s2_0
 let s2_19:=zB (ps13_2200.filter (· > 19))+s2_0
 let s2_23:=zB (ps13_2200.filter (· > 23))+s2_0
 let ubC2_3:=z2 (s2_13*s2_13*s2_13) (6*S_sc*S_sc)
 let acc2:=(acc1t.1+dropBound+ubC2_3,acc1t.2.1,acc1t.2.2)
 let acc2:=xH st1 acc2 17 19 (z2 s2_17 (17*17))
 let acc2:=xH st1 acc2 19 23 (z2 s2_19 (19*19))
 let acc2:=xH st1 acc2 23 29 (z2 s2_23 (23*23))
 xH st1 acc2 29 31 (z2 (s2_23*s2_23) (2*S_sc))
def xE (dLB dUB q pref:ℕ) (st:ℕ × z1 × z1 × ℕ × ℕ) (pe vn:ℕ) :
  ℕ × z1 × z1 × ℕ × ℕ :=
 let (g,pTr,nTr,nl,nt):=st
 if vn≥D_sc then (g+pe*pref/S_sc,pTr,nTr,nl,nt)
 else if vn<94000000 then st
 else
  let kh:=tZ vn 4000
  let wPos:=pe*q/(q-1)
  let pTr':=if kh≤820 then z1.add dLB pTr kh wPos else pTr
  let klM:=wR vn 12000-xF q 12000
  let wNeg:=z2 (pe*q) (q*q-1)
  let nt':=nt+z2 pe q
  if klM≤2460 then (g,pTr',z1.add dUB nTr klM wNeg,nl,nt')
  else (g,pTr',nTr,nl+wNeg,nt')
def yE (st1:List (ℕ × ℕ × ℕ)) (acc:ℕ × z1 × z1 × ℕ × ℕ × ℕ) (q:ℕ) :
  ℕ × z1 × z1 × ℕ × ℕ × ℕ :=
 let (g1,tp,tn,nlo,ntl,pref):=acc
 let (g1',tp',tn',nlo',ntl'):=st1.foldl (λ st (nu,sg,pr) ↦
  let nu2:=(nu*(q*q+q+1)+sg*q)/(q*q)
  let pe2:=pr*(q-1)/(q*q*q)
  let s1:=xE 10 12 q pref st pe2 nu2
  if q≤31 then
   let nu3:=(nu*(q^3+q^2+q+1)+sg*(q*q+q))/(q^3)
   let pe3:=pr/(q^3)
   xE 10 12 q pref s1 pe3 nu3
  else s1) (g1,tp,tn,nlo,ntl)
 (g1',tp',tn',nlo',ntl',pref*(q*q-1)/(q*q))
def yY (ps13_100:List ℕ):ℕ × ℕ × ℕ × z1 × z1 × ℕ × ℕ :=
 let (stLB,ge1LB):=wF false
 let (m31,m127,trPos0):=stLB.foldl (λ (a31,a127,tr) (nu,_,pr) ↦
  if nu<81000000 then (a31,a127,tr)
  else
   let kh:=tZ nu 4000
   let tr':=if kh≤820 then z1.add 10 tr kh pr else tr
   let a31':=if nu == 31*D_sc/32 then a31+pr else a31
   let a127':=if nu == 127*D_sc/128 then a127+pr else a127
   (a31',a127',tr')) (0,0,z1.zero 10)
 let (st1,_):=wV 100000 stLB
 let (g1,trPos,trNeg,negLo,negTail,_) :=
  ps13_100.foldl (yE st1) (ge1LB,trPos0,z1.zero 12,0,0,S_sc)
 (g1,m31,m127,trPos,trNeg,negLo,negTail)
def vT (cp:ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ):ℕ→ ℕ × ℕ × ℕ
 | 0=>(2200,cp.1,0)
 | 1=>(3500,cp.2.1,cp.2.2.2.2.2.1)
 | 2=>(5500,cp.2.2.1,cp.2.2.2.2.2.2.1)
 | 3=>(9000,cp.2.2.2.1,cp.2.2.2.2.2.2.2.1)
 | _=>(16000,cp.2.2.2.2.1,cp.2.2.2.2.2.2.2.2)
def xU (cp:ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ) (d:ℕ):List (ℕ × ℕ)→ List ℕ→ List ℕ
 | [],acc=>acc.reverse
 | (yi,u) :: rest,acc =>
  let (Y,s2S,phQ):=vT cp yi
  xU cp (d+1) rest (sS Y s2S phQ u d :: acc)
def sX (ubTab:List ℕ) (demUB:ℕ × ℕ × z1) (dotPair:ℕ × ℕ):ℕ :=
 demUB.1+z2 (demUB.2.1*ubTab.getLast!) S_sc+dotPair.1
def sY (cp:ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ) (ps13_2200:List ℕ)
  (ubTab:List ℕ) (rLo:List ℕ) (p1Lo:ℕ) (lbTree:z1)
  (lbPair:ℕ × ℕ × ℕ × z1 × z1 × ℕ × ℕ) (dotPair:ℕ × ℕ):ℕ :=
 let ubLast:=ubTab.getLast!
 let s2_tail:=zB (ps13_2200.filter (· > 100))+cp.1
 let (ge1LB,m31,m127,trPos,_,negLo,negTail):=lbPair
 let rLo0:=rLo.head!
 let extraM:=m31*(rLo0*p1Lo/(31*SQ_sc))/S_sc +
        m127*(rLo0*p1Lo/(127*SQ_sc))/S_sc
 let posDot:=z1.zipDotFloor trPos lbTree 0
 let negDot:=z2 (negLo*ubLast) S_sc+dotPair.2+z2 (negTail*s2_tail) S_sc
 ge1LB+extraM+posDot-negDot
def evalAllFast:ℕ × ℕ :=
 let cp:=y3
 let qtAll:=xU cp 1 v8 []
 let ps13_2200:=zL 13 2200
 let rHiPair:=ps13_2200.reverse.foldl
  (λ (r,o) p↦ yC (xF p 12000) (p*(p-1)) (p-1) (p*p) (xB p 12000) r o)
  ([S_sc],0)
 let ubTab:=x7 rHiPair.1 rHiPair.2 (qtAll.take 35) qtAll.getLast!
 let ubTree:=z1.ofList 12 ubTab.getLast! ubTab
 let demUB:=yX cp.1 ps13_2200
 let ps13_800:=ps13_2200.filter (·≤800)
 let ps13_100:=ps13_800.filter (·≤100)
 let rLo:=ps13_800.reverse.foldl
  (λ r p ↦
   if p≤100 then zZ (x5 p 4000) (p*(p-1)) (p-1) (p*p) (xB p 4000) r
   else zZ (x5 p 4000) (p-1) 1 p (xB p 4000) r)
  [S_sc]
 let ltPair:=x4
 let lbTab:=xC rLo ltPair.1
 let lbTree:=z1.ofList 10 0 lbTab
 let lbPair:=yY ps13_100
 let dotPair:=z1.zipDotCeil2 demUB.2.2 lbPair.2.2.2.2.1 ubTree 0 0
 (sY cp ps13_2200 ubTab rLo ltPair.2 lbTree lbPair dotPair,
  sX ubTab demUB dotPair)
def checkPair:ℕ × ℕ→ Bool
 | (lb,ub)=>decide (80900000000≤ lb) && decide (ub<81000000000)
section Soundness5A
open scoped Classical
lemma zJ (a b:ℕ):((a/b:ℕ):R)≤(a:R)/(b:R):=by
 by_cases hb:b=0
 ·subst hb;simp
 ·have no:(0:R)<(b:R):=by exact_mod_cast Q8 hb
  rw[le_div_iff₀ no];exact_mod_cast ZJ a b
lemma z8 {a b:ℕ} (hb:0< b):(a:R)/(b:R)≤(z2 a b:R):=by
 unfold z2;have no:(0:R)<(b:R):=by exact_mod_cast hb
 rw[div_le_iff₀ no];have h1:a≤(a+b-1)/b*b:=by
  have vo:=QW (a+b-1) b;rw[QX] at vo;have gs:(a+b-1) % b< b:=Xa _ hb;omega
 exact_mod_cast h1
lemma qD {d:ℕ} (hd:d≤11):rF d=2^d:=by
 interval_cases d <;> rfl
lemma vS {x:R} (i6:0≤ x) (ag:x≤1) :
  x-x^2/2+x^3/3-x^4/4≤ log (1+x):=by
 let f:R→ R:=fun t=>log (1+t)-(t-t^2/2+t^3/3-t^4/4)
 have g4:f 0=0:=by simp[f]
 have h0:∀ t∈Set.Icc (0:R) 1,
   HasDerivAt f (t^4/(1+t)) t:=by
  intro t ht;have p8:(1:R)+t≠0:=by linarith [ht.1]
  have ha:HasDerivAt (λ u↦ log (1+u)) (1/(1+t)) t:=by
   have h1:HasDerivAt (λ u:R↦ 1+u) 1 t:=(hasDerivAt_id t).const_add 1
   simpa using h1.log p8
  have h5:HasDerivAt (λ u:R↦ u-u^2/2+u^3/3-u^4/4)
    (1-t+t^2-t^3) t:=by
   have h1:=hasDerivAt_id t;have h2:=(hasDerivAt_pow 2 t).div_const 2;have h3:=(hasDerivAt_pow 3 t).div_const 3;have h4:=(hasDerivAt_pow 4 t).div_const 4;have h8:HasDerivAt (λ u:R↦ u-u^2/2+u^3/3-u^4/4)
     (((1-(2:R)*t^(2-1)/2)+(3:R)*t^(3-1)/3)-(4:R)*t^(4-1)/4) t :=
    ((h1.fun_sub h2).fun_add h3).fun_sub h4
   convert h8 using 1
   ring
  have h9:HasDerivAt f (1/(1+t)-(1-t+t^2-t^3)) t:=ha.sub h5
  convert h9 using 1
  field_simp[p8];ring
 have h6:MonotoneOn f (Set.Icc 0 1):=by
  refine monotoneOn_of_deriv_nonneg (convex_Icc 0 1) ?_ ?_ ?_
  ·exact λ t ht↦ (h0 t ht).continuousAt.continuousWithinAt
  ·exact λ t ht↦ (h0 t (Ze ht)).differentiableAt.differentiableWithinAt
  ·intro t ht
   have h7:=Ze ht;rw[(h0 t h7).deriv]
   have:0<1+t:=by linarith [h7.1]
   positivity
 have:=h6 ⟨Qp 0,by norm_num⟩ ⟨i6,ag⟩ i6
 simp only[f,g4] at this;linarith
lemma rO {x:R} (i6:0≤ x) (ag:x≤1) :
  log (1+x)≤ x-x^2/2+x^3/3:=by
 let f:R→ R:=fun t=>(t-t^2/2+t^3/3)-log (1+t)
 have g4:f 0=0:=by simp[f]
 have h0:∀ t∈Set.Icc (0:R) 1,
   HasDerivAt f (t^3/(1+t)) t:=by
  intro t ht;have p8:(1:R)+t≠0:=by linarith [ht.1]
  have h9:HasDerivAt (λ u↦ log (1+u)) (1/(1+t)) t:=by
   have h1:HasDerivAt (λ u:R↦ 1+u) 1 t:=(hasDerivAt_id t).const_add 1
   simpa using h1.log p8
  have h4:HasDerivAt (λ u:R↦ u-u^2/2+u^3/3) (1-t+t^2) t:=by
   have h1:=hasDerivAt_id t;have h2:=(hasDerivAt_pow 2 t).div_const 2;have h3:=(hasDerivAt_pow 3 t).div_const 3;have h7:HasDerivAt (λ u:R↦ u-u^2/2+u^3/3)
     ((1-(2:R)*t^(2-1)/2)+(3:R)*t^(3-1)/3) t :=
    (h1.fun_sub h2).fun_add h3
   convert h7 using 1
   ring
  have h8:HasDerivAt f ((1-t+t^2)-1/(1+t)) t:=h4.sub h9
  convert h8 using 1
  field_simp[p8];ring
 have h5:MonotoneOn f (Set.Icc 0 1):=by
  refine monotoneOn_of_deriv_nonneg (convex_Icc 0 1) ?_ ?_ ?_
  ·exact λ t ht↦ (h0 t ht).continuousAt.continuousWithinAt
  ·exact λ t ht↦ (h0 t (Ze ht)).differentiableAt.differentiableWithinAt
  ·intro t ht
   have h6:=Ze ht;rw[(h0 t h6).deriv];have zq:0≤ t:=h6.1
   have:0<1+t:=by linarith
   positivity
 have:=h5 ⟨Qp 0,by norm_num⟩ ⟨i6,ag⟩ i6
 simp only[f,g4] at this;linarith
lemma sB {u:R} (p7:0≤ u) (fe:u<1) :
  u+u^2/2+u^3/3+u^4/4+u^5/5+u^6/6≤-log (1-u):=by
 let f:R→ R:=fun t=>-log (1-t)-(t+t^2/2+t^3/3+t^4/4+t^5/5+t^6/6)
 have g4:f 0=0:=by simp[f]
 have h0:∀ t∈Set.Icc (0:R) u,HasDerivAt f (t^6/(1-t)) t:=by
  intro t ht;have p8:(1:R)-t≠0:=by linarith [ht.2]
  have hd:HasDerivAt (λ s:R↦ 1-s) (-1) t:=(hasDerivAt_id t).const_sub 1;have hc:HasDerivAt (λ s↦ -log (1-s)) (1/(1-t)) t:=by
   have hn:HasDerivAt (λ s↦ -log (1-s)) (-((-1)/(1-t))) t:=(hd.log p8).neg
   convert hn using 1
   ring
  have h7:HasDerivAt (λ s:R↦ s+s^2/2+s^3/3+s^4/4+s^5/5+s^6/6)
    (1+t+t^2+t^3+t^4+t^5) t:=by
   have h1:=hasDerivAt_id t;have h2:=(hasDerivAt_pow 2 t).div_const 2;have h3:=(hasDerivAt_pow 3 t).div_const 3;have h4:=(hasDerivAt_pow 4 t).div_const 4;have h5:=(hasDerivAt_pow 5 t).div_const 5;have h6:=(hasDerivAt_pow 6 t).div_const 6;have ha:HasDerivAt (λ s:R↦ s+s^2/2+s^3/3+s^4/4+s^5/5+s^6/6)
     (((((1+(2:R)*t^(2-1)/2)+(3:R)*t^(3-1)/3) +
      (4:R)*t^(4-1)/4)+(5:R)*t^(5-1)/5)+(6:R)*t^(6-1)/6) t :=
    ((((h1.fun_add h2).fun_add h3).fun_add h4).fun_add h5).fun_add h6
   convert ha using 1
   ring
  have hb:HasDerivAt f (1/(1-t)-(1+t+t^2+t^3+t^4+t^5)) t:=hc.sub h7
  convert hb using 1
  field_simp[p8];ring
 have h8:MonotoneOn f (Set.Icc 0 u):=by
  refine monotoneOn_of_deriv_nonneg (convex_Icc 0 u) ?_ ?_ ?_
  ·exact λ t ht↦ (h0 t ht).continuousAt.continuousWithinAt
  ·exact λ t ht↦ (h0 t (Ze ht)).differentiableAt.differentiableWithinAt
  ·intro t ht
   have h9:=Ze ht;rw[(h0 t h9).deriv]
   have:0<1-t:=by linarith [h9.2]
   positivity
 have:=h8 ⟨Qp 0,p7⟩ ⟨p7,Qp u⟩ p7
 simp only[f,g4] at this;linarith
lemma sA {u:R} (p7:0≤ u) (fe:u<1) :
  -log (1-u)≤ u+u^2/2+u^3/3+u^4/4+u^5/5+u^6/(6*(1-u)):=by
 let f:R→ R:=fun t=>(t+t^2/2+t^3/3+t^4/4+t^5/5+t^6/(6*(1-t)))+log (1-t)
 have g4:f 0=0:=by simp[f]
 have h0:∀ t∈Set.Icc (0:R) u,HasDerivAt f (t^6/(6*(1-t)^2)) t:=by
  intro t ht;have p8:(1:R)-t≠0:=by linarith [ht.2]
  have h9:HasDerivAt (λ s:R↦ 1-s) (-1) t:=(hasDerivAt_id t).const_sub 1;have hd:HasDerivAt (λ s↦ log (1-s)) (-1/(1-t)) t:=h9.log p8;have h7:HasDerivAt (λ s:R↦ s+s^2/2+s^3/3+s^4/4+s^5/5)
    (1+t+t^2+t^3+t^4) t:=by
   have h1:=hasDerivAt_id t;have h2:=(hasDerivAt_pow 2 t).div_const 2;have h3:=(hasDerivAt_pow 3 t).div_const 3;have h4:=(hasDerivAt_pow 4 t).div_const 4;have h5:=(hasDerivAt_pow 5 t).div_const 5;have h6:HasDerivAt (λ s:R↦ s+s^2/2+s^3/3+s^4/4+s^5/5)
     ((((1+(2:R)*t^(2-1)/2)+(3:R)*t^(3-1)/3) +
      (4:R)*t^(4-1)/4)+(5:R)*t^(5-1)/5) t :=
    (((h1.fun_add h2).fun_add h3).fun_add h4).fun_add h5
   convert h6 using 1
   ring
  have ha:HasDerivAt (λ s:R↦ s^6/(6*(1-s)))
    ((6*t^5*(6*(1-t))-t^6*(-6))/(6*(1-t))^2) t:=by
   have hb:HasDerivAt (λ s:R↦ s^6) (6*t^5) t:=by
    simpa using hasDerivAt_pow 6 t
   have he:HasDerivAt (λ s:R↦ 6*(1-s)) (-6) t:=by
    simpa using h9.const_mul 6
   exact hb.div he (Xg (by norm_num) p8)
  have h6:HasDerivAt f (((1+t+t^2+t^3+t^4) +
    (6*t^5*(6*(1-t))-t^6*(-6))/(6*(1-t))^2)+(-1/(1-t))) t :=
   (h7.add ha).add hd
  convert h6 using 1
  field_simp[p8];ring
 have h8:MonotoneOn f (Set.Icc 0 u):=by
  refine monotoneOn_of_deriv_nonneg (convex_Icc 0 u) ?_ ?_ ?_
  ·exact λ t ht↦ (h0 t ht).continuousAt.continuousWithinAt
  ·exact λ t ht↦ (h0 t (Ze ht)).differentiableAt.differentiableWithinAt
  ·intro t ht
   have hc:=Ze ht;rw[(h0 t hc).deriv];positivity
 have:=h8 ⟨Qp 0,p7⟩ ⟨p7,Qp u⟩ p7
 simp only[f,g4] at this;linarith
lemma rW {p B:ℕ} (hp:2≤ p) (hB:0<B) :
  (x5 p B:R)/(B:R)≤ log (1+1/(p:R)):=by
 have bg:(2:R)≤(p:R):=by exact_mod_cast hp
 have b0:(0:R)<(p:R):=by linarith
 have bc:(0:R)<(B:R):=by exact_mod_cast hB
 have i6:(0:R)≤1/(p:R):=by positivity
 have ag:(1:R)/(p:R)≤1:=by rw[Q7 b0];linarith
 have h3:=vS i6 ag;have h1:6*p^2≤12*p^3:=by nlinarith
 have h0:3≤12*p^3-6*p^2+4*p:=by nlinarith
 have h4:(x5 p B:R)≤(B:R)*(12*(p:R)^3-6*(p:R)^2+4*(p:R)-3)/(12*(p:R)^4):=by
  unfold x5
  calc (((B*(12*p^3-6*p^2+4*p-3))/(12*p^4):ℕ):R)
      ≤ ((B*(12*p^3-6*p^2+4*p-3):ℕ):R)/((12*p^4:ℕ):R) :=
        zJ _ _
    _=(B:R)*(12*(p:R)^3-6*(p:R)^2+4*(p:R)-3)/(12*(p:R)^4):=by
        rw[Nat.cast_mul,Qj h0,Nat.cast_add,Qj h1];push_cast;ring
 have h2:(12*(p:R)^3-6*(p:R)^2+4*(p:R)-3)/(12*(p:R)^4) =
   1/(p:R)-(1/(p:R))^2/2+(1/(p:R))^3/3-(1/(p:R))^4/4:=by
  field_simp[b0.ne'];ring
 rw[div_le_iff₀ bc]
 calc (x5 p B:R)
     ≤ (B:R)*(12*(p:R)^3-6*(p:R)^2+4*(p:R)-3)/(12*(p:R)^4):=h4
   _=(B:R)*((12*(p:R)^3-6*(p:R)^2+4*(p:R)-3)/(12*(p:R)^4)):=by ring
   _=(B:R)*(1/(p:R)-(1/(p:R))^2/2+(1/(p:R))^3/3-(1/(p:R))^4/4):=by rw[h2]
   _≤(B:R)*log (1+1/(p:R)):=Qa h3 bc.le
   _=log (1+1/(p:R))*(B:R):=QX _ _
lemma tY {p B:ℕ} (hp:2≤ p) (hB:0<B) :
  log (1+1/(p:R))≤(xF p B:R)/(B:R):=by
 have bg:(2:R)≤(p:R):=by exact_mod_cast hp
 have b0:(0:R)<(p:R):=by linarith
 have bc:(0:R)<(B:R):=by exact_mod_cast hB
 have i6:(0:R)≤1/(p:R):=by positivity
 have ag:(1:R)/(p:R)≤1:=by rw[Q7 b0];linarith
 have h3:=rO i6 ag;have h0:3*p≤6*p^2:=by nlinarith
 have h1:(B:R)*(6*(p:R)^2-3*(p:R)+2)/(6*(p:R)^3)≤(xF p B:R):=by
  unfold xF;have hc:=z8 (a:=B*(6*p^2-3*p+2)) (b:=6*p^3) (by positivity)
  convert hc using 1
  rw[Nat.cast_mul,Nat.cast_add,Qj h0];push_cast;ring
 have h2:(6*(p:R)^2-3*(p:R)+2)/(6*(p:R)^3) =
   1/(p:R)-(1/(p:R))^2/2+(1/(p:R))^3/3:=by
  field_simp[b0.ne'];ring
 rw[le_div_iff₀ bc]
 calc log (1+1/(p:R))*(B:R)
     = (B:R)*log (1+1/(p:R)):=QX _ _
   _≤(B:R)*(1/(p:R)-(1/(p:R))^2/2+(1/(p:R))^3/3) :=
       Qa h3 bc.le
   _=(B:R)*(6*(p:R)^2-3*(p:R)+2)/(6*(p:R)^3):=by rw[<-h2];ring
   _≤(xF p B:R):=h1
lemma uE {nu B:ℕ} (k7:0< nu) (n8:nu<D_sc) (hB:0<B) :
  (wR nu B:R)/(B:R)≤-log ((nu:R)/dR):=by
 have h7:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 have bc:(0:R)<(B:R):=by exact_mod_cast hB
 set u:R:=((D_sc-nu:ℕ):R)/dR;have h9:1-u=(nu:R)/dR:=by
  dsimp only[u];rw[Qj n8.le];field_simp[h7.ne'];ring
 have p7:0≤ u:=by positivity
 have fe:u<1:=by
  have:(0:R)<(nu:R)/dR:=Zm (by exact_mod_cast k7) h7
  linarith
 have hb:=sB p7 fe;rw[h9] at hb;have h8 : ¬ (nu≥D_sc):=by omega
 unfold wR;rw[if_neg h8];dsimp only;set u1:=D_sc-nu;set u2:=u1*u1/D_sc;set u3:=u2*u1/D_sc;set u4:=u3*u1/D_sc;set u5:=u4*u1/D_sc;set u6:=u5*u1/D_sc;have h1:(u1:R)/dR≤ u:=Qp u;have h0:∀ (a:ℕ) (k:ℕ),(a:R)/dR≤ u^k →
   ((a*u1/D_sc:ℕ):R)/dR≤ u^(k+1):=by
  intro a k ha
  calc ((a*u1/D_sc:ℕ):R)/dR
      ≤ ((a*u1:ℕ):R)/dR/dR :=
        Qb (zJ _ _) h7.le
    _=((a:R)/dR)*u:=by rw[Nat.cast_mul];dsimp only[u];ring
    _≤ u^k*u:=Qc ha p7
    _=u^(k+1):=by rw[pow_succ]
 have h2:(u2:R)/dR≤ u^2:=by simpa [pow_one] using h0 u1 1 (by simpa using h1)
 have h3:(u3:R)/dR≤ u^3:=h0 u2 2 h2;have h4:(u4:R)/dR≤ u^4:=h0 u3 3 h3;have h5:(u5:R)/dR≤ u^5:=h0 u4 4 h4;have h6:(u6:R)/dR≤ u^6:=h0 u5 5 h5;have hc:((60*u1+30*u2+20*u3+15*u4+12*u5+10*u6:ℕ):R)/(60*dR) ≤
   u+u^2/2+u^3/3+u^4/4+u^5/5+u^6/6:=by
  push_cast;have a5:(60*(u1:R)+30*(u2:R)+20*(u3:R)+15*(u4:R)+12*(u5:R)+10*(u6:R))/(60*dR) =
    (u1:R)/dR+((u2:R)/dR)/2+((u3:R)/dR)/3 +
    ((u4:R)/dR)/4+((u5:R)/dR)/5+((u6:R)/dR)/6:=by
   field_simp[h7.ne'];ring
  rw[a5];linarith
 calc (((B*(60*u1+30*u2+20*u3+15*u4+12*u5+10*u6)/(60*D_sc):ℕ):R))/(B:R)
     ≤ (((B*(60*u1+30*u2+20*u3+15*u4+12*u5+10*u6):ℕ):R)/((60*D_sc:ℕ):R))/(B:R) :=
       Qb (zJ _ _) bc.le
   _=((60*u1+30*u2+20*u3+15*u4+12*u5+10*u6:ℕ):R)/(60*dR):=by
       rw[Nat.cast_mul,Nat.cast_mul,Nat.cast_ofNat];field_simp[bc.ne',h7.ne']
   _≤ u+u^2/2+u^3/3+u^4/4+u^5/5+u^6/6:=hc
   _≤-log ((nu:R)/dR):=hb
lemma sO {nu B u1 u2 u3 u4 u5 u6 t6:ℕ}
  (k7:0< nu) (n8:nu<D_sc) (hB:0<B)
  (fd:u1=D_sc-nu)
  (ks:u2=z2 (u1*u1) D_sc)
  (kr:u3=z2 (u2*u1) D_sc)
  (kq:u4=z2 (u3*u1) D_sc)
  (kp:u5=z2 (u4*u1) D_sc)
  (ko:u6=z2 (u5*u1) D_sc)
  (kv:t6=z2 (10*u6*D_sc) nu) :
  -log ((nu:R)/dR) ≤
   (z2 (B*(60*u1+30*u2+20*u3+15*u4+12*u5+t6)) (60*D_sc):R)/(B:R):=by
 have h0:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 have h8:0<D_sc:=by unfold D_sc;norm_num
 have bc:(0:R)<(B:R):=by exact_mod_cast hB
 have hd:(0:R)<(nu:R):=by exact_mod_cast k7
 set u:R:=((D_sc-nu:ℕ):R)/dR;have h9:1-u=(nu:R)/dR:=by
  dsimp only[u];rw[Qj n8.le];field_simp[h0.ne'];ring
 have p7:0≤ u:=by positivity
 have fe:u<1:=by
  have:(0:R)<(nu:R)/dR:=Zm hd h0
  linarith
 have he:=sA p7 fe;rw[h9] at he;have h1:u≤(u1:R)/dR:=by rw[fd]
 have h7:∀ (a b k:ℕ),b=z2 (a*u1) D_sc→ u^k≤(a:R)/dR →
   u^(k+1)≤(b:R)/dR:=by
  intro a b k hb ha;rw[hb]
  calc u^(k+1)=u^k*u:=by rw[pow_succ]
    _≤((a:R)/dR)*u:=Qc ha p7
    _=((a*u1:ℕ):R)/dR/dR:=by rw[Nat.cast_mul,fd];dsimp only[u];ring
    _≤(z2 (a*u1) D_sc:R)/dR :=
        Qb (z8 h8) h0.le
 have h2:u^2≤(u2:R)/dR:=by simpa [pow_one] using h7 u1 u2 1 ks (by simpa using h1)
 have h3:u^3≤(u3:R)/dR:=h7 u2 u3 2 kr h2;have h4:u^4≤(u4:R)/dR:=h7 u3 u4 3 kq h3;have h5:u^5≤(u5:R)/dR:=h7 u4 u5 4 kp h4;have h6:u^6≤(u6:R)/dR:=h7 u5 u6 5 ko h5;have zp:u^6/(6*((nu:R)/dR))≤(t6:R)/(60*dR):=by
  have hc:((10*u6*D_sc:ℕ):R)/(nu:R)≤(t6:R):=by rw[kv];exact z8 k7
  calc u^6/(6*((nu:R)/dR))
      ≤ ((u6:R)/dR)/(6*((nu:R)/dR)) :=
        Qb h6 (by positivity)
    _=(((10*u6*D_sc:ℕ):R)/(nu:R))/(60*dR):=by
        push_cast;field_simp[h0.ne',hd.ne'];ring
    _≤(t6:R)/(60*dR):=Qb hc (by positivity)
 have hf:u+u^2/2+u^3/3+u^4/4+u^5/5+u^6/(6*((nu:R)/dR)) ≤
   ((60*u1+30*u2+20*u3+15*u4+12*u5+t6:ℕ):R)/(60*dR):=by
  push_cast;have a5:(60*(u1:R)+30*(u2:R)+20*(u3:R)+15*(u4:R)+12*(u5:R)+(t6:R))/(60*dR) =
    (u1:R)/dR+((u2:R)/dR)/2+((u3:R)/dR)/3 +
    ((u4:R)/dR)/4+((u5:R)/dR)/5+(t6:R)/(60*dR):=by
   field_simp[h0.ne'];ring
  rw[a5];linarith
 calc -log ((nu:R)/dR)
     ≤ u+u^2/2+u^3/3+u^4/4+u^5/5+u^6/(6*((nu:R)/dR)):=he
   _≤((60*u1+30*u2+20*u3+15*u4+12*u5+t6:ℕ):R)/(60*dR):=hf
   _=((B*(60*u1+30*u2+20*u3+15*u4+12*u5+t6):ℕ):R)/((60*D_sc:ℕ):R)/(B:R):=by
       rw[Nat.cast_mul,Nat.cast_mul,Nat.cast_ofNat];field_simp[bc.ne',h0.ne']
   _≤(z2 (B*(60*u1+30*u2+20*u3+15*u4+12*u5+t6)) (60*D_sc):R)/(B:R) :=
       Qb (z8 (Qz (by norm_num) h8)) bc.le
lemma uD {nu B:ℕ} (k7:0< nu) (n8:nu<D_sc) (hB:0<B) :
  -log ((nu:R)/dR)≤(tZ nu B:R)/(B:R):=by
 have h0 : ¬ (nu≥D_sc):=by omega
 have h1:(nu == 0)=false:=by simp[k7.ne']
 unfold tZ;rw[if_neg h0,h1,if_neg (by decide : ¬ (false=true))]
 exact sO k7 n8 hB rfl rfl rfl rfl rfl rfl rfl
lemma vV {u:ℕ} (hu:u=2∨u=3∨u=4) :
  exp (u:R)-1≤(wY u:R)/(SQ_sc:R):=by
 have m7:exp 1≤2.7182818286:=XV.le;have h0:∀ n:ℕ,exp (n:R)=(exp 1)^n:=fun n=>by
  rw[<-Xr,mul_one]
 rcases hu with rfl | rfl | rfl
 ·rw[h0 2]
  have:(exp 1)^2≤(2.7182818286:R)^2:=pow_le_pow_left₀ (QG 1).le m7 2
  unfold wY SQ_sc;norm_num at this ⊢;linarith
 ·rw[h0 3]
  have:(exp 1)^3≤(2.7182818286:R)^3:=pow_le_pow_left₀ (QG 1).le m7 3
  unfold wY SQ_sc;norm_num at this ⊢;linarith
 ·rw[h0 4]
  have:(exp 1)^4≤(2.7182818286:R)^4:=pow_le_pow_left₀ (QG 1).le m7 4
  unfold wY SQ_sc;norm_num at this ⊢;linarith
lemma sE (z:ℕ) :
  (zY z:R)/(Z_sc:R)≤ exp ((z:R)/(Z_sc:R)):=by
 set x:R:=(z:R)/(Z_sc:R);have h0:(0:R)<(Z_sc:R):=by unfold Z_sc;norm_num
 have i6:0≤ x:=by positivity
 suffices m3:∀ (fuel k tk sm:ℕ),
   (tk:R)/(Z_sc:R)≤ x^(k-1)/((k-1).factorial:R) →
   (sm:R)/(Z_sc:R)≤∑ j∈range k,x^j/(j.factorial:R) →
   1≤ k →
   ((zY.go z fuel k tk sm:ℕ):R)/(Z_sc:R) ≤
    ∑ j∈range (k+fuel),x^j/(j.factorial:R) by
  have h1:=m3 16 1 Z_sc Z_sc (by simp[h0.ne']) (by simp[h0.ne']) (Qp 1)
  exact h1.trans (Real.sum_le_exp_of_nonneg i6 17)
 intro fuel
 induction fuel with
 | zero =>
  intro k tk sm _ b9 _
  simpa [zY.go] using b9
 | succ fuel ih =>
  intro k tk sm kt b9 m6;simp only[zY.go];have h2:(0:R)<(k:R):=by exact_mod_cast m6
  have qw   : ((tk*z/(k*Z_sc):ℕ):R)/(Z_sc:R)≤ x^k/(k.factorial:R):=by
   have uy:(k.factorial:R)=(k:R)*((k-1).factorial:R):=by
    cases k with
    | zero=>omega
    | succ m=>simp[Nat.factorial_succ]
   have h4:k-1+1=k:=by omega
   calc ((tk*z/(k*Z_sc):ℕ):R)/(Z_sc:R)
       ≤ ((tk*z:ℕ):R)/((k*Z_sc:ℕ):R)/(Z_sc:R) :=
         Qb (zJ _ _) h0.le
     _=((tk:R)/(Z_sc:R))*x/(k:R):=by
         rw[Nat.cast_mul,Nat.cast_mul];dsimp only[x];field_simp[h0.ne',h2.ne']
     _≤(x^(k-1)/((k-1).factorial:R))*x/(k:R) :=
         Qb (Qc kt i6) h2.le
     _=x^(k-1+1)/((k:R)*((k-1).factorial:R)):=by rw[pow_succ];ring
     _=x^k/(k.factorial:R):=by rw[h4,uy]
  have qy : ((sm+tk*z/(k*Z_sc):ℕ):R)/(Z_sc:R) ≤
    ∑ j∈range (k+1),x^j/(j.factorial:R):=by
   rw[Nat.cast_add,add_div,Finset.sum_range_succ];linarith
  have h3:=ih (k+1) (tk*z/(k*Z_sc)) (sm+tk*z/(k*Z_sc))
   (by simpa using qw) qy (by omega)
  have h5:k+1+fuel=k+(fuel+1):=by omega
  rwa [h5] at h3
lemma vU (z:ℕ) :
  exp (-((z:R)/(Z_sc:R)))≤(Z_sc:R)/(zY z:R):=by
 have h1:(0:R)<(Z_sc:R):=by unfold Z_sc;norm_num
 have h3:1≤ zY z:=by
  have h0:∀ fuel k tk sm,sm≤ zY.go z fuel k tk sm:=by
   intro fuel;induction fuel with
   | zero=>intro k tk sm;simp[zY.go]
   | succ fuel ih=>intro k tk sm;exact Zg (Xs sm _) (ih _ _ _)
  exact Zg (by unfold Z_sc;norm_num) (h0 16 1 Z_sc Z_sc)
 have h2:(0:R)<(zY z:R):=by exact_mod_cast h3
 have c0:=sE z;rw[ZA,inv_eq_one_div];rw[div_le_div_iff₀ (QG _) h2,one_mul];rw[div_le_iff₀ h1] at c0;linarith
lemma wB {n:ℕ} (hn:n≤113) :
  wH.contains n=true↔ n.Prime∧Odd n:=by
 revert n;decide
lemma yZ {n:ℕ} (g9:Odd n) (o7:3≤ n) (yr:n≤16000) :
  x3 n=true↔ n.Prime:=by
 unfold x3
 by_cases h5:n≤113
 ·rw[Qf h5,wB h5]
  exact ⟨λ h↦ h.1,λ h↦ ⟨h,g9⟩⟩
 ·rw[Qe h5]
  rw[List.all_eq_true];constructor
  ·intro d4
   by_contra c8;have hp:n.minFac.Prime:=Nat.minFac_prime (by omega)
   have h1:n.minFac ∣ n:=Nat.minFac_dvd n;have b3:n.minFac^2≤ n:=Nat.minFac_sq_le_self (by omega) c8
   have h3:n.minFac<127:=by
    by_contra b4;push Not at b4;nlinarith
   have h0:Odd n.minFac:=by
    rcases g9 with ⟨k,hk⟩;rcases Nat.even_or_odd n.minFac with ⟨m,hm⟩ | ho
    ·exfalso
     have yf:2 ∣ n:=Zs ⟨m,by omega⟩ h1
     omega
    ·exact ho
   have h4:n.minFac≤113:=by
    by_contra k6;push Not at k6;have h8:∀ m∈Finset.Ioo 113 127,m % 2=1→ ¬ m.Prime:=by decide
    have h7:n.minFac % 2=1:=by rcases h0 with ⟨k,hk⟩;omega
    exact h8 n.minFac (Finset.mem_Ioo.2 ⟨k6,h3⟩) h7 hp
   have h9:n.minFac∈wH:=by
    have:=(wB h4).2 ⟨hp,h0⟩
    simpa [XK] using this
   have a6:=d4 n.minFac h9;simp only[bne_iff_ne,ne_eq] at a6;exact a6 (Nat.mod_eq_zero_of_dvd h1)
  ·intro c8 q hq
   have h2:wH.contains q=true:=by simpa [XK] using hq
   have h6:q≤113:=by
    have:∀ x∈wH,x≤113:=by decide
    exact this q hq
   have g2:q.Prime:=((wB h6).1 h2).1;simp only[bne_iff_ne,ne_eq];intro gs;have h1:q ∣ n:=Nat.dvd_of_mod_eq_zero gs;have a5:=(QH g2 c8).1 h1;omega
lemma wP {lo hi:ℕ} (im:2≤ lo) (io:hi≤16000) :
  (zL lo hi).Nodup ∧
   ∀ p:ℕ,p∈zL lo hi↔ p.Prime∧lo< p∧p≤ hi:=by
 unfold zL;dsimp only;set h0:=if hi % 2 == 1 then hi else hi-1;set h8:=if h0>lo then (h0-lo+1)/2 else 0;have h7:hi≥1→ Odd h0:=by
  intro h1;dsimp only[h0]
  by_cases hf:hi % 2=1
  ·rw[Qf (by simp[hf])];exact ⟨hi/2,by omega⟩
  ·rw[Qe (by simp[hf])];exact ⟨(hi-1)/2,by omega⟩
 have h5:h0≤ hi:=by dsimp only[h0];split_ifs <;> omega
 have m3:∀  (fuel n:ℕ) (acc:List ℕ),
   (∀ x∈acc,n< x)→ acc.Nodup→ (∀ x,x∈acc→ x.Prime∧lo< x∧x≤ hi) →
   (fuel>0→ Odd n∧n≤ hi) →
   (zL.go lo fuel n acc).Nodup ∧
    ∀ p,p∈zL.go lo fuel n acc ↔
     p∈acc∨(p.Prime∧lo< p∧p≤ n∧n-2*fuel< p):=by
  intro fuel
  induction fuel with
  | zero =>
   intro n acc _ f8 _ _;refine ⟨f8,λ p↦ ?_⟩;simp only[zL.go,mul_zero,Nat.sub_zero];constructor
   ·intro hp;exact Or.inl hp
   ·rintro (hp | ⟨_,_,h1,h2⟩);exact hp;omega
  | succ fuel ih =>
   intro n acc cr f8 fx ml;obtain ⟨fm,ii⟩:=ml (Nat.succ_pos fuel);simp only[zL.go]
   by_cases hd:n≤ lo
   ·rw[Qf hd]
    refine ⟨f8,λ p↦ ?_⟩;constructor
    ·intro hp;exact Or.inl hp
    ·rintro (hp | ⟨_,h1,h2,_⟩);exact hp;omega
   ·rw[Qe     hd]
    have o7:3≤ n:=by omega
    have he:n≤16000:=ii.trans io;have h6:fuel>0→ Odd (n-2)∧n-2≤ hi:=by
     intro _;rcases fm with ⟨k,hk⟩;exact ⟨⟨k-1,by omega⟩,by omega⟩
    by_cases g6:x3 n=true
    ·rw[Qf g6]
     have c8:n.Prime:=(yZ fm o7 he).1 g6;have h9:n ∉ acc:=fun h=>by have:=cr n h;omega
     have b6:=ih (n-2) (n :: acc)
      (λ x hx↦ by
       rcases List.mem_cons.1 hx with rfl | hx
       ·omega
       ·have:=cr x hx;omega)
      (Zf.2 ⟨h9,f8⟩)
      (λ x hx↦ by
       rcases List.mem_cons.1 hx with rfl | hx
       ·exact ⟨c8,by omega,ii⟩
       ·exact fx x hx)
      h6
     refine ⟨b6.1,λ p↦ ?_⟩;rw[b6.2,List.mem_cons];constructor
     ·rintro ((rfl | hp) | ⟨n0,h1,h2,h3⟩)
      ·right;exact ⟨c8,by omega,Qp p,by omega⟩
      ·left;exact hp
      ·right;exact ⟨n0,h1,by omega,by omega⟩
     ·rintro (hp | ⟨n0,h1,h2,h3⟩)
      ·left;right;exact hp
      ·by_cases ed:p=n
       ·left;left;exact ed
       ·have h4:Odd p:=n0.odd_of_ne_two (by omega)
        rcases h4 with ⟨a,ha⟩;rcases fm with ⟨b,hb⟩;right;exact ⟨n0,h1,by omega,by omega⟩
    ·rw[Qe g6]
     have c8 : ¬ n.Prime:=fun h=>g6 ((yZ fm o7 he).2 h);have b6:=ih (n-2) acc
      (λ x hx↦ by have:=cr x hx;omega) f8 fx h6
     refine ⟨b6.1,λ p↦ ?_⟩;rw[b6.2];constructor
     ·rintro (hp | ⟨n0,h1,h2,h3⟩)
      ·left;exact hp
      ·right;exact ⟨n0,h1,by omega,by omega⟩
     ·rintro (hp | ⟨n0,h1,h2,h3⟩)
      ·left;exact hp
      ·have ed:p≠n:=fun a5=>c8 (a5 ▸ n0)
       have h4:Odd p:=n0.odd_of_ne_two (by omega)
       rcases h4 with ⟨a,ha⟩;rcases fm with ⟨b,hb⟩;right;exact ⟨n0,h1,by omega,by omega⟩
 have hc:=m3 h8 h0 [] (by simp) List.nodup_nil (by simp) (by
  intro n7;have h1:1≤ hi:=by
   dsimp only[h8,h0] at n7;split_ifs at n7 <;> omega
  exact ⟨h7 h1,h5⟩)
 refine ⟨hc.1,λ p↦ ?_⟩;rw[hc.2];simp only[List.not_mem_nil,false_or];constructor
 ·rintro ⟨n0,h1,h2,_⟩;exact ⟨n0,h1,h2.trans h5⟩
 ·rintro ⟨n0,h1,h2⟩
  have h4:Odd p:=n0.odd_of_ne_two (by omega)
  have ty:p≤ h0:=by
   dsimp only[h0];by_cases hm:hi % 2=1
   ·rw[Qf (by simp[hm])];exact h2
   ·rw[Qe (by simp[hm])];rcases h4 with ⟨a,ha⟩;omega
  have ec:h0-2*h8< p:=by
   dsimp only[h8];split_ifs <;> omega
  exact ⟨n0,h1,ty,ec⟩
lemma v4 {lo hi:ℕ} (im:2≤ lo) (io:hi≤16000) :
  (zL lo hi).toFinset=z0 lo hi:=by
 ext p;rw[List.mem_toFinset,(wP im io).2];simp only[z0,mem_filter,mem_Ioc]
 tauto
lemma vR (D:ℕ) :
  ∑ p∈z0 16000 D,(1:R)/((p:R)^2)≤(v7:R)/sR:=by
 set R210:=(range 210).filter (λ r↦ Nat.Coprime r 210);have h7:R210.card=48:=by decide
 have he:z0 16000 D ⊆
   R210.biUnion (λ r↦ (Ioc 16000 D).filter (λ n↦ n % 210=r)):=by
  intro p hp;simp only[z0,mem_filter,mem_Ioc] at hp;have hg:Nat.Coprime p 210:=by
   refine XS λ q hq g2 or↦ ?_;have a5:=(QH hq hp.2).1 g2;have c0:q≤210:=Zt (by norm_num) or
   omega
  have h6:Nat.Coprime (p % 210) 210:=by
   rw[Nat.Coprime,<-Nat.gcd_rec];exact hg.symm
  exact Finset.mem_biUnion.2 ⟨p % 210,mem_filter.2 ⟨mem_range.2 (Xa p (by norm_num)),h6⟩,
   mem_filter.2 ⟨mem_Ioc.2 hp.1,rfl⟩⟩
 have h0:∀ r∈R210,
   ∑ n∈(Ioc 16000 D).filter (λ n↦ n % 210=r),(1:R)/((n:R)^2) ≤
    1/((16000:R)^2)+(1/(210:R))/(16000:R):=by
  intro r hr;have xf:r<210:=mem_range.1 (mem_filter.1 hr).1;set k0:ℕ:=(16000-r)/210+1;have h4:16000<210*k0+r:=by
   dsimp only[k0]
   have:=QW (16000-r) 210
   have gs:=Xa (16000-r) (by norm_num:0<210)
   omega
  set m:ℕ:=D/210+1-k0;have h5:(Ioc 16000 D).filter (λ n↦ n % 210=r) ⊆
    (range m).image (λ j↦ 210*(k0+j)+r):=by
   intro n hn;simp only[mem_filter,mem_Ioc,mem_image,mem_range] at hn ⊢;have hd:210*(n/210)+r=n:=by
    have:=QW n 210;omega
   have vb:k0≤ n/210:=by
    dsimp only[k0];have h1:16000-r<210*(n/210):=by omega
    have h2:(16000-r)/210< n/210:=XN (by omega)
    omega
   refine ⟨n/210-k0,?_,?_⟩
   ·have c0:n/210≤D/210:=Xi hn.1.2
    dsimp only[m];omega
   ·have:k0+(n/210-k0)=n/210:=by omega
    rw[this,hd]
  have h8:∀ (t:ℕ) (a:ℕ),16000< a →
    ∑ j∈range t,(1:R)/(((a+210*j:ℕ):R)^2) ≤
     1/((a:R)^2)+(1/(210:R))*(1/(a:R)-1/((a+210*(t-1):ℕ):R)):=by
   intro t a ha;have qk:(16000:R)<(a:R):=by exact_mod_cast ha
   have dc:(0:R)<(a:R):=by linarith
   induction t with
   | zero=>simp
   | succ t ih =>
    rw[Finset.sum_range_succ]
    cases t with
    | zero =>
     simp only[Finset.range_zero,sum_empty,zero_add,mul_zero,add_zero,Nat.sub_self,sub_self,mul_zero,add_zero];exact Qp _
    | succ t' =>
     have hb:t'+1-1=t':=by omega
     have h9:t'+1+1-1=t'+1:=by omega
     rw[hb] at ih;rw[h9];set x:R:=((a+210*t' : ℕ):R);set y:R:=((a+210*(t'+1):ℕ):R);have i6:0< x:=by dsimp only[x];positivity
     have ez:0< y:=by dsimp only[y];positivity
     have zl:y=x+210:=by dsimp only[x,y];push_cast;ring
     have eq:1/y^2≤(1/(210:R))*(1/x-1/y):=by
      have h1:1/y^2≤1/(x*y):=by
       rw[sq];exact QD (ZE i6 ez) (by nlinarith)
      have h2:1/(x*y)=(1/(210:R))*(1/x-1/y):=by
       field_simp[i6.ne',ez.ne'];linarith
      linarith
     linarith
  have hf:∑ n∈(range m).image (λ j↦ 210*(k0+j)+r),(1:R)/((n:R)^2) =
    ∑ j∈range m,(1:R)/(((210*k0+r+210*j:ℕ):R)^2):=by
   rw[sum_image]
   ·refine Qs rfl λ j _↦ ?_
    have a5:210*(k0+j)+r=210*k0+r+210*j:=by ring
    rw[a5]
   ·intro j1 _ j2 _ a5
    have:210*k0+210*j1+r=210*k0+210*j2+r:=by linarith
    omega
  have ms:∑ n∈(Ioc 16000 D).filter (λ n↦ n % 210=r),(1:R)/((n:R)^2) ≤
    ∑ j∈range m,(1:R)/(((210*k0+r+210*j:ℕ):R)^2):=by
   rw[<-hf];exact Qo h5 (λ _ _ _↦ by positivity)
  have ht:=h8 m (210*k0+r) h4;have qk:(16000:R)<((210*k0+r:ℕ):R):=by exact_mod_cast h4
  have h1:1/(((210*k0+r:ℕ):R)^2)≤1/((16000:R)^2) :=
   QD (by norm_num) (by nlinarith)
  have h2:1/((210*k0+r:ℕ):R)≤1/(16000:R) :=
   QD (by norm_num) qk.le
  have h3:(0:R)≤1/(((210*k0+r+210*(m-1):ℕ):R)):=by positivity
  linarith
 calc ∑ p∈z0 16000 D,(1:R)/((p:R)^2)
     ≤ ∑ p∈R210.biUnion (λ r↦ (Ioc 16000 D).filter (λ n↦ n % 210=r)),
         (1:R)/((p:R)^2) :=
       Qo he (λ _ _ _↦ by positivity)
   _=∑ r∈R210,∑ n∈(Ioc 16000 D).filter (λ n↦ n % 210=r),(1:R)/((n:R)^2) :=
       Finset.sum_biUnion (λ r1 _ r2 _ a6↦ Qm.2 λ n h1 h2 ↦
         a6 (by simp only[mem_filter] at h1 h2;omega))
   _≤∑ _r∈R210,(1/((16000:R)^2)+(1/(210:R))/(16000:R)) :=
       QE h0
   _=(48:R)*(1/((16000:R)^2)+(1/(210:R))/(16000:R)):=by
       rw[sum_const,h7,nsmul_eq_mul];norm_num
   _=(8/35:R)/(16000:R)+(48:R)/((16000:R)^2):=by ring
   _≤(v7:R)/sR:=by
       unfold v7;rw[Nat.cast_add,add_div];have h1:(8/35:R)/(16000:R)≤(z2 (8*S_sc) (35*16000):R)/sR:=by
         have hS:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
         have hc:=z8 (a:=8*S_sc) (b:=35*16000) (by norm_num)
         rw[le_div_iff₀ hS]
         calc (8/35:R)/16000*sR
             = ((8*S_sc:ℕ):R)/((35*16000:ℕ):R):=by push_cast;ring
           _≤(z2 (8*S_sc) (35*16000):R):=hc
       have h2:(48:R)/((16000:R)^2)≤(z2 (48*S_sc) (16000*16000):R)/sR:=by
         have hS:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
         have hc:=z8 (a:=48*S_sc) (b:=16000*16000) (by norm_num)
         rw[le_div_iff₀ hS]
         calc (48:R)/(16000:R)^2*sR
             = ((48*S_sc:ℕ):R)/((16000*16000:ℕ):R):=by push_cast;ring
           _≤(z2 (48*S_sc) (16000*16000):R):=hc
       linarith
lemma wN {ps:List ℕ} (f8:ps.Nodup) (n7:∀ p∈ps,0< p) :
  ∑ p∈ps.toFinset,(1:R)/((p:R)^2)≤(zB ps:R)/sR:=by
 have hS:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 suffices h:∀ (l:List ℕ) (acc:ℕ),l.Nodup→ (∀ p∈l,0< p) →
   (acc:R)/sR+∑ p∈l.toFinset,(1:R)/((p:R)^2) ≤
    ((l.foldl (λ a p↦ a+z2 S_sc (p*p)) acc:ℕ):R)/sR by
  simpa [zB] using h ps 0 f8 n7
 intro l
 induction l with
 | nil=>intro acc _ _;simp
 | cons x xs ih =>
  intro acc k8 bw;rw[Zf] at k8;have h2:0< x:=bw x (by simp)
  have h3:∀ p∈xs,0< p:=fun p hp=>bw p (by simp[hp])
  have h0:x ∉ xs.toFinset:=by simpa [List.mem_toFinset] using k8.1
  have h1:(1:R)/((x:R)^2)≤(z2 S_sc (x*x):R)/sR:=by
   have hc:=z8 (a:=S_sc) (b:=x*x) (Qz h2 h2);rw[le_div_iff₀ hS];have kk:(0:R)<(x:R):=by exact_mod_cast h2
   calc (1:R)/((x:R)^2)*sR
       = sR/((x*x:ℕ):R):=by push_cast;field_simp[kk.ne']
     _≤(z2 S_sc (x*x):R):=hc
  have h4:=ih (acc+z2 S_sc (x*x)) k8.2 h3;simp only[QQ,List.toFinset_cons,QB h0];rw[Nat.cast_add,add_div] at h4;linarith
lemma t9 {ps:List ℕ} (f8:ps.Nodup) (n7:∀ p∈ps,0< p) :
  ∑ p∈ps.toFinset,(1:R)/((p:R)^3)≤(w8 ps:R)/sR:=by
 have hS:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 suffices h:∀ (l:List ℕ) (acc:ℕ),l.Nodup→ (∀ p∈l,0< p) →
   (acc:R)/sR+∑ p∈l.toFinset,(1:R)/((p:R)^3) ≤
    ((l.foldl (λ a p↦ a+z2 S_sc (p*p*p)) acc:ℕ):R)/sR by
  simpa [w8] using h ps 0 f8 n7
 intro l
 induction l with
 | nil=>intro acc _ _;simp
 | cons x xs ih =>
  intro acc k8 bw;rw[Zf] at k8;have h0:0< x:=bw x (by simp)
  have h3:∀ p∈xs,0< p:=fun p hp=>bw p (by simp[hp])
  have h2:x ∉ xs.toFinset:=by simpa [List.mem_toFinset] using k8.1
  have h1:(1:R)/((x:R)^3)≤(z2 S_sc (x*x*x):R)/sR:=by
   have hc:=z8 (a:=S_sc) (b:=x*x*x) (Qz (Qz h0 h0) h0);rw[le_div_iff₀ hS];have kk:(0:R)<(x:R):=by exact_mod_cast h0
   calc (1:R)/((x:R)^3)*sR
       = sR/((x*x*x:ℕ):R):=by push_cast;field_simp[kk.ne']
     _≤(z2 S_sc (x*x*x):R):=hc
  have h4:=ih (acc+z2 S_sc (x*x*x)) k8.2 h3;simp only[QQ,List.toFinset_cons,QB h2];rw[Nat.cast_add,add_div] at h4;linarith
lemma xK {n L B:ℕ} (g9:Odd n) (o7:3≤ n) (oa:Even L) :
  (n.Prime→ L< n→ n≤B →
   z0 (max L (n-1)) B=insert n (z0 (max L (n+1)) B) ∧
    n ∉ z0 (max L (n+1)) B) ∧
  ((¬ n.Prime∨n≤L∨B< n) →
   z0 (max L (n-1)) B=z0 (max L (n+1)) B):=by
 have h0 : ¬ (n+1).Prime:=by
  intro hp;rcases g9 with ⟨k,rfl⟩;have h2:2 ∣ 2*k+1+1:=⟨k+1,by omega⟩
  have a5:=(QH Nat.prime_two hp).1 h2;omega
 constructor
 ·intro c8 hLn up
  have h4:max L (n-1)=n-1:=Xq (by omega)
  have h3:max L (n+1)=n+1:=Xq (by omega)
  rw[h4,h3];refine ⟨?_,?_⟩
  ·ext p
   simp only[z0,mem_filter,mem_Ioc,mem_insert];constructor
   ·rintro ⟨⟨h1,h2⟩,hp⟩
    by_cases ed:p=n
    ·left;exact ed
    ·right
     have h5:p≠n+1:=fun a5=>h0 (a5 ▸ hp);exact ⟨⟨by omega,h2⟩,hp⟩
   ·rintro (rfl | ⟨⟨h1,h2⟩,hp⟩)
    ·exact ⟨⟨by omega,up⟩,c8⟩
    ·exact ⟨⟨by omega,h2⟩,hp⟩
  ·simp only[z0,mem_filter,mem_Ioc];omega
 ·intro ch
  ext p;simp only[z0,mem_filter,mem_Ioc];rcases oa with ⟨m,rfl⟩;rcases g9 with ⟨k,rfl⟩;constructor
  ·rintro ⟨⟨h1,h2⟩,hp⟩
   refine ⟨⟨?_,h2⟩,hp⟩
   by_cases ed:p=2*k+1
   ·subst ed
    rcases ch with c8 | c0 | k6
    ·exact False.elim (c8 hp)
    ·omega
    ·omega
   ·have h5:p≠2*k+1+1:=fun a5=>h0 (a5 ▸ hp)
    omega
  ·rintro ⟨⟨h1,h2⟩,hp⟩
   exact ⟨⟨by omega,h2⟩,hp⟩
lemma xO (D:ℕ) :
  let cp:=y3
  ∑ p∈z0 2200 D,(1:R)/((p:R)^2)≤(cp.1:R)/sR ∧
  ∑ p∈z0 3500 D,(1:R)/((p:R)^2)≤(cp.2.1:R)/sR ∧
  ∑ p∈z0 5500 D,(1:R)/((p:R)^2)≤(cp.2.2.1:R)/sR ∧
  ∑ p∈z0 9000 D,(1:R)/((p:R)^2)≤(cp.2.2.2.1:R)/sR ∧
  ∑ p∈z0 16000 D,(1:R)/((p:R)^2)≤(cp.2.2.2.2.1:R)/sR ∧
  ∑ p∈z0 2200 3500,(1:R)/(p:R)≤(cp.2.2.2.2.2.1:R)/(SQ_sc:R) ∧
  ∑ p∈z0 2200 5500,(1:R)/(p:R)≤(cp.2.2.2.2.2.2.1:R)/(SQ_sc:R) ∧
  ∑ p∈z0 2200 9000,(1:R)/(p:R)≤(cp.2.2.2.2.2.2.2.1:R)/(SQ_sc:R) ∧
  ∑ p∈z0 2200 16000,(1:R)/(p:R)≤(cp.2.2.2.2.2.2.2.2:R)/(SQ_sc:R):=by
 have hS:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have o3:(0:R)<(SQ_sc:R):=by unfold SQ_sc;norm_num
 have m3:∀  (fuel n a1 a2 a3 a4 p1 p2 p3 p4:ℕ),
   Odd n→ 2201≤ n→ n+2*fuel=16001 →
   ∀ r,r=y3.go fuel n a1 a2 a3 a4 p1 p2 p3 p4 →
   r.2.2.2.2.1=v7 ∧
   ∃ A1 A2 A3 A4 P1 P2 P3 P4:ℕ,
    r.2.2.2.1=v7+A4 ∧
    r.2.2.1=v7+A4+A3 ∧
    r.2.1=v7+A4+A3+A2 ∧
    r.1=v7+A4+A3+A2+A1 ∧
    r.2.2.2.2.2.1=P1 ∧
    r.2.2.2.2.2.2.1=P1+P2 ∧
    r.2.2.2.2.2.2.2.1=P1+P2+P3 ∧
    r.2.2.2.2.2.2.2.2=P1+P2+P3+P4 ∧
    (a1:R)/sR+∑ p∈z0 (max 2200 (n-1)) 3500,(1:R)/((p:R)^2)≤(A1:R)/sR ∧
    (a2:R)/sR+∑ p∈z0 (max 3500 (n-1)) 5500,(1:R)/((p:R)^2)≤(A2:R)/sR ∧
    (a3:R)/sR+∑ p∈z0 (max 5500 (n-1)) 9000,(1:R)/((p:R)^2)≤(A3:R)/sR ∧
    (a4:R)/sR+∑ p∈z0 (max 9000 (n-1)) 16000,(1:R)/((p:R)^2)≤(A4:R)/sR ∧
    (p1:R)/(SQ_sc:R)+∑ p∈z0 (max 2200 (n-1)) 3500,(1:R)/(p:R)≤(P1:R)/(SQ_sc:R) ∧
    (p2:R)/(SQ_sc:R)+∑ p∈z0 (max 3500 (n-1)) 5500,(1:R)/(p:R)≤(P2:R)/(SQ_sc:R) ∧
    (p3:R)/(SQ_sc:R)+∑ p∈z0 (max 5500 (n-1)) 9000,(1:R)/(p:R)≤(P3:R)/(SQ_sc:R) ∧
    (p4:R)/(SQ_sc:R)+∑ p∈z0 (max 9000 (n-1)) 16000,(1:R)/(p:R)≤(P4:R)/(SQ_sc:R):=by
  intro fuel
  induction fuel with
  | zero =>
   intro n a1 a2 a3 a4 p1 p2 p3 p4 _ _ n6 r hr;subst hr;have hn:n=16001:=by omega
   subst hn;have he:∀ B:ℕ,B≤16000→ z0 16000 B=∅:=by
    intro B hB;ext p;simp[z0];omega
   refine ⟨rfl,a1,a2,a3,a4,p1,p2,p3,p4,rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,?_,?_,?_,?_,?_,?_,?_,?_⟩ <;>
    simp[he 3500 (by norm_num),he 5500 (by norm_num),he 9000 (by norm_num),he 16000 (by norm_num)]
  | succ fuel ih =>
   intro n a1 a2 a3 a4 p1 p2 p3 p4 g9 yq n6 r hr;subst hr;have o7:3≤ n:=by omega
   have hd:n≤16000:=by omega
   have h8:Odd (n+2):=by rcases g9 with ⟨k,rfl⟩;exact ⟨k+1,by omega⟩
   have h7:n+2+2*fuel=16001:=by omega
   have h6:=xK (L:=2200) (B:=3500) g9 o7 ⟨1100,rfl⟩;have h5:=xK (L:=3500) (B:=5500) g9 o7 ⟨1750,rfl⟩;have h4:=xK (L:=5500) (B:=9000) g9 o7 ⟨2750,rfl⟩;have h3:=xK (L:=9000) (B:=16000) g9 o7 ⟨4500,rfl⟩;have h2:n+2-1=n+1:=by omega
   simp only[y3.go]
   by_cases g6:x3 n=true
   ·rw[Qf     g6]
    have c8:n.Prime:=(yZ g9 o7 hd).1 g6;have fn:(0:R)<(n:R):=by positivity
    have b3:(1:R)/((n:R)^2)≤(z2 S_sc (n*n):R)/sR:=by
     have hc:=z8 (a:=S_sc) (b:=n*n) (by positivity)
     rw[le_div_iff₀ hS]
     calc (1:R)/((n:R)^2)*sR
         = sR/((n*n:ℕ):R):=by push_cast;field_simp[fn.ne']
       _≤(z2 S_sc (n*n):R):=hc
    have f3:(1:R)/(n:R)≤(z2 SQ_sc n:R)/(SQ_sc:R):=by
     have hc:=z8 (a:=SQ_sc) (b:=n) (by omega)
     rw[le_div_iff₀ o3]
     calc (1:R)/(n:R)*(SQ_sc:R)=(SQ_sc:R)/(n:R):=by ring
       _≤(z2 SQ_sc n:R):=hc
    by_cases of:n≤3500
    ·rw[Qf of]
     have b6:=ih (n+2) (a1+z2 S_sc (n*n)) a2 a3 a4 (p1+z2 SQ_sc n) p2 p3 p4 h8 (by omega) h7 _ rfl
     rcases b6 with ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,
      i1,i2,i3,i4,j1,j2,j3,j4⟩
     rw[h2] at i1 i2 i3 i4 j1 j2 j3 j4;have b8:=h6.1 c8 (by omega) of
     refine ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,?_,?_,?_,?_,?_,?_,?_,?_⟩
     ·rw[b8.1,QB b8.2];rw[Nat.cast_add,add_div] at i1;linarith
     ·rw[h5.2 (Or.inr (Or.inl (by omega)))];exact i2
     ·rw[h4.2 (Or.inr (Or.inl (by omega)))];exact i3
     ·rw[h3.2 (Or.inr (Or.inl (by omega)))];exact i4
     ·rw[b8.1,QB b8.2];rw[Nat.cast_add,add_div] at j1;linarith
     ·rw[h5.2 (Or.inr (Or.inl (by omega)))];exact j2
     ·rw[h4.2 (Or.inr (Or.inl (by omega)))];exact j3
     ·rw[h3.2 (Or.inr (Or.inl (by omega)))];exact j4
    ·rw[Qe of]
     by_cases oe:n≤5500
     ·rw[Qf oe]
      have b6:=ih (n+2) a1 (a2+z2 S_sc (n*n)) a3 a4 p1 (p2+z2 SQ_sc n) p3 p4 h8 (by omega) h7 _ rfl
      rcases b6 with ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,
       i1,i2,i3,i4,j1,j2,j3,j4⟩
      rw[h2] at i1 i2 i3 i4 j1 j2 j3 j4;have b7:=h5.1 c8 (by omega) oe
      refine ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,?_,?_,?_,?_,?_,?_,?_,?_⟩
      ·rw[h6.2 (Or.inr (Or.inr (by omega)))];exact i1
      ·rw[b7.1,QB b7.2];rw[Nat.cast_add,add_div] at i2;linarith
      ·rw[h4.2 (Or.inr (Or.inl (by omega)))];exact i3
      ·rw[h3.2 (Or.inr (Or.inl (by omega)))];exact i4
      ·rw[h6.2 (Or.inr (Or.inr (by omega)))];exact j1
      ·rw[b7.1,QB b7.2];rw[Nat.cast_add,add_div] at j2;linarith
      ·rw[h4.2 (Or.inr (Or.inl (by omega)))];exact j3
      ·rw[h3.2 (Or.inr (Or.inl (by omega)))];exact j4
     ·rw[Qe oe]
      by_cases od:n≤9000
      ·rw[Qf od]
       have b6:=ih (n+2) a1 a2 (a3+z2 S_sc (n*n)) a4 p1 p2 (p3+z2 SQ_sc n) p4 h8 (by omega) h7 _ rfl
       rcases b6 with ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,
        i1,i2,i3,i4,j1,j2,j3,j4⟩
       rw[h2] at i1 i2 i3 i4 j1 j2 j3 j4;have di:=h4.1 c8 (by omega) od
       refine ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,?_,?_,?_,?_,?_,?_,?_,?_⟩
       ·rw[h6.2 (Or.inr (Or.inr (by omega)))];exact i1
       ·rw[h5.2 (Or.inr (Or.inr (by omega)))];exact i2
       ·rw[di.1,QB di.2];rw[Nat.cast_add,add_div] at i3;linarith
       ·rw[h3.2 (Or.inr (Or.inl (by omega)))];exact i4
       ·rw[h6.2 (Or.inr (Or.inr (by omega)))];exact j1
       ·rw[h5.2 (Or.inr (Or.inr (by omega)))];exact j2
       ·rw[di.1,QB di.2];rw[Nat.cast_add,add_div] at j3;linarith
       ·rw[h3.2 (Or.inr (Or.inl (by omega)))];exact j4
      ·rw[Qe od]
       have b6:=ih (n+2) a1 a2 a3 (a4+z2 S_sc (n*n)) p1 p2 p3 (p4+z2 SQ_sc n) h8 (by omega) h7 _ rfl
       rcases b6 with ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,
        i1,i2,i3,i4,j1,j2,j3,j4⟩
       rw[h2] at i1 i2 i3 i4 j1 j2 j3 j4;have dh:=h3.1 c8 (by omega) hd
       refine ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,?_,?_,?_,?_,?_,?_,?_,?_⟩
       ·rw[h6.2 (Or.inr (Or.inr (by omega)))];exact i1
       ·rw[h5.2 (Or.inr (Or.inr (by omega)))];exact i2
       ·rw[h4.2 (Or.inr (Or.inr (by omega)))];exact i3
       ·rw[dh.1,QB dh.2];rw[Nat.cast_add,add_div] at i4;linarith
       ·rw[h6.2 (Or.inr (Or.inr (by omega)))];exact j1
       ·rw[h5.2 (Or.inr (Or.inr (by omega)))];exact j2
       ·rw[h4.2 (Or.inr (Or.inr (by omega)))];exact j3
       ·rw[dh.1,QB dh.2];rw[Nat.cast_add,add_div] at j4;linarith
   ·rw[Qe g6]
    have c8 : ¬ n.Prime:=fun h=>g6 ((yZ g9 o7 hd).2 h);have b6:=ih (n+2) a1 a2 a3 a4 p1 p2 p3 p4 h8 (by omega) h7 _ rfl
    rcases b6 with ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,
     i1,i2,i3,i4,j1,j2,j3,j4⟩
    rw[h2] at i1 i2 i3 i4 j1 j2 j3 j4;refine ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,?_,?_,?_,?_,?_,?_,?_,?_⟩
    ·rw[h6.2 (Or.inl c8)];exact i1
    ·rw[h5.2 (Or.inl c8)];exact i2
    ·rw[h4.2 (Or.inl c8)];exact i3
    ·rw[h3.2 (Or.inl c8)];exact i4
    ·rw[h6.2 (Or.inl c8)];exact j1
    ·rw[h5.2 (Or.inl c8)];exact j2
    ·rw[h4.2 (Or.inl c8)];exact j3
    ·rw[h3.2 (Or.inl c8)];exact j4
 dsimp only;generalize nj:y3=cp;have hg:cp=y3.go 6900 2201 0 0 0 0 0 0 0 0:=nj.symm;have h0:=m3 6900 2201 0 0 0 0 0 0 0 0 ⟨1100,rfl⟩ (Qp _) (by norm_num) cp hg
 rcases h0 with ⟨av,A1,A2,A3,A4,P1,P2,P3,P4,e1,e2,e3,e4,e5,e6,e7,e8,
  i1,i2,i3,i4,j1,j2,j3,j4⟩
 simp only[Nat.cast_zero,zero_div,zero_add] at i1 i2 i3 i4 j1 j2 j3 j4;have mq:max 2200 (2201-1)=2200:=by decide
 have uw:max 3500 (2201-1)=3500:=by decide
 have uv:max 5500 (2201-1)=5500:=by decide
 have uu:max 9000 (2201-1)=9000:=by decide
 rw[mq] at i1 j1;rw[uw] at i2 j2;rw[uv] at i3 j3;rw[uu] at i4 j4;have hb:∀ a b c:ℕ,a≤ b →
   z0 a c ⊆ z0 a b ∪ z0 b c:=by
  intro a b c g5 p hp;simp only[z0,mem_union,mem_filter,mem_Ioc] at hp ⊢
  by_cases tz:p≤ b
  ·left;exact ⟨⟨hp.1.1,tz⟩,hp.2⟩
  ·right;exact ⟨⟨by omega,hp.1.2⟩,hp.2⟩
 have h1:∀ (f:ℕ→ R) (a b c:ℕ),(∀ x,0≤ f x)→ a≤ b →
   ∑ p∈z0 a c,f p≤∑ p∈z0 a b,f p+∑ p∈z0 b c,f p:=by
  intro f a b c hf g5
  calc ∑ p∈z0 a c,f p
      ≤ ∑ p∈z0 a b ∪ z0 b c,f p :=
        Qo (hb a b c g5) (λ x _ _↦ hf x)
    _≤∑ p∈z0 a b,f p+∑ p∈z0 b c,f p:=by
        have hu:=Finset.sum_union_inter (s₁:=z0 a b) (s₂:=z0 b c) (f:=f);have vi:0≤∑ p∈z0 a b ∩ z0 b c,f p:=ZC (λ x _↦ hf x);linarith
 have hh:=vR D;have h9:∀ x:ℕ,(0:R)≤1/((x:R)^2):=fun _=>Ql Q4 (Z6 _);have ha:∀ x:ℕ,(0:R)≤1/(x:R):=fun _=>Ql Q4 (Qt _);have hl:∑ p∈z0 9000 D,(1:R)/((p:R)^2)≤((v7+A4:ℕ):R)/sR:=by
  have:=h1 (λ p↦ 1/((p:R)^2)) 9000 16000 D h9 (by norm_num)
  rw[Nat.cast_add,add_div];linarith
 have hm:∑ p∈z0 5500 D,(1:R)/((p:R)^2)≤((v7+A4+A3:ℕ):R)/sR:=by
  have:=h1 (λ p↦ 1/((p:R)^2)) 5500 9000 D h9 (by norm_num)
  rw[Nat.cast_add,add_div];linarith
 have ho:∑ p∈z0 3500 D,(1:R)/((p:R)^2)≤((v7+A4+A3+A2:ℕ):R)/sR:=by
  have:=h1 (λ p↦ 1/((p:R)^2)) 3500 5500 D h9 (by norm_num)
  rw[Nat.cast_add,add_div];linarith
 have hq:∑ p∈z0 2200 D,(1:R)/((p:R)^2)≤((v7+A4+A3+A2+A1:ℕ):R)/sR:=by
  have:=h1 (λ p↦ 1/((p:R)^2)) 2200 3500 D h9 (by norm_num)
  rw[Nat.cast_add,add_div];linarith
 have hj:∑ p∈z0 2200 5500,(1:R)/(p:R)≤((P1+P2:ℕ):R)/(SQ_sc:R):=by
  have:=h1 (λ p↦ 1/(p:R)) 2200 3500 5500 ha (by norm_num)
  rw[Nat.cast_add,add_div];linarith
 have hi:∑ p∈z0 2200 9000,(1:R)/(p:R)≤((P1+P2+P3:ℕ):R)/(SQ_sc:R):=by
  have:=h1 (λ p↦ 1/(p:R)) 2200 5500 9000 ha (by norm_num)
  rw[Nat.cast_add,add_div];linarith
 have hk:∑ p∈z0 2200 16000,(1:R)/(p:R)≤((P1+P2+P3+P4:ℕ):R)/(SQ_sc:R):=by
  have:=h1 (λ p↦ 1/(p:R)) 2200 9000 16000 ha (by norm_num)
  rw[Nat.cast_add,add_div];linarith
 refine ⟨?_,?_,?_,?_,?_,?_,?_,?_,?_⟩
 ·rw[e4];exact hq
 ·rw[e3];exact ho
 ·rw[e2];exact hm
 ·rw[e1];exact hl
 ·rw[av];exact hh
 ·rw[e5];exact j1
 ·rw[e6];exact hj
 ·rw[e7];exact hi
 ·rw[e8];exact hk
def y7 (d:ℕ):E :=
 (z0 800 4000).filter (λ q↦ d*(2*q*q)≤4000*(2*q-1))
lemma rA {d q:ℕ} (hq:q∈y7 d) :
  (d:R)/4000≤ log (1+1/(q:R)):=by
 simp only[y7,z0,mem_filter,mem_Ioc] at hq;have g3:2≤ q:=by omega
 have bf:(2:R)≤(q:R):=by exact_mod_cast g3
 have c7:(0:R)<(q:R):=by linarith
 have i6:(0:R)≤1/(q:R):=by positivity
 have ag:(1:R)/(q:R)≤1:=by rw[Q7 c7];linarith
 have ys:=vS i6 ag;have om:0≤(1/(q:R))^3/3-(1/(q:R))^4/4:=by
  have e9:1/(q:R)≤1:=ag;have h3:0≤(1/(q:R))^3:=QI i6 3;have h4:(1/(q:R))^4≤(1/(q:R))^3:=by
   rw[pow_succ];nlinarith
  linarith
 have c6:(d:R)*(2*(q:R)*(q:R))≤4000*(2*(q:R)-1):=by
  have h1:1≤2*q:=by omega
  have h0:((d*(2*q*q):ℕ):R)≤((4000*(2*q-1):ℕ):R):=by exact_mod_cast hq.2
  push_cast [Qj h1] at h0;linarith
 have yj:(d:R)/4000≤1/(q:R)-(1/(q:R))^2/2:=by
  have h1:1/(q:R)-(1/(q:R))^2/2=(2*(q:R)-1)/(2*(q:R)*(q:R)):=by
   field_simp[c7.ne']
  rw[h1,div_le_div_iff₀ (by norm_num) (by positivity)]
  linarith
 linarith
lemma sT :
  let res:=x4
  res.1.length=4 ∧
  (∀ d∈({1,2,3,4}:E),
   ((res.1[d-1]! : ℕ):R)/(SQ_sc:R) ≤
    1 - ∏ q∈y7 d,(1-1/(q:R))) ∧
  (res.2:R)/(SQ_sc:R)≤∏ q∈y7 1,(1-1/(q:R)):=by
 have o3:(0:R)<(SQ_sc:R):=by unfold SQ_sc;norm_num
 have h7:∀ p q:ℕ,1≤ q→ z2 (p*(q-1)) q≤ p:=by
  intro p q hq;unfold z2
  cases p with
  | zero =>
   rw[zero_mul,zero_add];exact Wh (by omega) |>.le
  | succ m =>
   have a8:(m+1)*(q-1)+q-1<(m+2)*q:=by
    have h1:(m+1)*(q-1)+(m+1)=(m+1)*q:=by
     rw[<-Nat.mul_add_one];congr 1;omega
    have h2:(m+2)*q=(m+1)*q+q:=by ring
    omega
   have zb:((m+1)*(q-1)+q-1)/q< m+2:=XN (by linarith)
   omega
 have he:∀ (p q:ℕ) (prod:R),2≤ q→ 0≤ prod →
   prod≤(p:R)/(SQ_sc:R) →
   prod*(1-1/(q:R))≤(z2 (p*(q-1)) q:R)/(SQ_sc:R):=by
  intro p q prod hq ou hp;have bf:(2:R)≤(q:R):=by exact_mod_cast hq
  have c7:(0:R)<(q:R):=by linarith
  have ho:0≤1-1/(q:R):=by
   have:1/(q:R)≤1:=by rw[Q7 c7];linarith
   linarith
  have hc:((p*(q-1):ℕ):R)/(q:R)≤(z2 (p*(q-1)) q:R):=z8 (by omega)
  calc prod*(1-1/(q:R))
      ≤ ((p:R)/(SQ_sc:R))*(1-1/(q:R)):=Qc hp ho
    _=(((p*(q-1):ℕ):R)/(q:R))/(SQ_sc:R):=by
        rw[Nat.cast_mul,Qj (by omega:1≤ q)];push_cast;field_simp[c7.ne',o3.ne']
    _≤(z2 (p*(q-1)) q:R)/(SQ_sc:R):=Qb hc o3.le
 have hf:∀ (p q:ℕ) (prod:R),2≤ q →
   (p:R)/(SQ_sc:R)≤ prod →
   ((p*(q-1)/q:ℕ):R)/(SQ_sc:R)≤ prod*(1-1/(q:R)):=by
  intro p q prod hq hp;have bf:(2:R)≤(q:R):=by exact_mod_cast hq
  have c7:(0:R)<(q:R):=by linarith
  have ho:0≤1-1/(q:R):=by
   have:1/(q:R)≤1:=by rw[Q7 c7];linarith
   linarith
  calc ((p*(q-1)/q:ℕ):R)/(SQ_sc:R)
      ≤ (((p*(q-1):ℕ):R)/(q:R))/(SQ_sc:R) :=
        Qb (zJ _ _) o3.le
    _=((p:R)/(SQ_sc:R))*(1-1/(q:R)):=by
        rw[Nat.cast_mul,Qj (by omega:1≤ q)];push_cast;field_simp[c7.ne',o3.ne']
    _≤ prod*(1-1/(q:R)):=Qc hp ho
 let S (d n:ℕ):E:=(z0 (n-1) 4000).filter (λ q↦ d*(2*q*q)≤4000*(2*q-1))
 have m3:∀  (fuel n p1 p2 p3 p4 p1Lo:ℕ),
   Odd n→ 801≤ n→ n+2*fuel=4001 →
   p1≤SQ_sc→ p2≤SQ_sc→ p3≤SQ_sc→ p4≤SQ_sc →
   ∀ r,r=x4.go fuel n p1 p2 p3 p4 p1Lo →
   ∃ P1 P2 P3 P4:ℕ,
    r.1=[SQ_sc-P1,SQ_sc-P2,SQ_sc-P3,SQ_sc-P4] ∧
    P1≤SQ_sc∧P2≤SQ_sc∧P3≤SQ_sc∧P4≤SQ_sc ∧
    ((p1:R)/(SQ_sc:R))*(∏ q∈S 1 n,(1-1/(q:R)))≤(P1:R)/(SQ_sc:R) ∧
    ((p2:R)/(SQ_sc:R))*(∏ q∈S 2 n,(1-1/(q:R)))≤(P2:R)/(SQ_sc:R) ∧
    ((p3:R)/(SQ_sc:R))*(∏ q∈S 3 n,(1-1/(q:R)))≤(P3:R)/(SQ_sc:R) ∧
    ((p4:R)/(SQ_sc:R))*(∏ q∈S 4 n,(1-1/(q:R)))≤(P4:R)/(SQ_sc:R) ∧
    (r.2:R)/(SQ_sc:R)≤((p1Lo:R)/(SQ_sc:R))*(∏ q∈S 1 n,(1-1/(q:R))):=by
  intro fuel
  induction fuel with
  | zero =>
   intro n p1 p2 p3 p4 p1Lo _ _ n6 h1 h2 h3 h4 r hr;subst hr;have hn:n=4001:=by omega
   subst hn;have hs:∀ d,S d 4001=∅:=by
    intro d;ext q;simp[S,z0]
   refine ⟨p1,p2,p3,p4,rfl,h1,h2,h3,h4,?_,?_,?_,?_,?_⟩ <;>
    simp[x4.go,hs]
  | succ fuel ih =>
   intro n p1 p2 p3 p4 p1Lo g9 zt n6 h1 h2 h3 h4 r hr;subst hr;have o7:3≤ n:=by omega
   have ht:n≤4000:=by omega
   have hk:Odd (n+2):=by rcases g9 with ⟨k,rfl⟩;exact ⟨k+1,by omega⟩
   have hj:n+2+2*fuel=4001:=by omega
   have ec:=xK (L:=800) (B:=4000) g9 o7 ⟨400,rfl⟩;have hb:max 800 (n-1)=n-1:=Xq (by omega)
   have ha:max 800 (n+1)=n+1:=Xq (by omega)
   have h9:n+2-1=n+1:=by omega
   have h5:∀ d:ℕ,
     (n.Prime→ d*(2*n*n)≤4000*(2*n-1) →
      S d n=insert n (S d (n+2))∧n ∉ S d (n+2)) ∧
     ((¬ n.Prime∨¬ (d*(2*n*n)≤4000*(2*n-1))) →
      S d n=S d (n+2)):=by
    intro d;constructor
    ·intro c8 pf
     have hp:=ec.1 c8 (by omega) ht
     rw[hb,ha] at hp;refine ⟨?_,?_⟩
     ·dsimp only[S];rw[h9,hp.1,Finset.filter_insert,Qf pf]
     ·dsimp only[S];rw[h9];intro hm;exact hp.2 (mem_filter.1 hm).1
    ·intro mo
     dsimp only[S];rw[h9];rcases mo with c8 | un
     ·have hp:=ec.2 (Or.inl c8);rw[hb,ha] at hp;rw[hp]
     ·by_cases c8:n.Prime
      ·have hp:=ec.1 c8 (by omega) ht;rw[hb,ha] at hp
       rw[hp.1,Finset.filter_insert,Qe un]
      ·have hp:=ec.2 (Or.inl c8);rw[hb,ha] at hp;rw[hp]
   have h6:∀ d,0≤∏ q∈S d (n+2),(1-1/(q:R)):=by
    intro d;refine Z4 λ q hq↦ ?_;have zs:n+2-1< q:=(mem_Ioc.1 (mem_filter.1 (mem_filter.1 hq).1).1).1;have e9:(1:R)≤(q:R):=by exact_mod_cast (by omega:1≤ q)
    have:1/(q:R)≤1:=by rw[Q7 (by linarith)];exact e9
    linarith
   simp only[x4.go]
   by_cases g6:x3 n=true
   ·rw[Qf     g6]
    have c8:n.Prime:=(yZ g9 o7 (by omega)).1 g6
    set q2:=2*n*n;set lhs:=4000*(2*n-1);set p1':=if lhs≥ q2 then z2 (p1*(n-1)) n else p1;set p2':=if lhs≥2*q2 then z2 (p2*(n-1)) n else p2;set p3':=if lhs≥3*q2 then z2 (p3*(n-1)) n else p3;set p4':=if lhs≥4*q2 then z2 (p4*(n-1)) n else p4;set p1Lo':=if lhs≥ q2 then p1Lo*(n-1)/n else p1Lo;have ri : p1'≤SQ_sc:=by dsimp only[p1'];split_ifs;exact (h7 _ _ (by omega)).trans h1;exact h1
    have gp : p2'≤SQ_sc:=by dsimp only[p2'];split_ifs;exact (h7 _ _ (by omega)).trans h2;exact h2
    have rh : p3'≤SQ_sc:=by dsimp only[p3'];split_ifs;exact (h7 _ _ (by omega)).trans h3;exact h3
    have rg : p4'≤SQ_sc:=by dsimp only[p4'];split_ifs;exact (h7 _ _ (by omega)).trans h4;exact h4
    have b6:=ih (n+2) p1' p2' p3' p4' p1Lo' hk (by omega) hj ri gp rh rg _ rfl
    rcases b6 with ⟨P1,P2,P3,P4,a5,bb,gc,gb,ga,i1,i2,i3,i4,ilo⟩;have hh:∀ (d p p' P:ℕ),
      p'=(if lhs≥ d*q2 then z2 (p*(n-1)) n else p) →
      ((p' : R)/(SQ_sc:R))*(∏ q∈S d (n+2),(1-1/(q:R)))≤(P:R)/(SQ_sc:R) →
      ((p:R)/(SQ_sc:R))*(∏ q∈S d n,(1-1/(q:R)))≤(P:R)/(SQ_sc:R):=by
     intro d p p' P m1 hi
     by_cases hc:d*q2≤ lhs
     ·have ak:=(h5 d).1 c8 (by simpa [q2,lhs] using hc)
      rw[ak.1,Q9 ak.2];have h8:p'=z2 (p*(n-1)) n:=by rw[m1,Qf hc]
      have hg:=he p n ((p:R)/(SQ_sc:R)) (by omega) (by positivity) (Qp _)
      rw[<-h8] at hg;have hv:=Qc hg (h6 d);linarith [show ((p:R)/(SQ_sc:R))*((1-1/(n:R))*∏ q∈S d (n+2),(1-1/(q:R))) =
        ((p:R)/(SQ_sc:R))*(1-1/(n:R))*∏ q∈S d (n+2),(1-1/(q:R)) by ring]
     ·have ak:=(h5 d).2 (Or.inr (by simpa [q2,lhs] using hc))
      rw[ak];have h8:p'=p:=by rw[m1,Qe hc]
      rwa [h8] at hi
    refine ⟨P1,P2,P3,P4,a5,bb,gc,gb,ga,
     hh 1 p1 p1' P1 (by simp[p1']) i1,
     hh 2 p2 p2' P2 rfl i2,
     hh 3 p3 p3' P3 rfl i3,
     hh 4 p4 p4' P4 rfl i4,?_⟩
    by_cases hc:q2≤ lhs
    ·have ak:=(h5 1).1 c8 (by simpa [q2,lhs] using hc)
     rw[ak.1,Q9 ak.2];have h8:p1Lo'=p1Lo*(n-1)/n:=by dsimp only[p1Lo'];rw[Qf hc]
     have hg:=hf p1Lo n ((p1Lo:R)/(SQ_sc:R)) (by omega) (Qp _)
     rw[<-h8] at hg;have hv:=Qc hg (h6 1);linarith [show ((p1Lo:R)/(SQ_sc:R))*((1-1/(n:R))*∏ q∈S 1 (n+2),(1-1/(q:R))) =
       ((p1Lo:R)/(SQ_sc:R))*(1-1/(n:R))*∏ q∈S 1 (n+2),(1-1/(q:R)) by ring]
    ·have ak:=(h5 1).2 (Or.inr (by simpa [q2,lhs] using hc))
     rw[ak];have h8:p1Lo'=p1Lo:=by dsimp only[p1Lo'];rw[Qe hc]
     simpa [h8] using ilo
   ·rw[Qe g6]
    have c8 : ¬ n.Prime:=fun h=>g6 ((yZ g9 o7 (by omega)).2 h)
    have b6:=ih (n+2) p1 p2 p3 p4 p1Lo hk (by omega) hj h1 h2 h3 h4 _ rfl
    rcases b6 with ⟨P1,P2,P3,P4,a5,bb,gc,gb,ga,i1,i2,i3,i4,ilo⟩;refine ⟨P1,P2,P3,P4,a5,bb,gc,gb,ga,?_,?_,?_,?_,?_⟩
    ·rw[(h5 1).2 (Or.inl c8)];exact i1
    ·rw[(h5 2).2 (Or.inl c8)];exact i2
    ·rw[(h5 3).2 (Or.inl c8)];exact i3
    ·rw[(h5 4).2 (Or.inl c8)];exact i4
    ·rw[(h5 1).2 (Or.inl c8)];exact ilo
 dsimp only;generalize mr:x4=res;have hl:res=x4.go 1600 801 SQ_sc SQ_sc SQ_sc SQ_sc SQ_sc:=mr.symm;have h0:=m3 1600 801 SQ_sc SQ_sc SQ_sc SQ_sc SQ_sc ⟨400,rfl⟩ (Qp _) (by norm_num)
  (Qp _) (Qp _) (Qp _) (Qp _) res hl
 rcases h0 with ⟨P1,P2,P3,P4,a5,bb,gc,gb,ga,i1,i2,i3,i4,ilo⟩;have hu:∀ d,S d 801=y7 d:=fun d=>rfl;simp only[QR o3.ne',one_mul,hu] at i1 i2 i3 i4 ilo;refine ⟨by rw[a5];rfl,?_,ilo⟩
 intro d hd;simp only[mem_insert,mem_singleton] at hd;rcases hd with rfl | rfl | rfl | rfl
 ·rw[a5];simp only[Nat.sub_self,List.getElem!_eq_getElem?_getD,List.getElem?_cons_zero,Option.getD_some]
  rw[Qj bb,sub_div,QR o3.ne'];linarith
 ·rw[a5];simp only[show (2:ℕ)-1=1 by rfl,List.getElem!_eq_getElem?_getD,
   List.getElem?_cons_succ,List.getElem?_cons_zero,Option.getD_some]
  rw[Qj gc,sub_div,QR o3.ne'];linarith
 ·rw[a5];simp only[show (3:ℕ)-1=2 by rfl,List.getElem!_eq_getElem?_getD,
   List.getElem?_cons_succ,List.getElem?_cons_zero,Option.getD_some]
  rw[Qj gb,sub_div,QR o3.ne'];linarith
 ·rw[a5];simp only[show (4:ℕ)-1=3 by rfl,List.getElem!_eq_getElem?_getD,
   List.getElem?_cons_succ,List.getElem?_cons_zero,Option.getD_some]
  rw[Qj ga,sub_div,QR o3.ne'];linarith
end Soundness5A
section Soundness5C
open scoped Classical
noncomputable def z4 (S:E) (P:ℕ→ Prop):R :=
 ∑' r:ℕ,z5 S r*(if P r then 1 else 0)
lemma zF {S:E} (hS:∀ p∈S,p.Prime) (P:ℕ→ Prop):0≤ z4 S P :=
 Z5 λ r↦ Qh (zE S hS r) (by split_ifs <;> norm_num)
lemma yA {S:E} (hS:∀ p∈S,p.Prime) (P:ℕ→ Prop) :
  Summable (λ r↦ z5 S r*(if P r then 1 else 0)) :=
 z9 hS (C:=1) (λ _↦ by split_ifs <;> norm_num)
  (λ _↦ by split_ifs <;> norm_num)
lemma yS {S:E} (hS:∀ p∈S,p.Prime) (P:ℕ→ Prop):z4 S P≤1:=by
 calc z4 S P
     ≤ ∑' r,z5 S r:=(yA hS P).tsum_le_tsum
       (λ   r↦ by
         have:=zE S hS r
         split_ifs <;> linarith) (yM S hS)
   _=1:=xV S hS
lemma zI {S:E} (hS:∀ p∈S,p.Prime) {P Q:ℕ→ Prop}
  (h:∀ r,z3 S r→ P r→ Q r):z4 S P≤ z4 S Q:=by
 refine (yA hS P).tsum_le_tsum (λ r↦ ?_) (yA hS Q)
 by_cases b9:z3 S r
 ·have dp:=zE S hS r
  by_cases hP:P r
  ·rw[Qf hP,Qf (h r b9 hP)]
  ·rw[Qe hP,mul_zero];exact Qh dp (by split_ifs <;> norm_num)
 ·simp[z5,b9]
lemma zM {S:E} (hS:∀ p∈S,p.Prime) {P Q:ℕ→ Prop}
  (h:∀ r,z3 S r→ (P r↔ Q r)):z4 S P=z4 S Q :=
 Xh          (zI hS λ   r hr hp↦ (h r hr).1 hp)
  (zI hS λ r hr hq↦ (h r hr).2 hq)
lemma xQ {S:E} (hS:∀ p∈S,p.Prime):z4 S (λ _↦ True)=1:=by
 simp[z4,xV S hS]
lemma x6 (S:E):z4 S (λ _↦ False)=0:=by
 simp[z4]
lemma yU {S:E} (hS:∀ p∈S,p.Prime) (P Q:ℕ→ Prop) :
  z4 S (λ r↦ P r∨Q r)≤ z4 S P+z4 S Q:=by
 rw[z4,z4,z4,<-(yA hS P).tsum_add (yA hS Q)];refine (yA hS _).tsum_le_tsum (λ r↦ ?_)
  ((yA hS P).add (yA hS Q))
 have dp:=zE S hS r
 by_cases hP:P r <;> by_cases hQ:Q r <;> simp[hP,hQ] <;> linarith
lemma yJ {S:E} (hS:∀ p∈S,p.Prime) {P Q:ℕ→ Prop}
  (c3:∀ r,z3 S r→ ¬ (P r∧Q r)) :
  z4 S (λ r↦ P r∨Q r)=z4 S P+z4 S Q:=by
 rw[z4,z4,z4,<-(yA hS P).tsum_add (yA hS Q)]
 congr 1;ext r
 by_cases b9:z3 S r
 ·by_cases hP:P r
  ·have hQ : ¬ Q r:=fun hq=>c3 r b9 ⟨hP,hq⟩
   simp[hP,hQ]
  ·by_cases hQ:Q r <;> simp[hP,hQ]
 ·simp[z5,b9]
lemma rK {S:E} (hS:∀ p∈S,p.Prime) (P:ℕ→ Prop) :
  z4 S (λ r↦ ¬ P r)=1-z4 S P:=by
 have h1:z4 S (λ r↦ P r∨¬ P r)=z4 S P+z4 S (λ r↦ ¬ P r) :=
  yJ hS (λ _ _ ⟨hp,c8⟩↦ c8 hp)
 have h2:z4 S (λ r↦ P r∨¬ P r)=1:=by
  rw[zM hS (Q:=fun _=>True) (λ _ _↦ by tauto),xQ hS]
 linarith
lemma yK {S:E} (hS:∀ p∈S,p.Prime) {α : Type*}
  (I:Finset α) (P : α→ ℕ→ Prop) :
  z4 S (λ r↦ ∃ i∈I,P i r)≤∑ i∈I,z4 S (P i):=by
 induction I using Finset.induction_on with
 | empty=>simp[x6]
 | @insert a s ha ih =>
  rw[QB ha];have a5:z4 S (λ r↦ ∃ i∈insert a s,P i r) =
    z4 S (λ r↦ P a r∨∃ i∈s,P i r) :=
   zM hS (λ _ _↦ by simp)
  rw[a5];exact (yU hS _ _).trans (by linarith)
lemma wA {S:E} (hS:∀ p∈S,p.Prime) {α : Type*}
  (I:Finset α) (P : α→ ℕ→ Prop)
  (c3:∀ i∈I,∀ j∈I,i≠j→ ∀ r,z3 S r→ ¬ (P i r∧P j r)) :
  z4 S (λ r↦ ∃ i∈I,P i r)=∑ i∈I,z4 S (P i):=by
 induction I using Finset.induction_on with
 | empty=>simp[x6]
 | @insert a s ha ih =>
  rw[QB ha];have a5:z4 S (λ r↦ ∃ i∈insert a s,P i r) =
    z4 S (λ r↦ P a r∨∃ i∈s,P i r) :=
   zM hS (λ _ _↦ by simp)
  rw[a5,yJ hS]
  ·rw[ih (λ i hi j hj my↦ c3 i (Qu hi) j (Qu hj) my)]
  ·intro r hr ⟨wb,i,hi,wa⟩
   exact c3 a (Qy a s) i (Qu hi)
    (λ a5↦ ha (a5 ▸ hi)) r hr ⟨wb,wa⟩
lemma rJ (P:ℕ→ Prop):z4 ∅ P=if P 1 then 1 else 0:=by
 have h0:Function.support (λ r↦ z5 ∅ r*(if P r then 1 else 0)) ⊆ {1}:=by
  intro r hr;simp only[Zj,ne_eq] at hr;have b9:z3 ∅ r:=by by_contra h;exact hr (by simp[z5,h])
  have f5:r=1:=by
   by_contra a6;obtain ⟨p,hp,a7⟩:=Qx a6;exact notMem_empty p (b9.2 p hp a7)
  exact XI.2 f5
 rw[z4,Zv 1 (λ r hr↦ by
  by_contra a6;exact hr (XI.1 (h0 a6)))]
 simp[z5,yF,yN]
lemma yR {S1 S2:E}
  (h1:∀ p∈S1,p.Prime) (h2:∀ p∈S2,p.Prime) (c3:Disjoint S1 S2) (P:ℕ→ Prop) :
  z4 (S1 ∪ S2) P=∑' s1:ℕ,z5 S1 s1*z4 S2 (λ s2↦ P (s1*s2)) :=
 y6 h1 h2 c3 (C:=1) (λ _↦ by split_ifs <;> norm_num)
  (λ _↦ by split_ifs <;> norm_num)
lemma zQ {S1 S2:E}
  (h1:∀ p∈S1,p.Prime) (h2:∀ p∈S2,p.Prime) (c3:Disjoint S1 S2)
  {P P1 P2:ℕ→ Prop}
  (rq:∀ s1 s2,z3 S1 s1→ z3 S2 s2→ (P (s1*s2)↔ P1 s1∧P2 s2)) :
  z4 (S1 ∪ S2) P=z4 S1 P1*z4 S2 P2:=by
 rw[yR h1 h2 c3 P];have h0:(λ s1↦ z5 S1 s1*z4 S2 (λ s2↦ P (s1*s2))) =
   λ s1↦ (z5 S1 s1*(if P1 s1 then 1 else 0))*z4 S2 P2:=by
  ext s1
  by_cases b8:z3 S1 s1
  ·rw[zM h2 (Q:=fun s2=>P1 s1∧P2 s2) (λ s2 b7↦ rq s1 s2 b8 b7)]
   by_cases bb:P1 s1
   ·simp[bb]
   ·simp[bb,x6]
  ·simp[z5,b8]
 rw[h0,tsum_mul_right];rfl
lemma xJ {p:ℕ} (hp:p.Prime) (P:ℕ→ Prop) :
  z4 {p} P=∑' e:ℕ,(1-1/(p:R))/(p:R)^e*(if P (p^e) then 1 else 0) :=
 zP p hp (λ s↦ if P s then 1 else 0)
lemma w5 {p:ℕ} (hp:p.Prime) (k:ℕ) :
  z4 {p} (λ r↦ r=p^k)=(1-1/(p:R))/(p:R)^k:=by
 rw[xJ hp];have h0:Function.Injective (λ e:ℕ↦ p^e):=ZU hp.two_le;rw[Zv k (λ e he↦ by simp[h0.ne he])]
 simp
lemma y9 {p:ℕ} (hp:p.Prime) (k:ℕ) :
  z4 {p} (λ r↦ p^k ∣ r)=1/(p:R)^k:=by
 rw[xJ hp];have b4:∀ e:ℕ,(p^k ∣ p^e)↔ k≤ e:=fun e=>QJ hp.one_lt;have h2:(∑' e:ℕ,(1-1/(p:R))/(p:R)^e*(if p^k ∣ p^e then 1 else 0)) =
   ∑' j:ℕ,(1-1/(p:R))/(p:R)^(k+j):=by
  have h5:Function.Injective (λ j:ℕ↦ k+j):=fun a b h=>by dsimp only at h;omega
  rw[<-h5.tsum_eq (f:=fun e=>(1-1/(p:R))/(p:R)^e*(if p^k ∣ p^e then 1 else 0))]
  ·congr 1;ext j;rw[Qf ((b4 _).2 (Xs k j)),mul_one]
  ·intro e he
   simp only[Zj,ne_eq] at he;have zv:k≤ e:=by
    by_contra h;exact he (by simp[(b4 e).not.2 h])
   exact ⟨e-k,by dsimp only;omega⟩
 have h1:(∑' e:ℕ,(1-1/(p:R))/(p:R)^e*(if p^k ∣ p^e then 1 else 0)) =
   ∑' j:ℕ,(1-1/(p:R))/(p:R)^(k+j):=h2
 trans ∑' j:ℕ,(1-1/(p:R))/(p:R)^(k+j)
 ·convert h1
 have h0:(0:R)<(p:R):=QZ.2 hp.pos;have a8 : |(1/(p:R))| < 1:=by
  rw[ZY (Zm Xp h0),Zo h0];exact_mod_cast hp.one_lt
 have h4:=(hasSum_geometric_of_abs_lt_one a8).mul_left ((1-1/(p:R))/(p:R)^k);have a6:(1:R)-1/(p:R)≠0:=by
  have:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
  have:1/(p:R)<1:=(Zo h0).2 (by linarith)
  linarith
 have h3:(λ j:ℕ↦ (1-1/(p:R))/(p:R)^(k+j)) =
   λ j:ℕ↦ ((1-1/(p:R))/(p:R)^k)*(1/(p:R))^j:=by
  ext j;rw[pow_add,Xy];ring
 rw[h3,h4.tsum_eq];have c5:(p:R)-1≠0:=by
  have:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
  linarith
 field_simp[a6,c5,(Q3 h0 k).ne']
lemma vI {S:E} (hS:∀ q∈S,q.Prime) {p:ℕ} (aa:p∈S) (k:ℕ) :
  z4 S (λ r↦ p^k ∣ r)=1/(p:R)^k:=by
 have hp:p.Prime:=hS p aa;have h0:S={p} ∪ S.erase p:=by
  ext q;simp only[mem_union,mem_singleton,mem_erase]
  by_cases g2:q=p <;> simp[g2,aa]
 have h1:Disjoint ({p}:E) (S.erase p) :=
  Qv.2 (notMem_erase p S)
 rw[h0,zQ (λ q hq↦ by rw[mem_singleton.1 hq];exact hp)
  (λ q hq↦ hS q (Qr hq)) h1
  (P1:=fun s1=>p^k ∣ s1) (P2:=fun _=>True)]
 ·rw[y9 hp k,xQ (λ q hq↦ hS q (Qr hq)),mul_one]
 ·intro s1 s2 _ b7
  have h2:Nat.Coprime (p^k) s2:=by
   refine Qk k ?_;rw[hp.coprime_iff_not_dvd];intro a7;exact (notMem_erase p S) (b7.2 p hp a7)
  simp[h2.dvd_mul_right]
lemma xP {S T:E} (hS:∀ q∈S,q.Prime) (m2:T ⊆ S) :
  z4 S (λ r↦ ∀ p∈T,¬ p ∣ r)=∏ p∈T,(1-1/(p:R)):=by
 have h3:S=T ∪ (S \ T):=(QT m2).symm;have h4:Disjoint T (S \ T):=ZH;rw[h3,zQ (λ p hp↦ hS p (m2 hp)) (λ p hp↦ hS p (mem_sdiff.1 hp).1) h4
  (P1:=fun s1=>∀ p∈T,¬ p ∣ s1) (P2:=fun _=>True)]
 ·rw[xQ (λ p hp↦ hS p (mem_sdiff.1 hp).1),mul_one]
  have h1:z4 T (λ s1↦ ∀ p∈T,¬ p ∣ s1)=z4 T (λ s1↦ s1=1):=by
   refine zM (λ p hp↦ hS p (m2 hp)) λ s1 b8↦ ?_;constructor
   ·intro f8
    by_contra a6;obtain ⟨p,hp,a7⟩:=Qx a6;exact f8 p (b8.2 p hp a7) a7
   ·rintro rfl p hp a7
    exact (hS p (m2 hp)).not_dvd_one a7
  rw[h1,z4,Zv 1 (λ r hr↦ by simp[hr])]
  simp[z5,yF,yN]
 ·intro s1 s2 _ b7
  simp only[XL];refine ⟨λ h p hp a7↦ h p hp (Qw a7 s2),λ h p hp a7↦ ?_⟩;have h0:=hS p (m2 hp);rcases h0.dvd_mul.1 a7 with h1 | h2
  ·exact h p hp h1
  ·exact (mem_sdiff.1 (b7.2 p h0 h2)).2 hp
lemma uP {S T:E} (hS:∀ q∈S,q.Prime) (m2:T ⊆ S) :
  z4 S (λ r↦ ∃ p∈T,p ∣ r)=1 - ∏ p∈T,(1-1/(p:R)):=by
 have a5:z4 S (λ r↦ ∃ p∈T,p ∣ r)=z4 S (λ r↦ ¬ (∀ p∈T,¬ p ∣ r)) :=
  zM hS (λ _ _↦ by push Not;rfl)
 rw[a5,rK hS,xP hS m2]
lemma uM {S:E} (hS:∀ p∈S,p.Prime)
  (f:ℕ→ R) (g4:∀ p∈S,0≤ f p) :
  ∑' r:ℕ,z5 S r*(if Squarefree r then ∏ p∈S,(if p ∣ r then f p else 1) else 0) =
   ∏ p∈S,((1-1/(p:R))*(1+f p/(p:R))):=by
 induction S using Finset.induction_on with
 | empty =>
  rw[prod_empty,Zv 1 (λ r hr↦ by
   have hc : ¬ z3 ∅ r:=by
    intro b9;obtain ⟨p,hp,a7⟩:=Qx hr;exact notMem_empty p (b9.2 p hp a7)
   simp[z5,hc])]
  simp[z5,yF,yN]
 | @insert p s b5 ih =>
  have hp:p.Prime:=hS p (Qy p s);have hs:∀ q∈s,q.Prime:=fun q hq=>hS q (Qu hq);have zx:0≤ f p:=g4 p (Qy p s);have dr:∀ q∈s,0≤ f q:=fun q hq=>g4 q (Qu hq);have h0:insert p s={p} ∪ s:=by ext x;simp
  have hb:Disjoint ({p}:E) s:=Qv.2 b5;have hC:∃ C:R,∀ r:ℕ,
    (if Squarefree r then ∏ q∈insert p s,(if q ∣ r then f q else 1) else 0)≤C:=by
   refine ⟨∏ q∈insert p s,max (f q) 1,λ r↦ ?_⟩;split_ifs
   ·exact Z7 (λ q hq↦ by split_ifs;exact g4 q hq;norm_num)
     (λ q _↦ by split_ifs;exact Q5 _ _;exact Q0 _ _)
   ·exact Z4 (λ _ _↦ Zg Q4 (Q0 _ _))
  rcases hC with ⟨C,hC⟩;rw[h0,y6 (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) hs hb
   (C:=C)
   (λ   r↦ by
    by_cases b3:Squarefree r
    ·rw[Qf b3]
     exact Z4 λ q hq↦ by
      by_cases hd:q ∣ r
      ·rw[Qf hd];exact g4 q (h0 ▸ hq)
      ·rw[Qe hd];exact Q4
    ·rw[Qe b3])
   (λ r↦ by rw[<-h0];exact hC r)]
  rw[zP p hp];have h8:∀ e:ℕ,
    ∑' s2:ℕ,z5 s s2*(if Squarefree (p^e*s2) then
      ∏ q∈insert p s,(if q ∣ p^e*s2 then f q else 1) else 0) =
     (if e=0 then 1 else if e=1 then f p else 0) *
      ∑' s2:ℕ,z5 s s2*(if Squarefree s2 then ∏ q∈s,(if q ∣ s2 then f q else 1) else 0):=by
   intro e;rw[<-tsum_mul_left]
   congr 1;ext s2
   by_cases b7:z3 s s2
   ·have h2 : ¬ p ∣ s2:=fun h=>b5 (b7.2 p hp h)
    have hf:Nat.Coprime (p^e) s2:=Qk e (hp.coprime_iff_not_dvd.2 h2);have h6:∏ q∈s,(if q ∣ p^e*s2 then f q else 1)=∏ q∈s,(if q ∣ s2 then f q else 1):=by
     refine ZW rfl λ q hq↦ ?_;have g2:q≠p:=fun a5=>b5 (a5 ▸ hq);have ha:Nat.Coprime q (p^e):=Zu e ((QC (hs q hq) hp).2 g2);simp[ha.dvd_mul_left]
    rcases e with _ | _ | e'
    ·simp[Q9 b5,h2]
    ·rw[zero_add,pow_one]
     have h5:Squarefree (p*s2)↔ Squarefree s2:=by
      rw[Zp (by simpa using hf)]
      simp[hp.squarefree]
     have h3:∏ q∈s,(if q ∣ p*s2 then f q else 1)=∏ q∈s,(if q ∣ s2 then f q else 1):=by
      simpa [pow_one] using h6
     simp only[one_ne_zero,ite_false,ite_true,h5,Q9 b5,
      dvd_mul_right,h3]
     split_ifs <;> ring
    ·have h7 : ¬ Squarefree (p^(e'+2)*s2):=by
      intro b3;have h1:p*p ∣ p^(e'+2)*s2:=by
       refine Qw ?_ s2;rw[show e'+2=2+e' by omega,pow_add,sq]
       exact dvd_mul_right (p*p) _
      exact hp.ne_one (Nat.isUnit_iff.1 (b3 p h1))
     simp[h7]
   ·simp[z5,b7]
  simp_rw[<-h0,h8];have h4:(∑' e:ℕ,(1-1/(p:R))/(p:R)^e *
     ((if e=0 then (1:R) else if e=1 then f p else 0) *
      ∑' s2:ℕ,z5 s s2*(if Squarefree s2 then ∏ q∈s,(if q ∣ s2 then f q else 1) else 0))) =
    ((1-1/(p:R))*(1+f p/(p:R))) *
     ∑' s2:ℕ,z5 s s2*(if Squarefree s2 then ∏ q∈s,(if q ∣ s2 then f q else 1) else 0):=by
   have h9:∀ e:ℕ,e ∉ ({0,1}:E) →
     (1-1/(p:R))/(p:R)^e *
      ((if e=0 then (1:R) else if e=1 then f p else 0) *
       ∑' s2:ℕ,z5 s s2*(if Squarefree s2 then ∏ q∈s,(if q ∣ s2 then f q else 1) else 0))=0:=by
    intro e he;simp only[mem_insert,mem_singleton,XC] at he;simp[he.1,he.2]
   rw[ZF h9,X9 (by norm_num:(0:ℕ)≠1)]
   simp;ring
  rw[h4,ih hs dr,Q9 b5]
lemma uG {S:E} (hS:∀ p∈S,p.Prime) {r:ℕ}
  (b9:z3 S r) (b3:Squarefree r) :
  g r=∏ p∈S,(if p ∣ r then (1+1/(p:R)) else 1):=by
 have be:r≠0:=b9.1.ne';have h5:r.primeFactors ⊆ S:=by
  intro p hp;exact b9.2 p (Nat.prime_of_mem_primeFactors hp) (Nat.dvd_of_mem_primeFactors hp)
 have h7:∀ p∈r.primeFactors,r.factorization p=1:=by
  intro p hp;have h0:=Nat.prime_of_mem_primeFactors hp;have h8:=Nat.dvd_of_mem_primeFactors hp;have rs:1≤ r.factorization p:=h0.dvd_iff_one_le_factorization be |>.1 h8;have rm:r.factorization p<2:=by
   by_contra nc;push Not at nc;have h2:p*p ∣ r:=by
    rw[<-sq];exact (Nat.Prime.pow_dvd_iff_le_factorization h0 be).2 nc
   exact h0.ne_one (Nat.isUnit_iff.1 (b3 p h2))
  omega
 have h1:g r=∏ p∈r.primeFactors,(1+1/(p:R)):=by
  have h3:=Xk be;have h4:∀ (T:E),(∀ p∈T,p.Prime) →
    g (∏ p∈T,p)=∏ p∈T,(1+1/(p:R)):=by
   intro T
   induction T using Finset.induction_on with
   | empty=>intro _;simp[r6]
   | @insert q t hq ih =>
    intro hT;have m9:=hT q (Qy q t);have fg : ∀ p∈t,p.Prime:=fun p hp=>hT p (Qu hp);rw[Q9 hq,Q9 hq];have h9:Nat.Coprime q (∏ p∈t,p) :=
     Za λ p hp↦ (QC m9 (fg p hp)).2 (λ a5↦ hq (a5 ▸ hp))
    rw[v6 h9,ih fg]
    congr 1
    rw[wM m9];have c7:(q:R)≠0:=Nat.cast_ne_zero.2 m9.ne_zero;field_simp[c7]
  have h6:r=∏ p∈r.primeFactors,p:=by
   conv_lhs=>rw[<-h3]
   rw[Finsupp.prod,Qd];refine ZW rfl λ p hp↦ ?_;rw[h7 p hp,pow_one]
  conv_lhs=>rw[h6]
  exact h4 r.primeFactors (λ p hp↦ Nat.prime_of_mem_primeFactors hp)
 rw[h1];rw[<-XY h5 (λ p _ hp↦ by simp[Nat.mem_primeFactors,be] at hp;rw[Qe (by tauto)])]
 refine ZW rfl λ p hp↦ ?_;rw[Qf (Nat.dvd_of_mem_primeFactors hp)]
lemma t5 {Y D u:ℕ} (hY:1≤Y) (L:R) :
  z4 (z0 Y D) (λ r↦ Squarefree r∧exp L≤ g r) ≤
   exp (-( (Y:R)*(u:R)*L -
    (Y:R)*(exp (u:R)-1)*∑ p∈z0 Y D,(1:R)/((p:R)^2))):=by
 set S:=z0 Y D;have hS:∀ p∈S,p.Prime:=fun p hp=>(mem_filter.1 hp).2;set t:ℕ:=Y*u;have h5:z4 S (λ r↦ Squarefree r∧exp L≤ g r) ≤
   exp (-((t:R)*L)) *
    ∑' r:ℕ,z5 S r*(if Squarefree r then ∏ p∈S,(if p ∣ r then (1+1/(p:R))^t else 1) else 0):=by
  have hC:∃ C:R,∀ r:ℕ,
    (if Squarefree r then ∏ p∈S,(if p ∣ r then (1+1/(p:R))^t else 1) else 0)≤C:=by
   refine ⟨∏ p∈S,(1+1/(p:R))^t,λ r↦ ?_⟩
   by_cases b3:Squarefree r
   ·rw[Qf b3]
    refine Z7 (λ p _↦ by by_cases hd:p ∣ r <;> simp[hd] <;> positivity) (λ p _↦ ?_)
    by_cases hd:p ∣ r
    ·rw[Qf hd]
    ·rw[Qe hd];exact one_le_pow₀ (by linarith [Ql (Q4 (α:=R)) (Qt (α:=R) p)])
   ·rw[Qe b3];exact Z4 (λ p _↦ by positivity)
  rcases hC with ⟨C,hC⟩;have he:=z9 hS (C:=C)
   (λ r↦ by
    by_cases b3:Squarefree r
    ·rw[Qf b3];exact Z4 (λ p _↦ by by_cases hd:p ∣ r <;> simp[hd] <;> positivity)
    ·rw[Qe b3]) hC
  rw[z4,<-tsum_mul_left];refine (yA hS _).tsum_le_tsum (λ r↦ ?_) (he.mul_left _)
  by_cases b9:z3 S r
  ·by_cases h4:Squarefree r∧exp L≤ g r
   ·rw[Qf     h4,Qf     h4.1,mul_one]
    have hg:=uG hS b9 h4.1;have h7:(g r)^t=∏ p∈S,(if p ∣ r then (1+1/(p:R))^t else 1):=by
     rw[hg,<-Finset.prod_pow];refine ZW rfl λ p _↦ by split_ifs <;> simp
    rw[<-h7];have h0:exp ((t:R)*L)≤(g r)^t:=by
     rw[Xr];exact pow_le_pow_left₀ (QG L).le h4.2 t
    have hj:1≤ exp (-((t:R)*L))*(g r)^t:=by
     calc (1:R)=exp (-((t:R)*L))*exp ((t:R)*L):=by
           rw[<-ZL,neg_add_cancel,Real.exp_zero]
       _≤ exp (-((t:R)*L))*(g r)^t :=
           Qa h0 (QG _).le
    have dp:=zE S hS r;nlinarith
   ·rw[Qe h4,mul_zero]
    have dp:=zE S hS r;have hb:0≤(if Squarefree r then ∏ p∈S,(if p ∣ r then (1+1/(p:R))^t else 1) else 0):=by
     split_ifs;exact Z4 (λ _ _↦ by split_ifs <;> positivity);exact Qp 0
    exact Qh (QG _).le (Qh dp hb)
  ·simp[z5,b9]
 have h8:=uM hS (λ p↦ (1+1/(p:R))^t) (λ _ _↦ by positivity)
 rw[h8] at h5;have hl:∀ p∈S,
   (1-1/(p:R))*(1+(1+1/(p:R))^t/(p:R)) ≤
    exp ((Y:R)*(exp (u:R)-1)/((p:R)^2)):=by
  intro p hp;have hf:Y< p:=(mem_Ioc.1 (mem_filter.1 hp).1).1;have h3:p.Prime:=hS p hp;have b0:(0:R)<(p:R):=by exact_mod_cast h3.pos
  have hY0:(0:R)<(Y:R):=by exact_mod_cast hY
  set a:R:=(Y:R)/(p:R);have dc:0≤ a:=by positivity
  have cl:a≤1:=by dsimp only[a];rw[Q7 b0];exact_mod_cast hf.le
  have h0:(1+1/(p:R))^t≤1+a*(exp (u:R)-1):=by
   have h1:1+1/(p:R)≤ exp (1/(p:R)):=by
    linarith [Z0 (1/(p:R))]
   have h2:(1+1/(p:R))^t≤ exp ((t:R)/(p:R)):=by
    calc (1+1/(p:R))^t
        ≤ (exp (1/(p:R)))^t:=pow_le_pow_left₀ (by positivity) h1 t
      _=exp ((t:R)*(1/(p:R))):=(Xr _ t).symm
      _=exp ((t:R)/(p:R)):=by ring_nf
   have hh:exp (a*(u:R))≤1+a*(exp (u:R)-1):=by
    have hc:=convexOn_exp.2 (Set.mem_univ (u:R)) (Set.mem_univ (0:R)) dc (by linarith:0≤1-a) (by ring:a+(1-a)=1)
    simp only[smul_eq_mul,mul_zero,add_zero,Real.exp_zero,mul_one] at hc;linarith
   have hi:(t:R)/(p:R)=a*(u:R):=by
    dsimp only[t,a];rw[Nat.cast_mul];ring
   rw[hi] at h2;exact h2.trans hh
  have ha:0≤1-1/(p:R):=by
   have:1/(p:R)≤1:=by rw[Q7 b0];exact_mod_cast h3.one_le
   linarith
  have h9:(1-1/(p:R))*(1+(1+1/(p:R))^t/(p:R)) ≤
    1+(Y:R)*(exp (u:R)-1)/((p:R)^2):=by
   have hk:1+(1+1/(p:R))^t/(p:R)≤1+(1+a*(exp (u:R)-1))/(p:R):=by
    have:=Qb h0 b0.le;linarith
   have hj:=Qa hk ha;have ke:0≤ exp (u:R)-1:=by
    have:=Real.one_le_exp (Qt u);linarith
   have aj:(1-1/(p:R))*(1+(1+a*(exp (u:R)-1))/(p:R)) =
     1-1/((p:R)^2)+(1-1/(p:R))*((Y:R)*(exp (u:R)-1)/((p:R)^2)):=by
    dsimp only[a];field_simp[b0.ne'];ring
   have ku:(1-1/(p:R))*((Y:R)*(exp (u:R)-1)/((p:R)^2)) ≤
     (Y:R)*(exp (u:R)-1)/((p:R)^2):=by
    have n7:0≤(Y:R)*(exp (u:R)-1)/((p:R)^2):=by positivity
    nlinarith [Ql Q4 b0.le]
   have mo:0≤1/((p:R)^2):=by positivity
   linarith
  exact h9.trans (by linarith [Z0 ((Y:R)*(exp (u:R)-1)/((p:R)^2))])
 have h6:∏ p∈S,((1-1/(p:R))*(1+(1+1/(p:R))^t/(p:R))) ≤
   exp ((Y:R)*(exp (u:R)-1)*∑ p∈S,(1:R)/((p:R)^2)):=by
  calc ∏ p∈S,((1-1/(p:R))*(1+(1+1/(p:R))^t/(p:R)))
      ≤ ∏ p∈S,exp ((Y:R)*(exp (u:R)-1)/((p:R)^2)):=by
        refine Z7 (λ p hp↦ ?_) hl;have b0:(0:R)<(p:R):=by exact_mod_cast (hS p hp).pos
        have ha:0≤1-1/(p:R):=by
          have:1/(p:R)≤1:=by rw[Q7 b0];exact_mod_cast (hS p hp).one_le
          linarith
        exact Qh ha (by positivity)
    _=exp (∑ p∈S,(Y:R)*(exp (u:R)-1)/((p:R)^2)):=(ZZ _ _).symm
    _=exp ((Y:R)*(exp (u:R)-1)*∑ p∈S,(1:R)/((p:R)^2)):=by
        congr 1;rw[Z8];refine Qs rfl λ p _↦ by ring
 calc z4 S (λ r↦ Squarefree r∧exp L≤ g r)
     ≤ exp (-((t:R)*L))*exp ((Y:R)*(exp (u:R)-1)*∑ p∈S,(1:R)/((p:R)^2)) :=
       h5.trans (Qa h6 (QG _).le)
   _=exp (-((Y:R)*(u:R)*L-(Y:R)*(exp (u:R)-1)*∑ p∈S,(1:R)/((p:R)^2))):=by
       rw[<-ZL];congr 1;dsimp only[t];rw[Nat.cast_mul];ring
lemma rB (z:ℕ):1≤ zY z:=by
 have h0:∀ fuel k tk sm,sm≤ zY.go z fuel k tk sm:=by
  intro fuel;induction fuel with
  | zero=>intro k tk sm;simp[zY.go]
  | succ fuel ih=>intro k tk sm;exact Zg (Xs sm _) (ih _ _ _)
 exact Zg (by unfold Z_sc;norm_num) (h0 16 1 Z_sc Z_sc)
lemma sG {Y s2S phQ u d D t1 t2 q_s:ℕ}
  (hY:2200≤Y) (hu:u=2∨u=3∨u=4)
  (b7:∑ p∈z0 Y D,(1:R)/((p:R)^2)≤(s2S:R)/sR)
  (pq:∑ p∈z0 2200 Y,(1:R)/(p:R)≤(phQ:R)/(SQ_sc:R))
  (p8:t1=Y*u*d*Z_sc/12000)
  (kw:t2=z2 (Y*wY u*s2S*Z_sc) (SQ_sc*S_sc))
  (tv:q_s=z2 (SQ_sc*Z_sc) (zY (t1-t2))) :
  z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
   ((if t1≤ t2 then SQ_sc else min SQ_sc (phQ+q_s):ℕ):R)/(SQ_sc:R):=by
 have o3:(0:R)<(SQ_sc:R):=by unfold SQ_sc;norm_num
 have hZ:(0:R)<(Z_sc:R):=by unfold Z_sc;norm_num
 have hS:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h0:z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r)≤1 :=
  yS (λ p hp↦ (mem_filter.1 hp).2) _
 by_cases c0:t1≤ t2
 ·rw[Qf c0,QR o3.ne'];exact h0
 ·rw[Qe     c0]
  push Not at c0;set S1:=z0 2200 (min Y D);set S2:=z0 Y D;have c9:∀ p∈S1,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have d7:∀ p∈S2,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have h4:Disjoint S1 S2:=by
   rw[Qm];intro p c5 f0;have h1:=(mem_Ioc.1 (mem_filter.1 c5).1).2;have h2:=(mem_Ioc.1 (mem_filter.1 f0).1).1;omega
  have h9:z0 2200 D=S1 ∪ S2:=by
   ext p;simp only[S1,S2,z0,mem_union,mem_filter,mem_Ioc];constructor
   ·rintro ⟨⟨h1,h2⟩,hp⟩
    by_cases ud:p≤Y
    ·left;exact ⟨⟨h1,le_min ud h2⟩,hp⟩
    ·right;exact ⟨⟨by omega,h2⟩,hp⟩
   ·rintro (⟨⟨h1,h2⟩,hp⟩ | ⟨⟨h1,h2⟩,hp⟩)
    ·exact ⟨⟨h1,Zg h2 (min_le_right _ _)⟩,hp⟩
    ·exact ⟨⟨by omega,h2⟩,hp⟩
  have oi:z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
    z4 S1 (λ s1↦ ∃ p∈S1,p ∣ s1) +
    z4 S2 (λ s2↦ Squarefree s2∧exp ((d:R)/12000)≤ g s2):=by
   rw[h9];have hU:∀ p∈S1 ∪ S2,p.Prime:=fun p hp=>by
    rcases mem_union.1 hp with h | h;exact c9 p h;exact d7 p h
   have hf:z4 (S1 ∪ S2) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
     z4 (S1 ∪ S2) (λ r↦ (∃ p∈S1,p ∣ r) ∨
      (∀ p∈S1,¬ p ∣ r)∧(Squarefree r∧exp ((d:R)/12000)≤ g r)) :=
    zI hU
     (λ r _ hr↦ by by_cases h:∃ p∈S1,p ∣ r;exact Or.inl h;exact Or.inr ⟨by push Not at h;exact h,hr⟩)
   refine hf.trans ((yU hU _ _).trans ?_);have hA:z4 (S1 ∪ S2) (λ r↦ ∃ p∈S1,p ∣ r)=z4 S1 (λ s1↦ ∃ p∈S1,p ∣ s1):=by
    rw[zQ c9 d7 h4 (P1:=fun s1=>∃ p∈S1,p ∣ s1) (P2:=fun _=>True)]
    ·rw[xQ d7,mul_one]
    ·intro s1 s2 _ b7
     simp only[XL];constructor
     ·rintro ⟨p,hp,a7⟩
      rcases (c9 p hp).dvd_mul.1 a7 with h1 | h2
      ·exact ⟨p,hp,h1⟩
      ·exact False.elim (Qm.1 h4 hp (b7.2 p (c9 p hp) h2))
     ·rintro ⟨p,hp,a7⟩;exact ⟨p,hp,Qw a7 s2⟩
   have hB:z4 (S1 ∪ S2) (λ r↦ (∀ p∈S1,¬ p ∣ r)∧(Squarefree r∧exp ((d:R)/12000)≤ g r)) ≤
     z4 S2 (λ s2↦ Squarefree s2∧exp ((d:R)/12000)≤ g s2):=by
    rw[zQ c9 d7 h4 (P1:=fun s1=>s1=1)
     (P2:=fun s2=>Squarefree s2∧exp ((d:R)/12000)≤ g s2)]
    ·have h1:=yS c9 (λ s1↦ s1=1)
     have h2:=zF d7 (λ s2↦ Squarefree s2∧exp ((d:R)/12000)≤ g s2);nlinarith
    ·intro s1 s2 b8 b7
     constructor
     ·rintro ⟨f8,b3,hg⟩
      have hb:s1=1:=by
       by_contra a6;obtain ⟨p,hp,a7⟩:=Qx a6;exact f8 p (b8.2 p hp a7) (Qw a7 s2)
      subst hb;rw[one_mul] at b3 hg;exact ⟨rfl,b3,hg⟩
     ·rintro ⟨rfl,b3,hg⟩
      refine ⟨λ p hp a7↦ ?_,by simpa using b3,by simpa using hg⟩
      rw[one_mul] at a7;exact Qm.1 h4 hp (b7.2 p (c9 p hp) a7)
   linarith
  have qm:z4 S1 (λ s1↦ ∃ p∈S1,p ∣ s1)≤(phQ:R)/(SQ_sc:R):=by
   have h1:=yK c9 S1 (λ p r↦ p ∣ r);have h2:∑ p∈S1,z4 S1 (λ r↦ p ∣ r)=∑ p∈S1,(1:R)/(p:R):=by
    refine Qs rfl λ p hp↦ ?_
    simpa [pow_one] using vI c9 hp 1
   have h6:S1 ⊆ z0 2200 Y:=fun p hp=>by
    simp only[S1,z0,mem_filter,mem_Ioc] at hp ⊢;exact ⟨⟨hp.1.1,Zg hp.1.2 (X0 _ _)⟩,hp.2⟩
   have h3:∑ p∈S1,(1:R)/(p:R)≤∑ p∈z0 2200 Y,(1:R)/(p:R) :=
    Qo h6 (λ x _ _↦ Ql Q4 (Qt x))
   linarith
  have ql:z4        S2 (λ s2↦ Squarefree s2∧exp ((d:R)/12000)≤ g s2) ≤
    (q_s:R)/(SQ_sc:R):=by
   have nk:=t5 (Y:=Y) (D:=D) (u:=u) (by omega) ((d:R)/12000)
   have tl:(t1:R)/(Z_sc:R)≤(Y:R)*(u:R)*((d:R)/12000):=by
    rw[p8]
    calc ((Y*u*d*Z_sc/12000:ℕ):R)/(Z_sc:R)
        ≤ ((Y*u*d*Z_sc:ℕ):R)/(12000:R)/(Z_sc:R) :=
          Qb (by simpa using zJ (Y*u*d*Z_sc) 12000) hZ.le
      _=(Y:R)*(u:R)*((d:R)/12000):=by push_cast;field_simp[hZ.ne']
   have tj:(Y:R)*(exp     (u:R)-1)*∑ p∈S2,(1:R)/((p:R)^2) ≤
     (t2:R)/(Z_sc:R):=by
    rw[kw];have vm:=vV hu;have za:0≤ exp (u:R)-1:=by linarith [Real.one_le_exp (Qt u)]
    have ha:0≤∑ p∈S2,(1:R)/((p:R)^2):=ZC (λ _ _↦ by positivity)
    have hd:(Y:R)*(exp (u:R)-1)*∑ p∈S2,(1:R)/((p:R)^2) ≤
      (Y:R)*((wY u:R)/(SQ_sc:R))*((s2S:R)/sR):=by
     have h1:=Qa vm (Qt Y);exact QV h1 b7 ha (by positivity)
    have hc:=z8 (a:=Y*wY u*s2S*Z_sc) (b:=SQ_sc*S_sc) (by unfold SQ_sc S_sc;norm_num)
    calc (Y:R)*(exp (u:R)-1)*∑ p∈S2,(1:R)/((p:R)^2)
        ≤ (Y:R)*((wY u:R)/(SQ_sc:R))*((s2S:R)/sR):=hd
      _=(((Y*wY u*s2S*Z_sc:ℕ):R)/((SQ_sc*S_sc:ℕ):R))/(Z_sc:R):=by
          push_cast;field_simp[o3.ne',hS.ne',hZ.ne']
      _≤(z2 (Y*wY u*s2S*Z_sc) (SQ_sc*S_sc):R)/(Z_sc:R):=Qb hc hZ.le
   have wy:((t1-t2:ℕ):R)/(Z_sc:R) ≤
     (Y:R)*(u:R)*((d:R)/12000)-(Y:R)*(exp (u:R)-1)*∑ p∈S2,(1:R)/((p:R)^2):=by
    rw[Qj c0.le,sub_div];linarith
   have h7:exp (-((Y:R)*(u:R)*((d:R)/12000) -
      (Y:R)*(exp (u:R)-1)*∑ p∈S2,(1:R)/((p:R)^2))) ≤
     exp (-(((t1-t2:ℕ):R)/(Z_sc:R))) :=
    Q2.2 (by linarith)
   have h5:=vU (t1-t2);have he:=z8 (a:=SQ_sc*Z_sc) (b:=zY (t1-t2)) (rB (t1-t2));have h8:(Z_sc:R)/(zY (t1-t2):R)≤(q_s:R)/(SQ_sc:R):=by
    rw[tv,le_div_iff₀ o3]
    calc (Z_sc:R)/(zY (t1-t2):R)*(SQ_sc:R)
        = ((SQ_sc*Z_sc:ℕ):R)/(zY (t1-t2):R):=by push_cast;ring
      _≤(z2 (SQ_sc*Z_sc) (zY (t1-t2)):R):=he
   exact nk.trans (h7.trans (h5.trans h8))
  rcases min_cases SQ_sc (phQ+q_s) with ⟨bp,_⟩ | ⟨bp,_⟩
  ·rw[bp,QR o3.ne'];exact h0
  ·rw[bp,Nat.cast_add,add_div];linarith
lemma wE {Y s2S phQ u d D:ℕ}
  (hY:2200≤Y) (hu:u=2∨u=3∨u=4)
  (b7:∑ p∈z0 Y D,(1:R)/((p:R)^2)≤(s2S:R)/sR)
  (pq:∑ p∈z0 2200 Y,(1:R)/(p:R)≤(phQ:R)/qR) :
  z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
   (sS Y s2S phQ u d:R)/qR :=
 sG hY hu b7 pq rfl rfl rfl
def z1.wf:ℕ→ z1→ Prop
 | 0,.leaf _=>True
 | d+1,.node l r=>z1.wf d l∧z1.wf d r
 | _,_=>False
def z1.get:ℕ→ z1→ ℕ→ ℕ
 | 0,.leaf v,_=>v
 | d+1,.node l r,i =>
  if i<2^d then z1.get d l i else z1.get d r (i-2^d)
 | _,_,_=>0
lemma z1.zero_wf (d:ℕ):z1.wf d (z1.zero d):=by
 induction d with
 | zero=>trivial
 | succ d ih=>exact ⟨ih,ih⟩
lemma z1.get_zero (d i:ℕ):z1.get d (z1.zero d) i=0:=by
 induction d generalizing i with
 | zero=>rfl
 | succ d ih =>
  simp only[z1.zero,z1.get];split_ifs <;> exact ih _
lemma z1.add_wf {d:ℕ} (hd:d≤12) {t:z1} (ht:z1.wf d t) (i w:ℕ) :
  z1.wf d (z1.add d t i w):=by
 induction d generalizing t i with
 | zero=>cases t <;> simp[z1.wf,z1.add] at ht ⊢
 | succ d ih =>
  cases t with
  | leaf _=>exact False.elim ht
  | node l r =>
   simp only[z1.add];split_ifs
   ·exact ⟨ih (by omega) ht.1 i,ht.2⟩
   ·exact ⟨ht.1,ih (by omega) ht.2 (i-rF d)⟩
lemma z1.get_add {d:ℕ} (hd:d≤12) {t:z1} (ht:z1.wf d t)
  {i j:ℕ} (hi:i<2^d) (hj:j<2^d) (w:ℕ) :
  z1.get d (z1.add d t i w) j=z1.get d t j+if j=i then w else 0:=by
 induction d generalizing t i j with
 | zero =>
  cases t with
  | node _ _=>exact False.elim ht
  | leaf v =>
   have fr:i=0:=by omega
   have vh:j=0:=by omega
   subst fr;subst vh;simp[z1.add,z1.get]
 | succ d ih =>
  cases t with
  | leaf _=>exact False.elim ht
  | node l r =>
   have h0:rF d=2^d:=qD (by omega)
   simp only[z1.add,h0,z1.get]
   by_cases cc:i<2^d <;> by_cases cb:j<2^d
   ·rw[Qf cc,z1.get,Qf cb,Qf cb]
    exact ih (by omega) ht.1 cc cb
   ·rw[Qf cc,z1.get,Qe cb,Qe cb]
    have a6:j≠i:=by omega
    simp[a6]
   ·rw[Qe cc,z1.get,Qf cb,Qf cb]
    have a6:j≠i:=by omega
    simp[a6]
   ·rw[Qe cc,z1.get,Qe cb,Qe cb]
    have mz:i-2^d<2^d:=by rw[pow_succ'] at hi;omega
    have vf:j-2^d<2^d:=by rw[pow_succ'] at hj;omega
    rw[ih (by omega) ht.2 mz vf]
    have h1:(j-2^d=i-2^d)↔ (j=i):=by omega
    simp[h1]
lemma z1.ofListGo_spec (defVal:ℕ):∀ (d:ℕ) (xs:List ℕ),
  z1.wf d (z1.ofListGo defVal d xs).1 ∧
  (z1.ofListGo defVal d xs).2=xs.drop (2^d) ∧
  ∀ i<2^d,z1.get d (z1.ofListGo defVal d xs).1 i=xs.getD i defVal:=by
 intro d
 induction d with
 | zero =>
  intro xs
  cases xs with
  | nil =>
   refine ⟨trivial,rfl,λ i hi↦ ?_⟩;have fr:i=0:=by omega
   subst fr;rfl
  | cons x xs' =>
   refine ⟨trivial,rfl,λ i hi↦ ?_⟩;have fr:i=0:=by omega
   subst fr;rfl
 | succ d ih =>
  intro xs;simp only[z1.ofListGo];have h1:=ih xs;have h2:=ih (z1.ofListGo defVal d xs).2;refine ⟨⟨h1.1,h2.1⟩,?_,?_⟩
  ·rw[h2.2.1,h1.2.1,List.drop_drop,<-two_mul,<-pow_succ']
  ·intro i hi
   simp only[z1.get]
   by_cases cc:i<2^d
   ·rw[Qf cc];exact h1.2.2 i cc
   ·rw[Qe cc]
    have mz:i-2^d<2^d:=by rw[pow_succ'] at hi;omega
    rw[h2.2.2 (i-2^d) mz,h1.2.1];simp only[List.getD_eq_getElem?_getD,List.getElem?_drop];have a5:2^d+(i-2^d)=i:=by omega
    rw[a5]
lemma z1.ofList_wf (d defVal:ℕ) (xs:List ℕ) :
  z1.wf d (z1.ofList d defVal xs):=(z1.ofListGo_spec defVal d xs).1
lemma z1.get_ofList (d defVal:ℕ) (xs:List ℕ) {i:ℕ} (hi:i<2^d) :
  z1.get d (z1.ofList d defVal xs) i=xs.getD i defVal :=
 (z1.ofListGo_spec defVal d xs).2.2 i hi
lemma z1.zipDotFloor_spec:∀ (d:ℕ) (t1 t2:z1),
  z1.wf d t1→ z1.wf d t2→ ∀ acc:ℕ,
  (z1.zipDotFloor t1 t2 acc:R)/sR ≤
   (acc:R)/sR +
    ∑ i∈range (2^d),((z1.get d t1 i:R)/sR)*((z1.get d t2 i:R)/sR):=by
 have hS:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 intro d
 induction d with
 | zero =>
  intro t1 t2 h1 h2 acc
  cases t1 with
  | node _ _=>exact False.elim h1
  | leaf a1 =>
   cases t2 with
   | node _ _=>exact False.elim h2
   | leaf a2 =>
    simp only[z1.zipDotFloor,z1.get,pow_zero,Finset.range_one,sum_singleton,Nat.cast_add,add_div];have h3:=Qb (zJ (a1*a2) S_sc) hS.le;rw[Nat.cast_mul] at h3;have a5:((a1:R)*(a2:R)/sR)/sR=((a1:R)/sR)*((a2:R)/sR):=by ring
    linarith
 | succ d ih =>
  intro t1 t2 h1 h2 acc
  cases t1 with
  | leaf _=>exact False.elim h1
  | node l1 r1 =>
   cases t2 with
   | leaf _=>exact False.elim h2
   | node l2 r2 =>
    simp only[z1.zipDotFloor];have hL:=ih l1 l2 h1.1 h2.1 acc;have hR:=ih r1 r2 h1.2 h2.2 (z1.zipDotFloor l1 l2 acc);have tm:∑ i∈range (2^(d+1)),
      ((z1.get (d+1) (.node l1 r1) i:R)/sR) *
       ((z1.get (d+1) (.node l2 r2) i:R)/sR) =
      (∑ i∈range (2^d),((z1.get d l1 i:R)/sR)*((z1.get d l2 i:R)/sR)) +
      (∑ i∈range (2^d),((z1.get d r1 i:R)/sR)*((z1.get d r2 i:R)/sR)):=by
     rw[pow_succ',two_mul,XO]
     congr 1
     ·refine Qs rfl λ i hi↦ ?_
      have na : i<2^d:=mem_range.1 hi;simp[z1.get,na]
     ·refine Qs rfl λ i _↦ ?_
      have h0 : ¬ (2^d+i<2^d):=by omega
      simp[z1.get,h0]
    linarith
lemma z1.zipDotCeil2_spec:∀ (d:ℕ) (t1 t2 tb:z1),
  z1.wf d t1→ z1.wf d t2→ z1.wf d tb→ ∀ acc1 acc2:ℕ,
  (acc1:R)/sR +
   ∑ i∈range (2^d),((z1.get d t1 i:R)/sR)*((z1.get d tb i:R)/sR) ≤
   ((z1.zipDotCeil2 t1 t2 tb acc1 acc2).1:R)/sR ∧
  (acc2:R)/sR +
   ∑ i∈range (2^d),((z1.get d t2 i:R)/sR)*((z1.get d tb i:R)/sR) ≤
   ((z1.zipDotCeil2 t1 t2 tb acc1 acc2).2:R)/sR:=by
 have hS:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h3:0<S_sc:=by unfold S_sc;norm_num
 intro d
 induction d with
 | zero =>
  intro t1 t2 tb h1 h2 hb acc1 acc2
  cases t1 with
  | node _ _=>exact False.elim h1
  | leaf a1 =>
   cases t2 with
   | node _ _=>exact False.elim h2
   | leaf a2 =>
    cases tb with
    | node _ _=>exact False.elim hb
    | leaf b =>
     simp only[z1.zipDotCeil2,z1.get,pow_zero,Finset.range_one,sum_singleton,Nat.cast_add,add_div];constructor
     ·have hc:=Qb (z8 (a:=a1*b) h3) hS.le
      rw[Nat.cast_mul] at hc;have a5:((a1:R)*(b:R)/sR)/sR=((a1:R)/sR)*((b:R)/sR):=by ring
      linarith
     ·have hc:=Qb (z8 (a:=a2*b) h3) hS.le
      rw[Nat.cast_mul] at hc;have a5:((a2:R)*(b:R)/sR)/sR=((a2:R)/sR)*((b:R)/sR):=by ring
      linarith
 | succ d ih =>
  intro t1 t2 tb h1 h2 hb acc1 acc2
  cases t1 with
  | leaf _=>exact False.elim h1
  | node l1 r1 =>
   cases t2 with
   | leaf _=>exact False.elim h2
   | node l2 r2 =>
    cases tb with
    | leaf _=>exact False.elim hb
    | node lb rb =>
     simp only[z1.zipDotCeil2];have hL:=ih l1 l2 lb h1.1 h2.1 hb.1 acc1 acc2;set p:=z1.zipDotCeil2 l1 l2 lb acc1 acc2;have hR:=ih r1 r2 rb h1.2 h2.2 hb.2 p.1 p.2;have h0:∀ (la ra:z1),
       ∑ i∈range (2^(d+1)),
        ((z1.get (d+1) (.node la ra) i:R)/sR) *
         ((z1.get (d+1) (.node lb rb) i:R)/sR) =
       (∑ i∈range (2^d),((z1.get d la i:R)/sR)*((z1.get d lb i:R)/sR)) +
       (∑ i∈range (2^d),((z1.get d ra i:R)/sR)*((z1.get d rb i:R)/sR)):=by
      intro la ra;rw[pow_succ',two_mul,XO]
      congr 1
      ·refine Qs rfl λ i hi↦ ?_
       have na : i<2^d:=mem_range.1 hi;simp[z1.get,na]
      ·refine Qs rfl λ i _↦ ?_
       have h4 : ¬ (2^d+i<2^d):=by omega
       simp[z1.get,h4]
     exact ⟨by linarith [h0 l1 r1],by linarith [h0 l2 r2]⟩
end Soundness5C
section Soundness5E
open scoped Classical
lemma qC (xs:List ℕ) (acc:ℕ):sM xs acc=acc+xs.sum:=by
 induction xs generalizing acc with
 | nil=>simp[sM]
 | cons x xs ih =>
  simp only[sM,List.sum_cons];rw[ih (acc+x)];omega
lemma uV (xs:List ℕ) :
  (yV xs).length=xs.length ∧
  ∀ k< xs.length,(yV xs)[k]! = (xs.drop k).sum:=by
 have m3:∀ (rest acc:List ℕ) (s:ℕ),
   (yV.go rest s acc).length=rest.length+acc.length ∧
   (∀ k< rest.length,(yV.go rest s acc)[k]! = s+(rest.take (rest.length-k)).sum) ∧
   (∀ k≥ rest.length,(yV.go rest s acc)[k]! = acc[k-rest.length]!):=by
  intro rest
  induction rest with
  | nil =>
   intro acc s;refine ⟨by simp[yV.go],λ k hk↦ by simp at hk,λ k _↦ by simp[yV.go]⟩
  | cons x rest ih =>
   intro acc s;simp only[yV.go];have h:=ih ((s+x) :: acc) (s+x);refine ⟨by simp[h.1];omega,?_,?_⟩
   ·intro k hk
    simp only[List.length_cons] at hk ⊢
    by_cases k5:k< rest.length
    ·rw[h.2.1 k k5]
     have h1:rest.length+1-k=(rest.length-k)+1:=by omega
     rw[h1,List.take_succ_cons,List.sum_cons];omega
    ·have h4:k=rest.length:=by omega
     subst h4;rw[h.2.2 rest.length (Qp _)];simp only[Nat.sub_self,List.getElem!_eq_getElem?_getD,List.getElem?_cons_zero,Option.getD_some];have h1:rest.length+1-rest.length=1:=by omega
     rw[h1];simp
   ·intro k hk
    simp only[List.length_cons] at hk ⊢;rw[h.2.2 k (by omega)]
    have h3:k-rest.length=(k-(rest.length+1))+1:=by omega
    rw[h3];simp only[List.getElem!_eq_getElem?_getD,List.getElem?_cons_succ]
 have h0:=m3 xs.reverse [] 0;refine ⟨by simpa [yV] using h0.1,λ k hk↦ ?_⟩
 unfold yV;rw[h0.2.1 k (by simpa using hk)]
 simp only[zero_add,List.length_reverse];have h2:xs.reverse.take (xs.length-k)=(xs.drop k).reverse:=by
  rw[List.reverse_drop]
 rw[h2,List.sum_reverse]
lemma xS (xs:List ℕ) (k:ℕ) :
  (xs.drop k).sum=∑ j∈Ico k xs.length,xs[j]!:=by
 induction xs generalizing k with
 | nil=>simp
 | cons x xs ih =>
  cases k with
  | zero =>
   simp only[List.drop_zero,List.sum_cons,List.length_cons];have h1:Ico 0 (xs.length+1)=insert 0 ((Ico 0 xs.length).image (·+1)):=by
    ext j;simp only[mem_Ico,mem_insert,mem_image];constructor
    ·intro hj
     cases j with
     | zero=>left;rfl
     | succ j'=>right;exact ⟨j',⟨Nat.zero_le _,by omega⟩,rfl⟩
    ·rintro (rfl | ⟨j',bh,rfl⟩) <;> omega
   rw[h1,QB (by simp),sum_image (by intro a _ b _ h;dsimp only at h;omega)]
   have h0:(x :: xs)[0]! = x:=rfl;have h2:∀ j:ℕ,(x :: xs)[j+1]! = xs[j]!:=fun _=>rfl;rw[h0];simp_rw[h2];rw[<-ih 0];simp
  | succ k' =>
   simp only[List.drop_succ_cons,List.length_cons];rw[ih k'];have h1:Ico (k'+1) (xs.length+1)=(Ico k' xs.length).image (·+1):=by
    ext j;simp only[mem_Ico,mem_image];constructor
    ·intro hj;exact ⟨j-1,⟨by omega,by omega⟩,by omega⟩
    ·rintro ⟨j',bh,rfl⟩;omega
   rw[h1,sum_image (by intro a _ b _ h;dsimp only at h;omega)]
   refine Qs rfl λ j _↦ ?_;simp only[List.getElem!_eq_getElem?_getD,List.getElem?_cons_succ]
lemma sH (as bs:List ℕ) (acc:ℕ) :
  y4.dot as bs acc =
   acc+∑ j∈range (min as.length bs.length),as[j]!*bs[j]!:=by
 induction as generalizing bs acc with
 | nil=>simp[y4.dot]
 | cons a as ih =>
  cases bs with
  | nil=>simp[y4.dot]
  | cons b bs =>
   simp only[y4.dot,List.length_cons];rw[ih bs (acc+a*b)];have h0:min (as.length+1) (bs.length+1)=min as.length bs.length+1:=by omega
   rw[h0,Finset.sum_range_succ'];simp only[List.getElem!_eq_getElem?_getD,List.getElem?_cons_zero,List.getElem?_cons_succ,Option.getD_some];omega
lemma uH (r ws:List ℕ) :
  (y4 r ws).length=r.length ∧
  ∀ k< r.length,
   (y4 r ws)[k]! =
    ∑ d∈Icc 1 (min k ws.length),r[k-d]!*ws[d-1]!:=by
 set m:=ws.length;have m3:∀ (xs win acc:List ℕ) (idx:ℕ),
   xs=r.drop idx→ idx≤ r.length →
   win.length=min idx m →
   (∀ j< win.length,win[j]! = r[idx-1 - j]!) →
   acc.length=idx →
   (∀ i< idx,acc[idx-1 - i]! =
    ∑ j∈range (min i m),r[i-1 - j]!*ws[j]!) →
   (y4.go ws m xs win acc).length=r.length ∧
   ∀ k< r.length,(y4.go ws m xs win acc)[k]! =
    ∑ j∈range (min k m),r[k-1 - j]!*ws[j]!:=by
  intro xs
  induction xs with
  | nil =>
   intro win acc idx ce rr _ _ d3 i8;have h4:idx=r.length:=by
    have h6:=congrArg List.length ce;simp only[List.length_nil,Zz] at h6;omega
   subst h4;simp only[y4.go,List.length_reverse,d3];refine ⟨trivial,λ k hk↦ ?_⟩;have h9:acc.reverse[k]! = acc[acc.length-1 - k]!:=by
    simp only[List.getElem!_eq_getElem?_getD,List.getElem?_reverse (by omega:k< acc.length)]
   rw[h9,d3];exact i8 k hk
  | cons x xs ih =>
   intro win acc idx ce rr bd km d3 i8;have h3:idx< r.length:=by
    have h6:=congrArg List.length ce;simp only[List.length_cons,Zz] at h6;omega
   have h7:x=r[idx]!:=by
    have h0:=congrArg (λ l↦ l[0]!) ce;simp only[List.getElem!_eq_getElem?_getD,List.getElem?_cons_zero,List.getElem?_drop,
     add_zero,Option.getD_some] at h0
    rw[h0];simp only[List.getElem!_eq_getElem?_getD,List.getElem?_eq_getElem h3,Option.getD_some]
   have h5:xs=r.drop (idx+1):=by
    have th:=congrArg List.tail ce
    simpa [X6] using th
   have hc:y4.dot win ws 0=∑ j∈range (min idx m),r[idx-1 - j]!*ws[j]!:=by
    rw[sH,zero_add,bd,show min (min idx m) ws.length=min idx m by dsimp only[m];omega]
    refine Qs rfl λ j hj↦ ?_;have bh : j< win.length:=by rw[bd];exact mem_range.1 hj
    rw[km j bh]
   simp only[y4.go];refine ih ((x :: win).take m) (y4.dot win ws 0 :: acc) (idx+1) h5 (by omega) ?_ ?_ ?_ ?_
   ·rw[Xv,List.length_cons,bd];omega
   ·intro j hj
    have vd:j< m:=by rw[Xv,List.length_cons,bd] at hj;omega
    have vg:j<(x :: win).length:=by rw[Xv] at hj;omega
    have kt:((x :: win).take m)[j]! = (x :: win)[j]!:=by
     simp only[List.getElem!_eq_getElem?_getD,List.getElem?_take_of_lt vd]
    rw[kt]
    cases j with
    | zero =>
     simp only[Nat.add_sub_cancel,Nat.sub_zero];exact h7
    | succ j' =>
     have fh:(x :: win)[j'+1]! = win[j']!:=rfl;rw[fh,Nat.add_sub_cancel,show idx-(j'+1)=idx-1 - j' by omega]
     have bh : j' < win.length:=by simp only[List.length_cons] at vg;omega
     exact km j' bh
   ·simp[d3]
   ·intro i hi
    by_cases a8:i< idx
    ·have ha:idx+1-1 - i=(idx-1 - i)+1:=by omega
     rw[ha];have fh:(y4.dot win ws 0 :: acc)[idx-1 - i+1]! = acc[idx-1 - i]!:=rfl;rw[fh];exact i8 i a8
    ·have hb:i=idx:=by omega
     subst hb;simp only[Nat.add_sub_cancel,Nat.sub_self];exact hc
 have h0:=m3 r [] [] 0 (by simp) (Nat.zero_le _) (by simp) (by simp) rfl (by simp)
 unfold y4;dsimp only;refine ⟨h0.1,λ k hk↦ ?_⟩;rw[h0.2 k hk];symm;refine ZP (λ d _↦ d-1) ?_ ?_ ?_ ?_
 ·intro d hd;simp only[mem_Icc] at hd;exact mem_range.2 (by dsimp only[m];omega)
 ·intro d1 h1 d2 h2 a5;simp only[mem_Icc] at h1 h2;omega
 ·intro j hj;refine ⟨j+1,mem_Icc.2 ⟨by omega,by have:=mem_range.1 hj;dsimp only[m] at this;omega⟩,by omega⟩
 ·intro d hd;simp only[mem_Icc] at hd
  have h8:k-1 - (d-1)=k-d:=by omega
  rw[h8]
lemma r9 {d p0 p1 den cap:ℕ} (zd:0< den)
  (r:List ℕ) (ah:r.length≤ cap+1) (ov:ℕ) :
  let res:=yC d p0 p1 den cap r ov
  res.1.length=min (cap+1) (r.length+d) ∧
  (∀ k< res.1.length,
   res.1[k]! = z2
    ((if k< r.length then r[k]! else 0)*p0 +
     (if d≤ k∧k-d< r.length then r[k-d]! else 0)*p1) den) ∧
  res.2=ov+z2 ((r.drop (res.1.length-d)).sum*p1) den:=by
 have h9:z2 0 den=0:=by
  unfold z2;rw[zero_add];exact Wh (by omega)
 have h2:∀ (l:List ℕ) (i:ℕ) (a:ℕ) (as' : List ℕ),
   l.drop i=a :: as'→ i< l.length∧a=l[i]!∧as'=l.drop (i+1):=by
  intro l i a as' h;have h8:=congrArg List.length h;simp only[Zz,List.length_cons] at h8;have hc:i< l.length:=by omega
  have ha:a=l[i]!:=by
   have h0:=congrArg (λ x↦ x[0]!) h;simp only[List.getElem!_eq_getElem?_getD,List.getElem?_drop,add_zero,
    List.getElem?_cons_zero,Option.getD_some] at h0
   rw[<-h0];simp only[List.getElem!_eq_getElem?_getD,List.getElem?_eq_getElem hc,Option.getD_some]
  have m8 : as'=l.drop (i+1):=by
   have ht:=congrArg List.tail h
   simpa [X6] using ht.symm
  exact ⟨hc,ha,m8⟩
 have h6:∀ (l:List ℕ) (i:ℕ),l.drop i=[]→ l.length≤ i:=by
  intro l i h;have h8:=congrArg List.length h;simp only[Zz,List.length_nil] at h8;omega
 let val (k:ℕ):ℕ :=
  z2 ((if k< r.length then r[k]! else 0)*p0 +
   (if d≤ k∧k-d< r.length then r[k-d]! else 0)*p1) den
 have m3:∀  (capRem idx bidx rem:ℕ) (as bs acc:List ℕ),
   as=r.drop idx→ bs=r.drop bidx →
   idx+capRem=cap+1 →
   idx≤ r.length+d →
   idx+rem=d+bidx →
   (rem=0∨bidx=0) →
   acc.length=idx →
   (∀ k< idx,acc[idx-1 - k]! = val k) →
   let g:=yC.go p0 p1 den as bs rem capRem acc
   g.1.length=min (cap+1) (r.length+d) ∧
   (∀ k< g.1.length,g.1[k]! = val k) ∧
   g.2=r.drop (g.1.length-d):=by
  intro capRem
  induction capRem with
  | zero =>
   intro idx bidx rem as bs acc p6 o1 bq cq gk cx d3 i8;simp only[yC.go,List.length_reverse,d3];have h3:idx=cap+1:=by omega
   have h7:min (cap+1) (r.length+d)=idx:=by omega
   refine ⟨h7.symm,λ k hk↦ ?_,?_⟩
   ·have h5:acc.reverse[k]! = acc[acc.length-1 - k]!:=by
     simp only[List.getElem!_eq_getElem?_getD,List.getElem?_reverse (by omega:k< acc.length)]
    rw[h5,d3];exact i8 k (by omega)
   ·rw[o1]
    have hb:bidx=idx-d:=by rcases cx with rfl | rfl <;> omega
    rw[hb]
  | succ c ih =>
   intro idx bidx rem as bs acc p6 o1 bq cq gk cx d3 i8;have h1:∀ v:ℕ,v=val idx →
     (v :: acc).length=idx+1∧∀ k< idx+1,(v :: acc)[idx+1-1 - k]! = val k:=by
    intro v hv;refine ⟨by simp[d3],λ k hk↦ ?_⟩
    by_cases a8:k< idx
    ·have he:idx+1-1 - k=(idx-1 - k)+1:=by omega
     rw[he]
     simpa only [List.getElem!_eq_getElem?_getD,List.getElem?_cons_succ] using i8 k a8
    ·have hf:k=idx:=by omega
     subst hf;simp only[Nat.add_sub_cancel,Nat.sub_self,List.getElem!_eq_getElem?_getD,
      List.getElem?_cons_zero,Option.getD_some,hv]
   cases as with
   | cons a as' =>
    obtain ⟨an,ap,m8⟩:=h2 r idx a as' p6.symm
    cases rem with
    | succ k =>
     simp only[yC.go];have bk:bidx=0:=by rcases cx with h | h;omega;exact h
     have hv:z2 (a*p0) den=val idx:=by
      dsimp only[val];rw[Qf an,Qe (by omega),zero_mul,add_zero,ap]
     have hp:=h1 _ hv;exact ih (idx+1) bidx k as' bs (z2 (a*p0) den :: acc) m8 o1 (by omega) (by omega) (by omega)
      (Or.inr bk) hp.1 hp.2
    | zero =>
     cases bs with
     | cons b bs' =>
      obtain ⟨ew,ao,br⟩:=h2 r bidx b bs' o1.symm;simp only[yC.go];have hv:z2 (a*p0+b*p1) den=val idx:=by
       dsimp only[val];have du:d≤ idx:=by omega
       have h4:idx-d=bidx:=by omega
       rw[Qf an,Qf ⟨du,by omega⟩,ap,h4,ao]
      have hp:=h1 _ hv;exact ih (idx+1) (bidx+1) 0 as' bs' (z2 (a*p0+b*p1) den :: acc) m8 br
       (by omega) (by omega) (by omega) (Or.inl rfl) hp.1 hp.2
     | nil =>
      have hd:=h6 r bidx o1.symm;simp only[yC.go];have hv:z2 (a*p0) den=val idx:=by
       dsimp only[val];rw[Qf an,Qe (by omega),zero_mul,add_zero,ap]
      have hp:=h1 _ hv;exact ih (idx+1) (bidx+1) 0 as' [] (z2 (a*p0) den :: acc) m8
       (by symm;rw[QS];omega) (by omega) (by omega) (by omega) (Or.inl rfl) hp.1 hp.2
   | nil =>
    have pc:=h6 r idx p6.symm
    cases rem with
    | succ k =>
     simp only[yC.go];have bk:bidx=0:=by rcases cx with h | h;omega;exact h
     have hv:0=val idx:=by
      dsimp only[val];rw[Qe (by omega),Qe (by omega)];simp[h9]
     have hp:=h1 _ hv;exact ih (idx+1) bidx k [] bs (0 :: acc)
      (by symm;rw[QS];omega) o1 (by omega) (by omega) (by omega) (Or.inr bk) hp.1 hp.2
    | zero =>
     cases bs with
     | cons b bs' =>
      obtain ⟨ew,ao,br⟩:=h2 r bidx b bs' o1.symm;simp only[yC.go];have hv:z2 (b*p1) den=val idx:=by
       dsimp only[val];have du:d≤ idx:=by omega
       have h4:idx-d=bidx:=by omega
       rw[Qe (by omega),Qf ⟨du,by omega⟩,zero_mul,zero_add,h4,ao]
      have hp:=h1 _ hv;exact ih (idx+1) (bidx+1) 0 [] bs' (z2 (b*p1) den :: acc)
       (by symm;rw[QS];omega) br (by omega) (by omega) (by omega) (Or.inl rfl) hp.1 hp.2
     | nil =>
      have hd:=h6 r bidx o1.symm;simp only[yC.go,List.length_reverse,d3];have h3:idx=r.length+d:=by omega
      have h7:min (cap+1) (r.length+d)=idx:=by omega
      refine ⟨h7.symm,λ k hk↦ ?_,?_⟩
      ·have h5:acc.reverse[k]! = acc[acc.length-1 - k]!:=by
        simp only[List.getElem!_eq_getElem?_getD,List.getElem?_reverse (by omega:k< acc.length)]
       rw[h5,d3];exact i8 k (by omega)
      ·symm;rw[QS];omega
 have h0:=m3 (cap+1) 0 0 d r r [] rfl rfl (by omega) (Nat.zero_le _) (by omega) (Or.inr rfl) rfl (by simp)
 dsimp only[yC];refine ⟨h0.1,h0.2.1,?_⟩;rw[qC,zero_add,h0.2.2]
lemma uW {d p0 p1 den cap:ℕ} (r:List ℕ) (ah:r.length≤ cap+1) :
  let out:=zZ d p0 p1 den cap r
  out.length=min (cap+1) (r.length+d) ∧
  ∀ k< out.length,
   out[k]! =
    ((if k< r.length then r[k]! else 0)*p0 +
     (if d≤ k∧k-d< r.length then r[k-d]! else 0)*p1)/den:=by
 have h2:∀ (l:List ℕ) (i:ℕ) (a:ℕ) (as' : List ℕ),
   l.drop i=a :: as'→ i< l.length∧a=l[i]!∧as'=l.drop (i+1):=by
  intro l i a as' h;have h8:=congrArg List.length h;simp only[Zz,List.length_cons] at h8;have h9:i< l.length:=by omega
  have ha:a=l[i]!:=by
   have h0:=congrArg (λ x↦ x[0]!) h;simp only[List.getElem!_eq_getElem?_getD,List.getElem?_drop,add_zero,
    List.getElem?_cons_zero,Option.getD_some] at h0
   rw[<-h0];simp only[List.getElem!_eq_getElem?_getD,List.getElem?_eq_getElem h9,Option.getD_some]
  have m8 : as'=l.drop (i+1):=by
   have ht:=congrArg List.tail h
   simpa [X6] using ht.symm
  exact ⟨h9,ha,m8⟩
 have h6:∀ (l:List ℕ) (i:ℕ),l.drop i=[]→ l.length≤ i:=by
  intro l i h;have h8:=congrArg List.length h;simp only[Zz,List.length_nil] at h8;omega
 let val (k:ℕ):ℕ :=
  ((if k< r.length then r[k]! else 0)*p0 +
   (if d≤ k∧k-d< r.length then r[k-d]! else 0)*p1)/den
 have m3:∀  (capRem idx bidx rem:ℕ) (as bs acc:List ℕ),
   as=r.drop idx→ bs=r.drop bidx →
   idx+capRem=cap+1 →
   idx≤ r.length+d →
   idx+rem=d+bidx →
   (rem=0∨bidx=0) →
   acc.length=idx →
   (∀ k< idx,acc[idx-1 - k]! = val k) →
   let out:=zZ.go p0 p1 den as bs rem capRem acc
   out.length=min (cap+1) (r.length+d) ∧
   ∀ k< out.length,out[k]! = val k:=by
  intro capRem
  induction capRem with
  | zero =>
   intro idx bidx rem as bs acc p6 o1 bq cq gk cx d3 i8;simp only[zZ.go,List.length_reverse,d3];have h3:idx=cap+1:=by omega
   have h7:min (cap+1) (r.length+d)=idx:=by omega
   refine ⟨h7.symm,λ k hk↦ ?_⟩;have h5:acc.reverse[k]! = acc[acc.length-1 - k]!:=by
    simp only[List.getElem!_eq_getElem?_getD,List.getElem?_reverse (by omega:k< acc.length)]
   rw[h5,d3];exact i8 k (by omega)
  | succ c ih =>
   intro idx bidx rem as bs acc p6 o1 bq cq gk cx d3 i8;have h1:∀ v:ℕ,v=val idx →
     (v :: acc).length=idx+1∧∀ k< idx+1,(v :: acc)[idx+1-1 - k]! = val k:=by
    intro v hv;refine ⟨by simp[d3],λ k hk↦ ?_⟩
    by_cases a8:k< idx
    ·have hc:idx+1-1 - k=(idx-1 - k)+1:=by omega
     rw[hc]
     simpa only [List.getElem!_eq_getElem?_getD,List.getElem?_cons_succ] using i8 k a8
    ·have hd:k=idx:=by omega
     subst hd;simp only[Nat.add_sub_cancel,Nat.sub_self,List.getElem!_eq_getElem?_getD,
      List.getElem?_cons_zero,Option.getD_some,hv]
   cases as with
   | cons a as' =>
    obtain ⟨an,ap,m8⟩:=h2 r idx a as' p6.symm
    cases rem with
    | succ k =>
     simp only[zZ.go];have bk:bidx=0:=by rcases cx with h | h;omega;exact h
     have hv:a*p0/den=val idx:=by
      dsimp only[val];rw[Qf an,Qe (by omega),zero_mul,add_zero,ap]
     have hp:=h1 _ hv;exact ih (idx+1) bidx k as' bs ((a*p0/den) :: acc) m8 o1 (by omega) (by omega) (by omega)
      (Or.inr bk) hp.1 hp.2
    | zero =>
     cases bs with
     | cons b bs' =>
      obtain ⟨ew,ao,br⟩:=h2 r bidx b bs' o1.symm;simp only[zZ.go];have hv:(a*p0+b*p1)/den=val idx:=by
       dsimp only[val];have du:d≤ idx:=by omega
       have h4:idx-d=bidx:=by omega
       rw[Qf an,Qf ⟨du,by omega⟩,ap,h4,ao]
      have hp:=h1 _ hv;exact ih (idx+1) (bidx+1) 0 as' bs' (((a*p0+b*p1)/den) :: acc) m8 br
       (by omega) (by omega) (by omega) (Or.inl rfl) hp.1 hp.2
     | nil =>
      have hb:=h6 r bidx o1.symm;simp only[zZ.go];have hv:a*p0/den=val idx:=by
       dsimp only[val];rw[Qf an,Qe (by omega),zero_mul,add_zero,ap]
      have hp:=h1 _ hv;exact ih (idx+1) (bidx+1) 0 as' [] ((a*p0/den) :: acc) m8
       (by symm;rw[QS];omega) (by omega) (by omega) (by omega) (Or.inl rfl) hp.1 hp.2
   | nil =>
    have pc:=h6 r idx p6.symm
    cases rem with
    | succ k =>
     simp only[zZ.go];have bk:bidx=0:=by rcases cx with h | h;omega;exact h
     have hv:0=val idx:=by
      dsimp only[val];rw[Qe (by omega),Qe (by omega)];simp
     have hp:=h1 _ hv;exact ih (idx+1) bidx k [] bs (0 :: acc)
      (by symm;rw[QS];omega) o1 (by omega) (by omega) (by omega) (Or.inr bk) hp.1 hp.2
    | zero =>
     cases bs with
     | cons b bs' =>
      obtain ⟨ew,ao,br⟩:=h2 r bidx b bs' o1.symm;simp only[zZ.go];have hv:b*p1/den=val idx:=by
       dsimp only[val];have du:d≤ idx:=by omega
       have h4:idx-d=bidx:=by omega
       rw[Qe (by omega),Qf ⟨du,by omega⟩,zero_mul,zero_add,h4,ao]
      have hp:=h1 _ hv;exact ih (idx+1) (bidx+1) 0 [] bs' ((b*p1/den) :: acc)
       (by symm;rw[QS];omega) br (by omega) (by omega) (by omega) (Or.inl rfl) hp.1 hp.2
     | nil =>
      have hb:=h6 r bidx o1.symm;simp only[zZ.go,List.length_reverse,d3];have h3:idx=r.length+d:=by omega
      have h7:min (cap+1) (r.length+d)=idx:=by omega
      refine ⟨h7.symm,λ k hk↦ ?_⟩;have h5:acc.reverse[k]! = acc[acc.length-1 - k]!:=by
       simp only[List.getElem!_eq_getElem?_getD,List.getElem?_reverse (by omega:k< acc.length)]
      rw[h5,d3];exact i8 k (by omega)
 exact m3 (cap+1) 0 0 d r r [] rfl rfl (by omega) (Nat.zero_le _) (by omega) (Or.inr rfl) rfl (by simp)
def xA (S:E) (r:ℕ):ℕ :=
 ∑ p∈S,if p ∣ r then xF p 12000 else 0
def zS (S:E) (r:ℕ):ℕ :=
 ∑ p∈S,if p ∣ r then x5 p 4000 else 0
lemma rP {S:E} (hS:∀ p∈S,p.Prime) {r:ℕ}
  (b9:z3 S r) (b3:Squarefree r) :
  g r≤ exp ((xA S r:R)/12000):=by
 rw[uG hS b9 b3];have h1:∀ p∈S,
   (if p ∣ r then (1+1/(p:R)) else 1) ≤
    exp (((if p ∣ r then xF p 12000 else 0:ℕ):R)/12000):=by
  intro p hp;split_ifs
  ·have f0:2≤ p:=(hS p hp).two_le
   have hl:=tY f0 (by norm_num:0<12000)
   have h0:(0:R)<1+1/(p:R):=by positivity
   calc 1+1/(p:R)=exp (log (1+1/(p:R))):=(Zx h0).symm
     _≤ exp ((xF p 12000:R)/12000):=Q2.2 hl
  ·simp
 calc ∏ p∈S,(if p ∣ r then (1+1/(p:R)) else 1)
     ≤ ∏ p∈S,exp (((if p ∣ r then xF p 12000 else 0:ℕ):R)/12000) :=
       Z7 (λ _ _↦ by split_ifs <;> positivity) h1
   _=exp (∑ p∈S,(((if p ∣ r then xF p 12000 else 0:ℕ):R)/12000)) :=
       (ZZ _ _).symm
   _=exp ((xA S r:R)/12000):=by
       congr 1;unfold xA;rw[<-sum_div,Nat.cast_sum]
lemma zW {p:ℕ} (hp:p.Prime) (e:ℕ) :
  g (p^e)=((p:R)^(e+1)-1)/(((p:R)-1)*(p:R)^e):=by
 unfold g;rw[wO hp e];have f0:2≤ p:=hp.two_le;have bg:(2:R)≤(p:R):=by exact_mod_cast f0
 have b0:(0:R)<(p:R):=by linarith
 have c5:(0:R)<(p:R)-1:=by linarith
 have h0:(0:R)<(p:R)^e:=Q3 b0 e;have h2:=sP p e f0;have kd:((p:R)-1)*((∑ i∈range (e+1),p^i:ℕ):R)+1=(p:R)^(e+1):=by
  have h1:(((p-1:ℕ):R))=(p:R)-1:=by rw[Qj hp.one_le];simp
  have h3:(((p-1)*(∑ i∈range (e+1),p^i)+1:ℕ):R)=((p^(e+1):ℕ):R):=by
   exact_mod_cast h2
  rw[Nat.cast_add,Nat.cast_mul,h1,Nat.cast_one,Nat.cast_pow] at h3;exact h3
 rw[Nat.cast_pow,div_eq_div_iff h0.ne' (ZE c5 h0).ne'];nlinarith
lemma xY {p e:ℕ} (hp:p.Prime) (he:1≤ e) :
  1+1/(p:R)≤ g (p^e):=by
 have bg:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have b0:(0:R)<(p:R):=by linarith
 have h0:(0:R)<(p:R)-1:=by linarith
 have b4:(p:R)≤(p:R)^e:=by
  calc (p:R)=(p:R)^1:=(pow_one _).symm
    _≤(p:R)^e:=pow_le_pow_right₀ (by linarith) he
 have hg:=zW hp e;rw[hg];rw[le_div_iff₀ (ZE h0 (Q3 b0 e))];have h1:(1+1/(p:R))*(((p:R)-1)*(p:R)^e) =
   (p:R)^(e+1)-(p:R)^e/(p:R):=by
  rw[pow_succ];field_simp[b0.ne'];ring
 have h2:(1:R)≤(p:R)^e/(p:R):=by
  rw[Zb b0];exact b4
 linarith
lemma rQ {S:E} (hS:∀ p∈S,p.Prime) {r:ℕ}
  (b9:z3 S r) :
  exp ((zS S r:R)/4000)≤ g r:=by
 have be:r≠0:=b9.1.ne';have h4:r.primeFactors ⊆ S:=fun p hp =>
  b9.2 p (Nat.prime_of_mem_primeFactors hp) (Nat.dvd_of_mem_primeFactors hp)
 have h2:g r=∏ p∈S,(if p ∣ r then g (p^(r.factorization p)) else 1):=by
  have h1:g r=∏ p∈r.primeFactors,g (p^(r.factorization p)):=by
   have h3:=Xk be;have h6:∀ (T:E),(∀ p∈T,p.Prime) →
     g (∏ p∈T,p^(r.factorization p))=∏ p∈T,g (p^(r.factorization p)):=by
    intro T
    induction T using Finset.induction_on with
    | empty=>intro _;simp[r6]
    | @insert q t hq ih =>
     intro hT;have m9:=hT q (Qy q t);have fg : ∀ p∈t,p.Prime:=fun p hp=>hT p (Qu hp);rw[Q9 hq,Q9 hq];have h8:Nat.Coprime (q^r.factorization q) (∏ p∈t,p^r.factorization p) :=
      Za                     λ   p hp ↦
       Nat.Coprime.pow _ _ ((QC m9 (fg p hp)).2 (λ a5↦ hq (a5 ▸ hp)))
     rw[v6 h8,ih fg]
   conv_lhs=>rw[<-h3]
   rw[Finsupp.prod,Qd];exact h6 r.primeFactors (λ p hp↦ Nat.prime_of_mem_primeFactors hp)
  rw[h1,<-XY h4 (λ p _ hp↦ by simp[Nat.mem_primeFactors,be] at hp;rw[Qe (by tauto)])]
  refine ZW rfl λ p hp↦ by rw[Qf (Nat.dvd_of_mem_primeFactors hp)]
 rw[h2];have h7:∀ p∈S,
   exp (((if p ∣ r then x5 p 4000 else 0:ℕ):R)/4000) ≤
    if p ∣ r then g (p^(r.factorization p)) else 1:=by
  intro p hp;split_ifs with a7
  ·have h0:=hS p hp
   have m7:1≤ r.factorization p:=(h0.dvd_iff_one_le_factorization be).1 a7;have hl:=rW h0.two_le (by norm_num:0<4000)
   have h5:(0:R)<1+1/(p:R):=by positivity
   calc exp ((x5 p 4000:R)/4000)
       ≤ exp (log (1+1/(p:R))):=Q2.2 hl
     _=1+1/(p:R):=Zx h5
     _≤ g (p^(r.factorization p)):=xY h0 m7
  ·simp
 calc exp ((zS S r:R)/4000)
     = exp (∑ p∈S,(((if p ∣ r then x5 p 4000 else 0:ℕ):R)/4000)):=by
       congr 1;unfold zS;rw[<-sum_div,Nat.cast_sum]
   _=∏ p∈S,exp (((if p ∣ r then x5 p 4000 else 0:ℕ):R)/4000):=ZZ _ _
   _≤∏ p∈S,(if p ∣ r then g (p^(r.factorization p)) else 1) :=
       Z7 (λ _ _↦ (QG _).le) h7
lemma rC {p:ℕ} (f0:2≤ p) (ue:p≤800):1≤ x5 p 4000:=by
 unfold x5;have h1:9*p^3+6*p^2+3≤12*p^3+4*p:=by
  have ha:6*p^2≤3*p^3:=by nlinarith
  omega
 have h2:9*p^3≤12*p^3-6*p^2+4*p-3:=by omega
 have h0:12*p^4≤4000*(12*p^3-6*p^2+4*p-3):=by nlinarith
 exact XM h0 (by positivity)
lemma t0 {p q B:ℕ} (h:p≤ q):xB q B≤ xB p B:=by
 unfold xB;split_ifs <;> try omega
 all_goals exact Xi (by omega)
lemma s6 {S:E} (hS:∀ q∈S,q.Prime) {p cap:ℕ}
  (hp:p.Prime) (b5:p ∉ S)
  {r:List ℕ} (ah:r.length≤ cap+1) (ov:ℕ)
  (f3:∀   F:ℕ→ R,Monotone F→ (∀ k,0≤F k)→ (∀ k,F k≤1) →
   ∑' m:ℕ,z5 S m*(if Squarefree m then F (xA S m) else 0) ≤
    (ov:R)/sR+∑ j∈range r.length,((r[j]! : R)/sR)*F j) :
  let res:=yC (xF p 12000) (p*(p-1)) (p-1) (p*p) cap r ov
  res.1.length≤ cap+1 ∧
  (1≤ r.length→ 1≤ res.1.length) ∧
  ∀ F:ℕ→ R,Monotone F→ (∀ k,0≤F k)→ (∀ k,F k≤1) →
   ∑' m:ℕ,z5 (insert p S) m*(if Squarefree m then F (xA (insert p S) m) else 0) ≤
    (res.2:R)/sR+∑ j∈range res.1.length,((res.1[j]! : R)/sR)*F j:=by
 have hh:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have f0:2≤ p:=hp.two_le;have b0:(0:R)<(p:R):=by exact_mod_cast hp.pos
 set d:=xF p 12000;set p0:=p*(p-1);set p1:=p-1;set den:=p*p;have h0:0< den:=Qz hp.pos hp.pos;have h6:(0:R)<(den:R):=by exact_mod_cast h0
 have h9:=r9 (d:=d) (p0:=p0) (p1:=p1) (den:=den) (cap:=cap) h0 r ah ov;set res:=yC d p0 p1 den cap r ov;have h4:res.1.length=min (cap+1) (r.length+d):=h9.1;have h7:r.length≤ res.1.length:=by rw[h4];omega
 refine ⟨by rw[h4];exact X0 _ _,λ h1↦ by omega,?_⟩
 intro F gd cn bm
 let G:ℕ→ R:=fun k=>((p0:R)/(den:R))*F k+((p1:R)/(den:R))*F (k+d)
 have hb:(p0:R)/(den:R)=1-1/(p:R):=by
  dsimp only[p0,den];rw[Nat.cast_mul,Nat.cast_mul,Qj hp.one_le];push_cast;field_simp[b0.ne']
 have ha:(p1:R)/(den:R)=(1-1/(p:R))/(p:R):=by
  dsimp only[p1,den];rw[Nat.cast_mul,Qj hp.one_le];push_cast;field_simp[b0.ne']
 have ht:Monotone G:=by
  intro a b g5;dsimp only[G];have h1:=Qa (gd g5) (Ql (Qt p0) h6.le);have h2:=Qa (gd (QL g5 d)) (Ql (Qt p1) h6.le);linarith
 have ek:∀ k,0≤G k:=fun k=>by
  dsimp only[G];exact add_nonneg (Qh (by positivity) (cn k)) (Qh (by positivity) (cn _))
 have ej:∀ k,G k≤1:=fun k=>by
  dsimp only[G];have h1:=Qa (bm k) (Ql (Qt p0) h6.le);have h2:=Qa (bm (k+d)) (Ql (Qt p1) h6.le);have n6:(p0:R)/(den:R)+(p1:R)/(den:R)≤1:=by
   rw[hb,ha]
   have:(0:R)≤1/((p:R)^2):=by positivity
   have a5:1-1/(p:R)+(1-1/(p:R))/(p:R)=1-1/((p:R)^2):=by
    field_simp[b0.ne'];ring
   linarith
  linarith
 have h8:insert p S={p} ∪ S:=by ext x;simp
 have hv:Disjoint ({p}:E) S:=Qv.2 b5;have hi:∑' m:ℕ,z5 (insert p S) m*(if Squarefree m then F (xA (insert p S) m) else 0) =
   ∑' s:ℕ,z5 S s*(if Squarefree s then G (xA S s) else 0):=by
  rw[h8,y6 (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) hS hv
   (C:=1) (λ m↦ by split_ifs;exact cn _;exact Qp 0)
   (λ m↦ by split_ifs;exact bm _;exact Q4)]
  rw[zP p hp];have hn:∀ e:ℕ,
    ∑' s:ℕ,z5 S s*(if Squarefree (p^e*s) then F (xA ({p} ∪ S) (p^e*s)) else 0) =
     if e=0 then ∑' s:ℕ,z5 S s*(if Squarefree s then F (xA S s) else 0)
     else if e=1 then ∑' s:ℕ,z5 S s*(if Squarefree s then F (xA S s+d) else 0)
     else 0:=by
   intro e;have h5:∀ s:ℕ,z3 S s →
     xA ({p} ∪ S) (p^e*s)=(if e=0 then 0 else d)+xA S s:=by
    intro s hs;rw[<-h8,xA,QB b5];have h3 : ¬ p ∣ s:=fun h=>b5 (hs.2 p hp h);have h1:(if p ∣ p^e*s then d else 0)=if e=0 then 0 else d:=by
     cases e with
     | zero=>simp[h3]
     | succ e' =>
      have ho:p ∣ p^(e'+1)*s:=Qw (QY p (by omega)) s
      simp[ho]
    have h2:∑ q∈S,(if q ∣ p^e*s then xF q 12000 else 0)=xA S s:=by
     unfold xA;refine Qs rfl λ q hq↦ ?_;have g2:q≠p:=fun a5=>b5 (a5 ▸ hq);have hr:Nat.Coprime q (p^e):=Zu e ((QC (hS q hq) hp).2 g2);simp[hr.dvd_mul_left]
    dsimp only[d] at h1 ⊢;rw[h1,h2]
   rcases e with _ | _ | e'
   ·simp only[ite_true]
    congr 1;ext s
    by_cases hs:z3 S s
    ·rw[h5 s hs];simp
    ·simp[z5,hs]
   ·simp only[Z1,one_ne_zero,and_false,ite_false,ite_true]
    congr 1;ext s
    by_cases hs:z3 S s
    ·have h3 : ¬ p ∣ s:=fun h=>b5 (hs.2 p hp h)
     have hr:Nat.Coprime p s:=hp.coprime_iff_not_dvd.2 h3;have b3:Squarefree (p^1*s)↔ Squarefree s:=by
      rw[pow_one,Zp hr];simp[hp.squarefree]
     rw[h5 s hs];simp only[zero_add,one_ne_zero,ite_false,b3,add_comm]
    ·simp[z5,hs]
   ·simp only[Z1,one_ne_zero,and_false,ite_false,Nat.succ.injEq]
    rw[show (λ s:ℕ↦ z5 S s*if Squarefree (p^(e'+2)*s) then F (xA ({p} ∪ S) (p^(e'+2)*s)) else 0) =
      λ _↦ 0 by
     ext s;have hg : ¬ Squarefree (p^(e'+2)*s):=by
      intro b3;have ho:p*p ∣ p^(e'+2)*s:=by
       refine Qw ?_ s;rw[show e'+2=2+e' by omega,pow_add,sq]
       exact dvd_mul_right (p*p) _
      exact hp.ne_one (Nat.isUnit_iff.1 (b3 p ho))
     simp[hg]]
    exact tsum_zero
  simp_rw[hn];have hu:∀ e:ℕ,e ∉ ({0,1}:E) →
    (1-1/(p:R))/(p:R)^e *
     (if e=0 then ∑' s:ℕ,z5 S s*(if Squarefree s then F (xA S s) else 0)
      else if e=1 then ∑' s:ℕ,z5 S s*(if Squarefree s then F (xA S s+d) else 0)
      else 0)=0:=by
   intro e he;simp only[mem_insert,mem_singleton,XC] at he;simp[he.1,he.2]
  rw[ZF hu,X9 (by norm_num:(0:ℕ)≠1)]
  simp only[pow_zero,div_one,ite_true,pow_one,one_ne_zero,ite_false];have b8:=z9 hS (f:=fun s=>if Squarefree s then F (xA S s) else 0) (C:=1)
   (λ s↦ by split_ifs;exact cn _;exact Qp 0) (λ s↦ by split_ifs;exact bm _;exact Q4)
  have b7:=z9 hS (f:=fun s=>if Squarefree s then F (xA S s+d) else 0) (C:=1)
   (λ s↦ by split_ifs;exact cn _;exact Qp 0) (λ s↦ by split_ifs;exact bm _;exact Q4)
  rw[<-tsum_mul_left,<-tsum_mul_left,<-(b8.mul_left _).tsum_add (b7.mul_left _)]
  congr 1;ext s
  dsimp only[G];rw[hb,ha];split_ifs <;> ring
 rw[hi];refine (f3 G ht ek ej).trans ?_;have hx:∑ j∈range r.length,((r[j]! : R)/sR)*G j =
   (∑ j∈range r.length,((r[j]! : R)*(p0:R)/((den:R)*sR))*F j) +
   (∑ j∈range r.length,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d)):=by
  rw[<-sum_add_distrib];refine Qs rfl λ j _↦ ?_;dsimp only[G];ring
 rw[hx];set cut:=res.1.length-d;have sx:cut≤ r.length:=by dsimp only[cut];rw[h4];omega
 have hf:∑ j∈range r.length,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d) =
   (∑ j∈range cut,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d)) +
   (∑ j∈Ico cut r.length,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d)):=by
  have k4:range r.length=range cut ∪ Ico cut r.length:=by
   ext j;simp only[mem_union,mem_range,mem_Ico];omega
  rw[k4,sum_union (Qm.2 λ j h1 h2↦ by simp at h1 h2;omega)]
 rw[hf];have uj:∑ j∈Ico cut r.length,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d) ≤
   (z2 ((r.drop cut).sum*p1) den:R)/sR:=by
  calc ∑ j∈Ico cut r.length,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d)
      ≤ ∑ j∈Ico cut r.length,((r[j]! : R)*(p1:R)/((den:R)*sR))*1 :=
        QE λ j _↦ Qa (bm _) (by positivity)
    _=(((∑ j∈Ico cut r.length,r[j]!)*p1:ℕ):R)/(den:R)/sR:=by
        simp only[mul_one,Nat.cast_mul,Nat.cast_sum,sum_mul,sum_div];refine Qs rfl λ j _↦ by ring
    _=(((r.drop cut).sum*p1:ℕ):R)/(den:R)/sR:=by
        rw[<-xS]
    _≤(z2 ((r.drop cut).sum*p1) den:R)/sR :=
        Qb (z8 h0) hh.le
 have hm:∑ j∈range r.length,((r[j]! : R)*(p0:R)/((den:R)*sR))*F j =
   ∑ k∈range res.1.length,
    (((if k< r.length then r[k]! else 0:ℕ):R)*(p0:R)/((den:R)*sR))*F k:=by
  rw[<-Wb (Finset.range_mono h7)]
  ·refine Qs rfl λ k hk↦ by rw[Qf (mem_range.1 hk)]
  ·intro k _ hk;rw[Qe (by simpa [mem_range] using hk)];simp
 have hl:∑ j∈range cut,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d) =
   ∑ k∈range res.1.length,
    (((if d≤ k∧k-d< r.length then r[k-d]! else 0:ℕ):R)*(p1:R)/((den:R)*sR))*F k:=by
  have hz:∑ j∈range cut,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d) =
    ∑ k∈(range res.1.length).filter (λ k↦ d≤ k),
     (((if d≤ k∧k-d< r.length then r[k-d]! else 0:ℕ):R)*(p1:R)/((den:R)*sR))*F k:=by
   refine ZP (λ j _↦ j+d) ?_ ?_ ?_ ?_
   ·intro j hj
    have bh:=mem_range.1 hj;exact mem_filter.2 ⟨mem_range.2 (by dsimp only[cut] at bh;omega),by omega⟩
   ·intro j1 _ j2 _ h;omega
   ·intro k hk
    simp only[mem_filter,mem_range] at hk;exact ⟨k-d,mem_range.2 (by dsimp only[cut];omega),by omega⟩
   ·intro j hj
    have bh:=mem_range.1 hj;have hw:d≤ j+d∧j+d-d< r.length:=⟨by omega,by omega⟩
    rw[Qf hw,Nat.add_sub_cancel]
  rw[hz,ZD];refine Qs rfl λ k _↦ ?_
  by_cases hd:d≤ k
  ·rw[Qf hd]
  ·rw[Qe hd,Qe (by tauto)];simp
 have rk :
   (∑ j∈range r.length,((r[j]! : R)*(p0:R)/((den:R)*sR))*F j) +
   (∑ j∈range cut,((r[j]! : R)*(p1:R)/((den:R)*sR))*F (j+d)) ≤
   ∑ k∈range res.1.length,((res.1[k]! : R)/sR)*F k:=by
  rw[hm,hl,<-sum_add_distrib];refine QE λ k hk↦ ?_;have vc:=mem_range.1 hk;rw[h9.2.1 k vc];have hc:=z8 (a:=(if k< r.length then r[k]! else 0)*p0 +
   (if d≤ k∧k-d< r.length then r[k-d]! else 0)*p1) h0
  have hy:=Qb hc hh.le;have dn:=Qc hy (cn k);have a5:(((if k< r.length then r[k]! else 0)*p0 +
    (if d≤ k∧k-d< r.length then r[k-d]! else 0)*p1:ℕ):R)/(den:R)/sR*F k =
    (((if k< r.length then r[k]! else 0:ℕ):R)*(p0:R)/((den:R)*sR))*F k +
    (((if d≤ k∧k-d< r.length then r[k-d]! else 0:ℕ):R)*(p1:R)/((den:R)*sR))*F k:=by
   push_cast;ring
  linarith
 rw[h9.2.2,Nat.cast_add,add_div];linarith
lemma s7 {S:E} (hS:∀ q∈S,q.Prime) {p cap:ℕ}
  (hp:p.Prime) (b5:p ∉ S) (ue:p≤800)
  {r:List ℕ} (ah:r.length≤ cap+1)
  (f3:∀ k< r.length,(r[k]! : R)/sR ≤
   z4 S (λ m↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ m)∧zS S m=k)) :
  let out :=
   if p≤100 then zZ (x5 p 4000) (p*(p-1)) (p-1) (p*p) cap r
   else zZ (x5 p 4000) (p-1) 1 p cap r
  out.length≤ cap+1 ∧
  (1≤ r.length→ 1≤ out.length) ∧
  ∀ k< out.length,(out[k]! : R)/sR ≤
   z4 (insert p S) (λ m↦ (∀ q∈insert p S,q≤100→ ¬ q^2 ∣ m)∧zS (insert p S) m=k):=by
 have hc:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have b0:(0:R)<(p:R):=by exact_mod_cast hp.pos
 set d:=x5 p 4000;have h7:insert p S={p} ∪ S:=by ext x;simp
 have hj:Disjoint ({p}:E) S:=Qv.2 b5;have h0:∀ (e s:ℕ),z3 S s →
   zS (insert p S) (p^e*s)=(if e=0 then 0 else d)+zS S s:=by
  intro e s hs;rw[zS,QB b5];have h8 : ¬ p ∣ s:=fun h=>b5 (hs.2 p hp h);have h1:(if p ∣ p^e*s then d else 0)=if e=0 then 0 else d:=by
   cases e with
   | zero=>simp[h8]
   | succ e' =>
    have h9:p ∣ p^(e'+1)*s:=Qw (QY p (by omega)) s
    simp[h9]
  have h2:∑ q∈S,(if q ∣ p^e*s then x5 q 4000 else 0)=zS S s:=by
   unfold zS;refine Qs rfl λ q hq↦ ?_;have g2:q≠p:=fun a5=>b5 (a5 ▸ hq);have hE:Nat.Coprime q (p^e):=Zu e ((QC (hS q hq) hp).2 g2);simp[hE.dvd_mul_left]
  dsimp only[d] at h1 ⊢;rw[h1,h2]
 have h4:∀ (e s:ℕ),z3 S s →
   ((∀ q∈insert p S,q≤100→ ¬ q^2 ∣ p^e*s) ↔
    (p≤100→ e<2)∧(∀ q∈S,q≤100→ ¬ q^2 ∣ s)):=by
  intro e s hs;have h8 : ¬ p ∣ s:=fun h=>b5 (hs.2 p hp h);have hm:Nat.Coprime (p^2) s:=Qk 2 (hp.coprime_iff_not_dvd.2 h8);constructor
  ·intro d4
   refine ⟨λ h6↦ ?_,λ q hq d5 h9↦ d4 q (Qu hq) d5 (QK h9 _)⟩;by_contra hh;push Not at hh;have h2:p^2 ∣ p^e*s:=Qw (ZI p hh) s;exact d4 p (Qy p S) h6 h2
  ·rintro ⟨db,hSall⟩ q hq d5 h9
   rcases mem_insert.1 hq with mb | f7
   ·subst mb
    have p9:q^2 ∣ q^e:=hm.dvd_of_dvd_mul_right h9;have hh:2≤ e:=(QJ hp.one_lt).1 p9;exact absurd hh (not_le.2 (db d5))
   ·have g2:q≠p:=fun a5=>b5 (a5 ▸ f7)
    have hl:Nat.Coprime (q^2) (p^e) :=
     Nat.Coprime.pow 2 e ((QC (hS q f7) hp).2 g2)
    exact hSall q f7 d5 (hl.dvd_of_dvd_mul_left h9)
 by_cases h6:p≤100
 ·rw[Qf     h6]
  have h5:=uW (d:=d) (p0:=p*(p-1)) (p1:=p-1) (den:=p*p) (cap:=cap) r ah;set out:=zZ d (p*(p-1)) (p-1) (p*p) cap r;refine ⟨by rw[h5.1];exact X0 _ _,λ h1↦ by rw[h5.1];omega,?_⟩
  intro k hk;rw[h5.2 k hk];have h3:z4 (insert p S) (λ m↦ (∀ q∈insert p S,q≤100→ ¬ q^2 ∣ m)∧zS (insert p S) m=k) =
    (1-1/(p:R))*z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k) +
    ((1-1/(p:R))/(p:R))*(if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0):=by
   rw[h7,yR (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) hS hj]
   rw[zP p hp];have ho:∀ e:ℕ,
     z4 S (λ s↦ (∀ q∈insert p S,q≤100→ ¬ q^2 ∣ p^e*s)∧zS (insert p S) (p^e*s)=k) =
     if e=0 then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k)
     else if e=1 then (if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0)
     else 0:=by
    intro e;rcases e with _ | _ | e'
    ·simp only[ite_true]
     refine zM hS λ s hs↦ ?_;rw[h4 0 s hs,h0 0 s hs];simp
    ·simp only[Z1,one_ne_zero,and_false,ite_false,ite_true]
     by_cases o9:d≤ k
     ·rw[Qf o9]
      refine zM hS λ s hs↦ ?_;rw[h4 1 s hs,h0 1 s hs];simp;omega
     ·rw[Qe o9]
      rw[zM hS (Q:=fun _=>False) (λ s hs↦ by rw[h0 1 s hs];simp;omega),x6]
    ·simp only[Z1,one_ne_zero,and_false,ite_false,Nat.succ.injEq]
     rw[zM hS (Q:=fun _=>False) (λ s hs↦ by rw[h4 (e'+2) s hs];simp[h6]),x6]
   simp_rw[<-h7,ho];have hr:∀ e:ℕ,e ∉ ({0,1}:E) →
     (1-1/(p:R))/(p:R)^e *
      (if e=0 then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k)
       else if e=1 then (if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0)
       else 0)=0:=by
    intro e he;simp only[mem_insert,mem_singleton,XC] at he;simp[he.1,he.2]
   rw[ZF hr,X9 (by norm_num:(0:ℕ)≠1)]
   simp
  rw[h3];have ha:((if k< r.length then r[k]! else 0:ℕ):R)/sR ≤
    z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k):=by
   by_cases k5:k< r.length
   ·rw[Qf k5];exact f3 k k5
   ·rw[Qe k5];simp[zF hS]
  have hb:((if d≤ k∧k-d< r.length then r[k-d]! else 0:ℕ):R)/sR ≤
    if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0:=by
   by_cases o9:d≤ k
   ·rw[Qf o9]
    by_cases k5:k-d< r.length
    ·rw[Qf ⟨o9,k5⟩];exact f3 (k-d) k5
    ·rw[Qe (by tauto)];simp[zF hS]
   ·rw[Qe o9,Qe (by tauto)];simp
  have hi:0≤1-1/(p:R):=by
   have:1/(p:R)≤1:=by rw[Q7 b0];exact_mod_cast hp.one_le
   linarith
  have hy:((((if k< r.length then r[k]! else 0)*(p*(p-1)) +
    (if d≤ k∧k-d< r.length then r[k-d]! else 0)*(p-1):ℕ):R)/((p*p:ℕ):R))/sR =
    (1-1/(p:R))*(((if k< r.length then r[k]! else 0:ℕ):R)/sR) +
    ((1-1/(p:R))/(p:R))*(((if d≤ k∧k-d< r.length then r[k-d]! else 0:ℕ):R)/sR):=by
   rw[Nat.cast_add,Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,Qj hp.one_le];push_cast;field_simp[b0.ne',hc.ne']
  have hD:=Qb
   (zJ ((if k< r.length then r[k]! else 0)*(p*(p-1)) +
    (if d≤ k∧k-d< r.length then r[k-d]! else 0)*(p-1)) (p*p)) hc.le
  have hx:=Qa ha hi;have hw:=Qa hb (Ql hi b0.le);linarith
 ·rw[Qe     h6]
  have h5:=uW (d:=d) (p0:=p-1) (p1:=1) (den:=p) (cap:=cap) r ah;set out:=zZ d (p-1) 1 p cap r;refine ⟨by rw[h5.1];exact X0 _ _,λ h1↦ by rw[h5.1];omega,?_⟩
  intro k hk;rw[h5.2 k hk];have h3:z4 (insert p S) (λ m↦ (∀ q∈insert p S,q≤100→ ¬ q^2 ∣ m)∧zS (insert p S) m=k) =
    (1-1/(p:R))*z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k) +
    (1/(p:R))*(if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0):=by
   rw[h7,yR (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) hS hj]
   have hf:∀ r1:ℕ,z3 {p} r1 →
     z4 S (λ s↦ (∀ q∈insert p S,q≤100→ ¬ q^2 ∣ r1*s)∧zS (insert p S) (r1*s)=k) =
     if r1=1 then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k)
     else (if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0):=by
    intro r1 f5;have hg:r1=p^(r1.factorization p):=by
     apply Qi f5.1.ne' (QP _ hp.ne_zero);intro q;rw[Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,hp.factorization,Finsupp.single_apply]
     by_cases g2:p=q
     ·subst g2;simp
     ·rw[Qe g2,mul_zero]
      by_contra a6;have k9:q∈r1.primeFactors:=by rw[<-Qd];exact Qg.2 a6
      have hz:=mem_singleton.1 (f5.2 q (Nat.prime_of_mem_primeFactors k9) (Nat.dvd_of_mem_primeFactors k9));exact g2 hz.symm
    rw[hg];set e:=r1.factorization p
    cases e with
    | zero =>
     simp only[pow_zero,ite_true];refine zM hS λ s hs↦ ?_;have h1:=h4 0 s hs;have h2:=h0 0 s hs;simp only[pow_zero,ite_true,zero_add] at h1 h2;rw[h1,h2];simp
    | succ e' =>
     have hC:p^(e'+1)≠1:=(Nat.one_lt_pow (by omega) hp.one_lt).ne'
     rw[Qe hC]
     by_cases o9:d≤ k
     ·rw[Qf o9]
      refine zM hS λ s hs↦ ?_;rw[h4 (e'+1) s hs,h0 (e'+1) s hs,Qe (by omega)]
      simp[h6];omega
     ·rw[Qe o9]
      refine (zM hS (Q:=fun _=>False) (λ s hs↦ ?_)).trans (x6 S);rw[h0 (e'+1) s hs,Qe (by omega)]
      simp only[iff_false,not_and];intro _ n6;omega
   have hn:(∑' r1:ℕ,z5 {p} r1*z4 S (λ s↦ (∀ q∈({p} ∪ S),q≤100→ ¬ q^2 ∣ r1*s)∧zS ({p} ∪ S) (r1*s)=k)) =
     z4 {p} (λ r1↦ r1=1)*z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k) +
     z4 {p} (λ r1↦ p ∣ r1)*(if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0):=by
    set cA:=z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k);set cB:=if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0;have hA:z4 {p} (λ r1↦ r1=1)*cA =
      ∑' r1:ℕ,(z5 {p} r1*(if r1=1 then 1 else 0))*cA:=by
     unfold z4;rw[<-tsum_mul_right];congr 1;ext r1;split_ifs <;> rfl
    have hB:z4 {p} (λ r1↦ p ∣ r1)*cB =
      ∑' r1:ℕ,(z5 {p} r1*(if p ∣ r1 then 1 else 0))*cB:=by
     unfold z4;rw[<-tsum_mul_right];congr 1;ext r1;split_ifs <;> rfl
    have hu:Summable (λ r1:ℕ↦ (z5 {p} r1*(if r1=1 then 1 else 0))*cA) :=
     ((yA (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) (λ r1↦ r1=1)).congr
      (λ r1↦ by split_ifs <;> rfl)).mul_right cA
    have ht:Summable (λ r1:ℕ↦ (z5 {p} r1*(if p ∣ r1 then 1 else 0))*cB) :=
     ((yA (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) (λ r1↦ p ∣ r1)).congr
      (λ r1↦ by split_ifs <;> rfl)).mul_right cB
    rw[hA,hB,<-hu.tsum_add ht]
    congr 1;ext r1
    by_cases f5:z3 {p} r1
    ·rw[<-h7,hf r1 f5]
     by_cases hd:r1=1
     ·subst hd;simp[hp.not_dvd_one]
     ·have hv:p ∣ r1:=by
       obtain ⟨q,hq,h9⟩:=Qx hd;rwa [<-mem_singleton.1 (f5.2 q hq h9)]
      simp[hd,hv]
    ·simp[z5,f5]
   rw[hn];have h1:=w5 hp 0;have h2:=y9 hp 1;simp only[pow_zero,div_one,pow_one] at h1 h2;rw[h1,h2]
  rw[h3];have ha:((if k< r.length then r[k]! else 0:ℕ):R)/sR ≤
    z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k):=by
   by_cases k5:k< r.length
   ·rw[Qf k5];exact f3 k k5
   ·rw[Qe k5];simp[zF hS]
  have hb:((if d≤ k∧k-d< r.length then r[k-d]! else 0:ℕ):R)/sR ≤
    if d≤ k then z4 S (λ s↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ s)∧zS S s=k-d) else 0:=by
   by_cases o9:d≤ k
   ·rw[Qf o9]
    by_cases k5:k-d< r.length
    ·rw[Qf ⟨o9,k5⟩];exact f3 (k-d) k5
    ·rw[Qe (by tauto)];simp[zF hS]
   ·rw[Qe o9,Qe (by tauto)];simp
  have hi:0≤1-1/(p:R):=by
   have:1/(p:R)≤1:=by rw[Q7 b0];exact_mod_cast hp.one_le
   linarith
  have hy:((((if k< r.length then r[k]! else 0)*(p-1) +
    (if d≤ k∧k-d< r.length then r[k-d]! else 0)*1:ℕ):R)/(p:R))/sR =
    (1-1/(p:R))*(((if k< r.length then r[k]! else 0:ℕ):R)/sR) +
    (1/(p:R))*(((if d≤ k∧k-d< r.length then r[k-d]! else 0:ℕ):R)/sR):=by
   rw[Nat.cast_add,Nat.cast_mul,Nat.cast_mul,Qj hp.one_le];push_cast;field_simp[b0.ne',hc.ne']
  have hD:=Qb
   (zJ ((if k< r.length then r[k]! else 0)*(p-1) +
    (if d≤ k∧k-d< r.length then r[k-d]! else 0)*1) p) hc.le
  have hx:=Qa ha hi;have hw:=Qa hb (Ql Q4 b0.le);linarith
end Soundness5E
section Soundness5F
open scoped Classical
lemma zX {p e:ℕ} (hp:p.Prime) (he:1≤ e) :
  nu (p^e)=((p:R)^e-(p:R))/(((p:R)-1)*(p:R)^e):=by
 rw[wC,zW hp e,wI hp (by omega)]
 have bg:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have b0:(0:R)<(p:R):=by linarith
 have c5:(0:R)<(p:R)-1:=by linarith
 have h0:(0:R)<(p:R)^e:=Q3 b0 e;rw[pow_succ'];field_simp[c5.ne',h0.ne'];ring
lemma uF {p e1 e2:ℕ} (hp:p.Prime) (c0:e1≤ e2) :
  g (p^e1)≤ g (p^e2):=by
 rw[zW hp e1,zW hp e2];have bg:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have b0:(0:R)<(p:R):=by linarith
 have c5:(0:R)<(p:R)-1:=by linarith
 have h1:(0:R)<(p:R)^e1:=Q3 b0 e1;have h2:(0:R)<(p:R)^e2:=Q3 b0 e2;rw[div_le_div_iff₀ (ZE c5 h1) (ZE c5 h2)];have gn:(p:R)^e1≤(p:R)^e2:=pow_le_pow_right₀ (by linarith) c0
 rw[pow_succ,pow_succ];nlinarith
lemma u7 {p e1 e2:ℕ} (hp:p.Prime) (m7:1≤ e1) (c0:e1≤ e2) :
  nu (p^e1)≤ nu (p^e2):=by
 rw[zX hp m7,zX hp (m7.trans c0)];have bg:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have b0:(0:R)<(p:R):=by linarith
 have c5:(0:R)<(p:R)-1:=by linarith
 have h1:(0:R)<(p:R)^e1:=Q3 b0 e1;have h2:(0:R)<(p:R)^e2:=Q3 b0 e2;rw[div_le_div_iff₀ (ZE c5 h1) (ZE c5 h2)];have gn:(p:R)^e1≤(p:R)^e2:=pow_le_pow_right₀ (by linarith) c0
 have rj:0<(p:R)*((p:R)-1):=ZE b0 c5;nlinarith
lemma uY {p e:ℕ} (hp:p.Prime) :
  nu (p^e)≤1/((p:R)-1):=by
 have bg:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have c5:(0:R)<(p:R)-1:=by linarith
 cases e with
 | zero=>rw[pow_zero,rM];exact Ql Q4 c5.le
 | succ e' =>
  rw[zX hp (by omega)]
  have h0:(0:R)<(p:R)^(e'+1):=Q3 (by linarith) _
  rw[div_le_div_iff₀ (ZE c5 h0) c5];nlinarith
lemma sQ {p e1 e2:ℕ} (hp:p.Prime) (m7:1≤ e1) (c0:e1≤ e2) :
  gU (p^e2)≤ gU (p^e1):=by
 rw[wI hp (by omega),wI hp (by omega)]
 have bg:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have b0:(0:R)<(p:R):=by linarith
 have h1:(0:R)<(p:R)^e1:=Q3 b0 e1;have h2:(0:R)<(p:R)^e2:=Q3 b0 e2;rw[div_le_div_iff₀ h2 h1];have gn:(p:R)^e1≤(p:R)^e2:=pow_le_pow_right₀ (by linarith) c0
 nlinarith
lemma vC {p:ℕ} (hp:p.Prime) (me:ℕ) :
  ∑' e:ℕ,(if me≤ e then (1-1/(p:R))/(p:R)^e else 0)=1/(p:R)^me:=by
 have h:=y9 hp me;rw[xJ hp] at h;rw[<-h]
 congr 1;ext e
 have h0:(p^me ∣ p^e)↔ me≤ e:=QJ hp.one_lt
 by_cases c0:me≤ e
 ·rw[Qf c0,Qf (h0.2 c0),mul_one]
 ·rw[Qe c0,Qe (h0.not.2 c0),mul_zero]
lemma s4 {S:E} (hS:∀ q∈S,q.Prime) {p me:ℕ}
  (hp:p.Prime) (b5:p ∉ S) (fo:1≤ me)
  (st:List (ℕ × ℕ × ℕ)) (ge1:ℕ)
  (f3:∀   W:R→ R→ R,
   (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W x1 y1≤W x2 y2) →
   (∀ x y,0≤W x y)→ (∀ x y,W x y≤1) →
   ∑' s:ℕ,z5 S s*W (nu s) (gU s) ≤
    (ge1:R)/sR +
    (st.map (λ (n,u,pr)↦ ((pr:R)/sR)*W ((n:R)/dR) ((u:R)/dR))).sum) :
  let res:=y5 true p me st ge1
  ∀ W:R→ R→ R,
   (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W x1 y1≤W x2 y2) →
   (∀ x y,0≤W x y)→ (∀ x y,W x y≤1) →
   ∑' m:ℕ,z5 (insert p S) m*W (nu m) (gU m) ≤
    (res.2:R)/sR +
    (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*W ((n:R)/dR) ((u:R)/dR))).sum:=by
 have hv:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h8:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 have bg:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have b0:(0:R)<(p:R):=by linarith
 have c5:(0:R)<(p:R)-1:=by linarith
 dsimp only;intro W i9 n3 ae
 let W' : R→ R→ R:=fun x y =>
  ∑' e:ℕ,((1-1/(p:R))/(p:R)^e)*W (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))
 have hl:0≤1-1/(p:R):=by
  have:1/(p:R)≤1:=by rw[Q7 b0];linarith
  linarith
 have h6:Summable (λ e:ℕ↦ (1-1/(p:R))/(p:R)^e):=by
  have a8 : |(1/(p:R))| < 1:=by
   rw[ZY (Zm Xp b0),Zo b0];linarith
  have h1:=(hasSum_geometric_of_abs_lt_one a8).summable.mul_left (1-1/(p:R));exact h1.congr λ e↦ by rw[Xy];ring
 have hi:∑' e:ℕ,(1-1/(p:R))/(p:R)^e=1:=by
  have h:=xQ (S:={p}) (λ q hq↦ by rw[mem_singleton.1 hq];exact hp)
  rw[xJ hp] at h;simpa using h
 have d9:∀ x y,Summable (λ e:ℕ↦ ((1-1/(p:R))/(p:R)^e) *
   W (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))):=fun x y =>
  Qq                       (λ   e↦ Qh         (Ql         hl (QI         b0.le e)) (n3 _ _))
   (λ e↦ by
    have:=ae (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))
    have hM:=Ql hl (QI b0.le e);nlinarith)
   h6
 have ct:∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W' x1 y1≤W' x2 y2:=by
  intro x1 x2 y1 y2 hx hy;refine (d9 x1 y1).tsum_le_tsum (λ e↦ ?_) (d9 x2 y2);refine Qa ?_ (Ql hl (QI b0.le e));refine i9 _ _ _ _ ?_ ?_
  ·have cz:=yQ (p^e);have k7:=yT (p^e);nlinarith
  ·exact Qc hy (v9 _)
 have gy:∀ x y,0≤W' x y:=fun x y =>
  Z5 λ e↦ Qh (Ql hl (QI b0.le e)) (n3 _ _)
 have gx:∀   x y,W' x y≤1:=fun x y=>by
  calc W' x y≤∑' e:ℕ,(1-1/(p:R))/(p:R)^e :=
        (d9       x y).tsum_le_tsum (λ e↦ by
          have:=ae (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))
          have hM:=Ql hl (QI b0.le e);nlinarith) h6
    _=1:=hi
 have hC:insert p S={p} ∪ S:=by ext x;simp
 have hu:Disjoint ({p}:E) S:=Qv.2 b5;have hF:∑' m:ℕ,z5 (insert p S) m*W (nu m) (gU m) =
   ∑' s:ℕ,z5 S s*W' (nu s) (gU s):=by
  rw[hC,y6 (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) hS hu
   (C:=1) (λ _↦ n3 _ _) (λ _↦ ae _ _)]
  have hK:({p}:E) ∪ S=S ∪ {p}:=Wa _ _;rw[<-y6 (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) hS hu
   (C:=1) (λ _↦ n3 _ _) (λ _↦ ae _ _)]
  rw[hK,y6 hS (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) hu.symm
   (C:=1) (λ _↦ n3 _ _) (λ _↦ ae _ _)]
  congr 1;ext s
  by_cases hs:z3 S s
  ·congr 1
   rw[zP p hp]
   congr 1;ext e
   have hJ:Nat.Coprime s (p^e):=Zu e
    ((hp.coprime_iff_not_dvd.2 λ hd↦ b5 (hs.2 p hp hd)).symm)
   rw[xR hJ,qE hJ]
  ·simp[z5,hs]
 rw[hF];refine (f3 W' ct gy gx).trans ?_
 let evalSt (l:List (ℕ × ℕ × ℕ)):R :=
  (l.map (λ (n,u,pr)↦ ((pr:R)/sR)*W ((n:R)/dR) ((u:R)/dR))).sum
 have hw:∀ (n u pr:ℕ) (acc:List (ℕ × ℕ × ℕ)) (g0:ℕ),
   let r:=y5.goStates.goE true p me n u pr (me+1) 0 1 acc g0
   (g0:R)/sR+evalSt acc+((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR) ≤
    (r.2:R)/sR+evalSt r.1:=by
  intro n u pr acc g0;have ba:W' ((n:R)/dR) ((u:R)/dR) =
    (∑ e∈range me,((1-1/(p:R))/(p:R)^e) *
     W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
      (((u:R)/dR)*gU (p^e))) +
    ∑' e:ℕ,(if me≤ e then ((1-1/(p:R))/(p:R)^e) *
     W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
      (((u:R)/dR)*gU (p^e)) else 0):=by
   have h1:=(d9 ((n:R)/dR) ((u:R)/dR)).sum_add_tsum_compl (s:=range me);have hE:Summable (λ e:ℕ↦ if e< me then ((1-1/(p:R))/(p:R)^e) *
     W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
      (((u:R)/dR)*gU (p^e)) else 0) :=
    ((d9 ((n:R)/dR) ((u:R)/dR)).indicator {e | e< me}).congr (λ e↦ by simp[Set.indicator])
   have hD:Summable (λ e:ℕ↦ if me≤ e then ((1-1/(p:R))/(p:R)^e) *
     W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
      (((u:R)/dR)*gU (p^e)) else 0) :=
    ((d9 ((n:R)/dR) ((u:R)/dR)).indicator {e | me≤ e}).congr (λ e↦ by simp[Set.indicator])
   have hR:W' ((n:R)/dR) ((u:R)/dR) =
     (∑' e:ℕ,if e< me then ((1-1/(p:R))/(p:R)^e) *
      W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
       (((u:R)/dR)*gU (p^e)) else 0) +
     (∑' e:ℕ,if me≤ e then ((1-1/(p:R))/(p:R)^e) *
      W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
       (((u:R)/dR)*gU (p^e)) else 0):=by
    dsimp only[W'];rw[<-hE.tsum_add hD];congr 1;ext e
    by_cases a8:e< me
    ·rw[Qf a8,Qe (by omega),add_zero]
    ·rw[Qe a8,Qf (by omega),zero_add]
   rw[hR];congr 1;rw[ZF (s:=range me) (λ e he↦ by simp[mem_range] at he;rw[Qe (by omega)])]
   refine Qs rfl λ e he↦ by rw[Qf (mem_range.1 he)]
  have hP:∀ (fuel e pe:ℕ) (a:List (ℕ × ℕ × ℕ)) (g' : ℕ),
    e+fuel=me+1→ pe=p^e →
    let r:=y5.goStates.goE true p me n u pr fuel e pe a g'
    (g' : R)/sR+evalSt a +
     ((pr:R)/sR) *
      ((∑ j∈Ico e me,((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j))) +
       (if e≤ me then ∑' j:ℕ,(if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0) else 0)) ≤
     (r.2:R)/sR+evalSt r.1:=by
   intro fuel
   induction fuel with
   | zero =>
    intro e pe a g' n6 _;have hN : ¬ (e≤ me):=by omega
    have hQ:Ico e me=∅:=Finset.Ico_eq_empty (by omega)
    simp[y5.goStates.goE,hN,hQ]
   | succ fuel ih =>
    intro e pe a g' n6 p9;have hA:e≤ me:=by omega
    have h5:0< pe:=by rw[p9];exact Q3 hp.pos e
    have ho:(pe:R)=(p:R)^e:=by rw[p9,Nat.cast_pow]
    have xk:(0:R)<(pe:R):=by exact_mod_cast h5
    simp only[y5.goStates.goE,ite_true,Bool.false_eq_true,ite_false];set pr2:=if e< me then z2 (pr*(p-1)) (pe*p) else z2 pr pe;set nu2 :=
     if e == 0 then n
     else if e< me then z2 (n*(pe*p-1)+u*(pe-p)) ((p-1)*pe)
     else z2 (n*p+u) (p-1)
    set sg2 :=
     if e == 0 then u
     else z2 (u*(pe+1)) pe
    have h4 :
      (if e< me then
       ((pr:R)/sR)*(((1-1/(p:R))/(p:R)^e) *
        W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
         (((u:R)/dR)*gU (p^e)))
      else
       ((pr:R)/sR)*(∑' j:ℕ,if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0)) ≤
      ((pr2:R)/sR)*W ((nu2:R)/dR) ((sg2:R)/dR):=by
     by_cases a8:e< me
     ·rw[Qf     a8]
      have hG:((pr:R)/sR)*((1-1/(p:R))/(p:R)^e)≤(pr2:R)/sR:=by
       dsimp only[pr2];rw[Qf a8];have hc:=z8 (a:=pr*(p-1)) (b:=pe*p) (Qz h5 hp.pos);have a5:((pr:R)/sR)*((1-1/(p:R))/(p:R)^e) =
         (((pr*(p-1):ℕ):R)/((pe*p:ℕ):R))/sR:=by
        rw[Nat.cast_mul,Nat.cast_mul,Qj hp.one_le,ho];push_cast;field_simp[b0.ne',hv.ne',(Q3 b0 e).ne']
       rw[a5];exact Qb hc hv.le
      have hL:W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
         (((u:R)/dR)*gU (p^e)) ≤
        W ((nu2:R)/dR) ((sg2:R)/dR):=by
       refine i9 _ _ _ _ ?_ ?_
       ·cases e with
        | zero =>
         dsimp only[nu2];simp[r6,rM]
        | succ e' =>
         have m7:1≤ e'+1:=by omega
         dsimp only[nu2];rw[Qe (by simp),Qf a8]
         rw[zW hp (e'+1),zX hp m7];have hn:p≤ pe:=by rw[p9];exact le_self_pow₀ hp.one_le (by omega)
         have hm:1≤ pe*p:=Qz h5 hp.pos;have hc:=z8 (a:=n*(pe*p-1)+u*(pe-p)) (b:=(p-1)*pe)
          (Qz (Zh hp.one_lt) h5)
         have a5:((n:R)/dR)*(((p:R)^(e'+1+1)-1)/(((p:R)-1)*(p:R)^(e'+1))) +
           ((u:R)/dR)*(((p:R)^(e'+1)-(p:R))/(((p:R)-1)*(p:R)^(e'+1))) =
           (((n*(pe*p-1)+u*(pe-p):ℕ):R)/(((p-1)*pe:ℕ):R))/dR:=by
          rw[Nat.cast_add,Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,
           Qj hm,Qj hn,Qj hp.one_le,Nat.cast_mul,ho,pow_succ]
          push_cast;field_simp[c5.ne',(Q3 b0 (e'+1)).ne',h8.ne']
         rw[a5];exact Qb hc h8.le
       ·cases e with
        | zero =>
         dsimp only[sg2];simp[q3]
        | succ e' =>
         dsimp only[sg2];rw[Qe (by simp)]
         rw[wI hp (by omega)]
         have hc:=z8 (a:=u*(pe+1)) (b:=pe) h5;have a5:((u:R)/dR)*(((p:R)^(e'+1)+1)/(p:R)^(e'+1)) =
           (((u*(pe+1):ℕ):R)/(pe:R))/dR:=by
          rw[Nat.cast_mul,Nat.cast_add,ho];push_cast;field_simp[(Q3 b0 (e'+1)).ne',h8.ne']
         rw[a5];exact Qb hc h8.le
      have h0:=n3 (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
       (((u:R)/dR)*gU (p^e))
      calc ((pr:R)/sR)*(((1-1/(p:R))/(p:R)^e)*W _ _)
          = (((pr:R)/sR)*((1-1/(p:R))/(p:R)^e))*W _ _:=by ring
        _≤((pr2:R)/sR)*W ((nu2:R)/dR) ((sg2:R)/dR) :=
            QV hG hL h0 (by positivity)
     ·rw[Qe     a8]
      have hB:e=me:=by omega
      have hG:((pr:R)/sR)*(1/(p:R)^me)≤(pr2:R)/sR:=by
       dsimp only[pr2];rw[Qe a8];have hc:=z8 (a:=pr) (b:=pe) h5;have a5:((pr:R)/sR)*(1/(p:R)^me)=((pr:R)/(pe:R))/sR:=by
        rw[ho,hB];ring
       rw[a5];exact Qb hc hv.le
      have hz:∀ j:ℕ,me≤ j →
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) ≤
        W ((nu2:R)/dR) ((sg2:R)/dR):=by
       intro j hj;refine i9 _ _ _ _ ?_ ?_
       ·dsimp only[nu2];rw[Qe (by simp;omega),Qe a8]
        have hI:g (p^j)≤(p:R)/((p:R)-1):=(wD hp).le;have hH:nu (p^j)≤1/((p:R)-1):=uY hp;have hc:=z8 (a:=n*p+u) (b:=p-1) (Zh hp.one_lt);have h1:((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j) ≤
          (((n*p+u:ℕ):R)/((p-1:ℕ):R))/dR:=by
         have ha:=Qa hI (by positivity:(0:R)≤(n:R)/dR)
         have hb:=Qa hH (by positivity:(0:R)≤(u:R)/dR)
         have a5:((n:R)/dR)*((p:R)/((p:R)-1)) +
           ((u:R)/dR)*(1/((p:R)-1)) =
           (((n*p+u:ℕ):R)/((p-1:ℕ):R))/dR:=by
          rw[Nat.cast_add,Nat.cast_mul,Qj hp.one_le];push_cast;field_simp[c5.ne',h8.ne']
         linarith
        exact h1.trans (Qb hc h8.le)
       ·dsimp only[sg2];rw[Qe (by simp;omega)]
        have hr:gU (p^j)≤ gU (p^me):=sQ hp fo hj;rw[wI hp fo] at hr;have hc:=z8 (a:=u*(pe+1)) (b:=pe) h5;have h1:((u:R)/dR)*gU (p^j)≤(((u*(pe+1):ℕ):R)/(pe:R))/dR:=by
         have ha:=Qa hr (by positivity:(0:R)≤(u:R)/dR)
         have a5:((u:R)/dR)*(((p:R)^me+1)/(p:R)^me) =
           (((u*(pe+1):ℕ):R)/(pe:R))/dR:=by
          rw[Nat.cast_mul,Nat.cast_add,ho,hB];push_cast;field_simp[(Q3 b0 me).ne',h8.ne']
         linarith
        exact h1.trans (Qb hc h8.le)
      have hh:(∑' j:ℕ,if me≤ j then ((1-1/(p:R))/(p:R)^j) *
         W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
          (((u:R)/dR)*gU (p^j)) else 0) ≤
        (1/(p:R)^me)*W ((nu2:R)/dR) ((sg2:R)/dR):=by
       have dg:Summable (λ j:ℕ↦ if me≤ j then ((1-1/(p:R))/(p:R)^j) *
         W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
          (((u:R)/dR)*gU (p^j)) else 0) :=
        ((d9 ((n:R)/dR) ((u:R)/dR)).indicator {j | me≤ j}).congr (λ j↦ by simp[Set.indicator])
       have bu:Summable (λ j:ℕ↦ (if me≤ j then (1-1/(p:R))/(p:R)^j else 0) *
         W ((nu2:R)/dR) ((sg2:R)/dR)) :=
        (h6.indicator {j | me≤ j} |>.congr (λ j↦ by simp[Set.indicator])).mul_right _
       calc (∑' j:ℕ,if me≤ j then _ else 0)
           ≤ ∑' j:ℕ,(if me≤ j then (1-1/(p:R))/(p:R)^j else 0) *
               W ((nu2:R)/dR) ((sg2:R)/dR) :=
             dg.tsum_le_tsum  (λ j↦ by
               by_cases hj:me≤ j
               · rw[Qf hj,Qf hj]
                 exact Qa (hz j hj) (Ql hl (QI b0.le j))
               · rw[Qe hj,Qe hj,zero_mul]) bu
         _=(∑' j:ℕ,if me≤ j then (1-1/(p:R))/(p:R)^j else 0) *
               W ((nu2:R)/dR) ((sg2:R)/dR):=tsum_mul_right
         _=(1/(p:R)^me)*W ((nu2:R)/dR) ((sg2:R)/dR):=by
             rw[vC hp me]
      have dn:=Qa hh (by positivity:(0:R)≤(pr:R)/sR)
      have ij:=Qc hG (n3 ((nu2:R)/dR) ((sg2:R)/dR));linarith [show ((pr:R)/sR)*((1/(p:R)^me)*W ((nu2:R)/dR) ((sg2:R)/dR)) =
        (((pr:R)/sR)*(1/(p:R)^me))*W ((nu2:R)/dR) ((sg2:R)/dR) by ring]
    have hg:(if (e == 0)=true then (n,u)
      else if (e< me || !true)=true then
       (z2 (n*(pe*p-1)+u*(pe-p)) ((p-1)*pe),z2 (u*(pe+1)) pe)
      else (z2 (n*p+u) (p-1),z2 (u*(pe+1)) pe))=(nu2,sg2):=by
     dsimp only[nu2,sg2]
     by_cases bi:(e == 0)=true
     ·simp[bi]
     ·by_cases a8:e< me <;> simp[bi,a8]
    have hf:pe*p=p^(e+1):=by rw[p9,pow_succ]
    have h9 :
      ((∑ j∈Ico e me,((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j))) +
       (if e≤ me then ∑' j:ℕ,(if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0) else 0)) =
      (if e< me then ((1-1/(p:R))/(p:R)^e) *
        W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
         (((u:R)/dR)*gU (p^e))
       else ∑' j:ℕ,if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0) +
      ((∑ j∈Ico (e+1) me,((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j))) +
       (if e+1≤ me then ∑' j:ℕ,(if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0) else 0)):=by
     by_cases a8:e< me
     ·rw[Qf hA,Qf a8,Qf (by omega:e+1≤ me)]
      have hO:Ico e me=insert e (Ico (e+1) me):=by
       ext j;simp only[mem_Ico,mem_insert];omega
      rw[hO,QB (by simp)];ring
     ·rw[Qf hA,Qe a8,Qe (by omega : ¬ (e+1≤ me))]
      rw[Finset.Ico_eq_empty (by omega),Finset.Ico_eq_empty (by omega)];simp
    have h7 :
      (g' : R)/sR+evalSt a+((pr2:R)/sR)*W ((nu2:R)/dR) ((sg2:R)/dR) ≤
      if nu2≥D_sc then ((g'+pr2:ℕ):R)/sR+evalSt a
      else (g' : R)/sR+evalSt ((nu2,sg2,pr2) :: a):=by
     by_cases b4:nu2≥D_sc
     ·rw[Qf b4,Nat.cast_add,add_div]
      have yb:=ae ((nu2:R)/dR) ((sg2:R)/dR);have yn:(0:R)≤(pr2:R)/sR:=by positivity
      nlinarith
     ·rw[Qe b4]
      dsimp only[evalSt];simp only[List.map_cons,List.sum_cons];linarith
    by_cases b4:nu2≥D_sc
    ·have b6:=ih (e+1) (pe*p) a (g'+pr2) (by omega) hf
     simp only[hg,Qf b4] at h7 ⊢;have h3:=congrArg (((pr:R)/sR)*·) h9;rw[mul_add] at h3
     by_cases a8:e< me
     ·simp only[Qf a8] at h4 h3;linarith
     ·simp only[Qe a8] at h4 h3;linarith
    ·have b6:=ih (e+1) (pe*p) ((nu2,sg2,pr2) :: a) g' (by omega) hf
     simp only[hg,Qe b4] at h7 ⊢;have h3:=congrArg (((pr:R)/sR)*·) h9;rw[mul_add] at h3
     by_cases a8:e< me
     ·simp only[Qf a8] at h4 h3;linarith
     ·simp only[Qe a8] at h4 h3;linarith
  have h0:=hP (me+1) 0 1 acc g0 (by omega) (by simp)
  simp only[Nat.Ico_zero_eq_range,Nat.zero_le,ite_true] at h0;rw[<-ba] at h0;exact h0
 have hk:∀ (l acc:List (ℕ × ℕ × ℕ)) (g0:ℕ),
   let r:=y5.goStates true p me l acc g0
   (g0:R)/sR+evalSt acc +
    (l.map (λ (n,u,pr)↦ ((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR))).sum ≤
    (r.2:R)/sR+evalSt r.1:=by
  intro l
  induction l with
  | nil=>intro acc g0;simp[y5.goStates]
  | cons x rest ih =>
   intro acc g0;rcases x with ⟨n,u,pr⟩;simp only[y5.goStates,List.map_cons,List.sum_cons];have h1:=hw n u pr acc g0;set r1:=y5.goStates.goE true p me n u pr (me+1) 0 1 acc g0;have h2:=ih r1.1 r1.2;linarith
 have ht:=hk st [] ge1;simp only[evalSt,List.map_nil,List.sum_nil,add_zero] at ht;exact ht
lemma s5 {S:E} (hS:∀ q∈S,q.Prime) {p me:ℕ}
  (hp:p.Prime) (b5:p ∉ S) (fo:1≤ me)
  (st:List (ℕ × ℕ × ℕ)) (ge1:ℕ)
  (f3:∀   W:R→ R→ R,
   (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W x1 y1≤W x2 y2) →
   (∀ x y,0≤W x y)→ (∀ x y,W x y≤1) →
   (∀ x y,1≤ x→ 0≤ y→ W x y=1) →
   (ge1:R)/sR +
    (st.map (λ (n,u,pr)↦ ((pr:R)/sR)*W ((n:R)/dR) ((u:R)/dR))).sum ≤
    ∑' s:ℕ,z5 S s*W (nu s) (gU s)) :
  let res:=y5 false p me st ge1
  ∀ W:R→ R→ R,
   (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W x1 y1≤W x2 y2) →
   (∀ x y,0≤W x y)→ (∀ x y,W x y≤1) →
   (∀ x y,1≤ x→ 0≤ y→ W x y=1) →
   (res.2:R)/sR +
    (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*W ((n:R)/dR) ((u:R)/dR))).sum ≤
    ∑' m:ℕ,z5 (insert p S) m*W (nu m) (gU m):=by
 have ht:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have hf:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 have bg:(2:R)≤(p:R):=by exact_mod_cast hp.two_le
 have b0:(0:R)<(p:R):=by linarith
 have c5:(0:R)<(p:R)-1:=by linarith
 dsimp only;intro W i9 n3 ae df
 let W' : R→ R→ R:=fun x y =>
  ∑' e:ℕ,((1-1/(p:R))/(p:R)^e)*W (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))
 have hk:0≤1-1/(p:R):=by
  have:1/(p:R)≤1:=by rw[Q7 b0];linarith
  linarith
 have h5:Summable (λ e:ℕ↦ (1-1/(p:R))/(p:R)^e):=by
  have a8 : |(1/(p:R))| < 1:=by
   rw[ZY (Zm Xp b0),Zo b0];linarith
  have h1:=(hasSum_geometric_of_abs_lt_one a8).summable.mul_left (1-1/(p:R));exact h1.congr λ e↦ by rw[Xy];ring
 have hc:∑' e:ℕ,(1-1/(p:R))/(p:R)^e=1:=by
  have h:=xQ (S:={p}) (λ q hq↦ by rw[mem_singleton.1 hq];exact hp)
  rw[xJ hp] at h;simpa using h
 have d9:∀ x y,Summable (λ e:ℕ↦ ((1-1/(p:R))/(p:R)^e) *
   W (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))):=fun x y =>
  Qq                       (λ   e↦ Qh         (Ql         hk (QI         b0.le e)) (n3 _ _))
   (λ e↦ by
    have:=ae (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))
    have hK:=Ql hk (QI b0.le e);nlinarith)
   h5
 have ct:∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W' x1 y1≤W' x2 y2:=by
  intro x1 x2 y1 y2 hx hy;refine (d9 x1 y1).tsum_le_tsum (λ e↦ ?_) (d9 x2 y2);refine Qa ?_ (Ql hk (QI b0.le e));refine i9 _ _ _ _ ?_ ?_
  ·have cz:=yQ (p^e);have hL:=yT (p^e);nlinarith
  ·exact Qc hy (v9 _)
 have gy:∀ x y,0≤W' x y:=fun x y =>
  Z5 λ e↦ Qh (Ql hk (QI b0.le e)) (n3 _ _)
 have gx:∀   x y,W' x y≤1:=fun x y=>by
  calc W' x y≤∑' e:ℕ,(1-1/(p:R))/(p:R)^e :=
        (d9       x y).tsum_le_tsum (λ e↦ by
          have:=ae (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))
          have hK:=Ql hk (QI b0.le e);nlinarith) h5
    _=1:=hc
 have ns:∀ x y,1≤ x→ 0≤ y→ W' x y=1:=by
  intro x y hx hy;dsimp only[W'];have hF:(λ e:ℕ↦ ((1-1/(p:R))/(p:R)^e) *
     W (x*g (p^e)+y*nu (p^e)) (y*gU (p^e))) =
    λ e:ℕ↦ (1-1/(p:R))/(p:R)^e:=by
   ext e;have o0:1≤ g (p^e):=w0 (Q3 hp.pos e);have hL:0≤ nu (p^e):=yT _;have hP:0≤ gU (p^e):=v9 _;rw[df _ _ (by nlinarith) (Qh hy hP),mul_one]
  rw[hF,hc]
 have hz:insert p S=S ∪ {p}:=by ext x;simp[or_comm]
 have hH:Disjoint S ({p}:E):=Finset.disjoint_singleton_right.2 b5;have hC:∑' m:ℕ,z5 (insert p S) m*W (nu m) (gU m) =
   ∑' s:ℕ,z5 S s*W' (nu s) (gU s):=by
  rw[hz,y6 hS (λ q hq↦ by rw[mem_singleton.1 hq];exact hp) hH
   (C:=1) (λ _↦ n3 _ _) (λ _↦ ae _ _)]
  congr 1;ext s
  by_cases hs:z3 S s
  ·congr 1
   rw[zP p hp]
   congr 1;ext e
   have hI:Nat.Coprime s (p^e):=Zu e
    ((hp.coprime_iff_not_dvd.2 λ hd↦ b5 (hs.2 p hp hd)).symm)
   rw[xR hI,qE hI]
  ·simp[z5,hs]
 rw[hC];refine Zg ?_ (f3 W' ct gy gx ns)
 let evalSt (l:List (ℕ × ℕ × ℕ)):R :=
  (l.map (λ (n,u,pr)↦ ((pr:R)/sR)*W ((n:R)/dR) ((u:R)/dR))).sum
 have hu:∀ (n u pr:ℕ) (acc:List (ℕ × ℕ × ℕ)) (g0:ℕ),
   let r:=y5.goStates.goE false p me n u pr (me+1) 0 1 acc g0
   (r.2:R)/sR+evalSt r.1 ≤
    (g0:R)/sR+evalSt acc+((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR):=by
  intro n u pr acc g0;have ba:W' ((n:R)/dR) ((u:R)/dR) =
    (∑ e∈range me,((1-1/(p:R))/(p:R)^e) *
     W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
      (((u:R)/dR)*gU (p^e))) +
    ∑' e:ℕ,(if me≤ e then ((1-1/(p:R))/(p:R)^e) *
     W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
      (((u:R)/dR)*gU (p^e)) else 0):=by
   have hB:Summable (λ e:ℕ↦ if e< me then ((1-1/(p:R))/(p:R)^e) *
     W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
      (((u:R)/dR)*gU (p^e)) else 0) :=
    ((d9 ((n:R)/dR) ((u:R)/dR)).indicator {e | e< me}).congr (λ e↦ by simp[Set.indicator])
   have hA:Summable (λ e:ℕ↦ if me≤ e then ((1-1/(p:R))/(p:R)^e) *
     W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
      (((u:R)/dR)*gU (p^e)) else 0) :=
    ((d9 ((n:R)/dR) ((u:R)/dR)).indicator {e | me≤ e}).congr (λ e↦ by simp[Set.indicator])
   have hR:W' ((n:R)/dR) ((u:R)/dR) =
     (∑' e:ℕ,if e< me then ((1-1/(p:R))/(p:R)^e) *
      W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
       (((u:R)/dR)*gU (p^e)) else 0) +
     (∑' e:ℕ,if me≤ e then ((1-1/(p:R))/(p:R)^e) *
      W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
       (((u:R)/dR)*gU (p^e)) else 0):=by
    dsimp only[W'];rw[<-hB.tsum_add hA];congr 1;ext e
    by_cases a8:e< me
    ·rw[Qf a8,Qe (by omega),add_zero]
    ·rw[Qe a8,Qf (by omega),zero_add]
   rw[hR];congr 1;rw[ZF (s:=range me) (λ e he↦ by simp[mem_range] at he;rw[Qe (by omega)])]
   refine Qs rfl λ e he↦ by rw[Qf (mem_range.1 he)]
  have hO:∀ (fuel e pe:ℕ) (a:List (ℕ × ℕ × ℕ)) (g' : ℕ),
    e+fuel=me+1→ pe=p^e →
    let r:=y5.goStates.goE false p me n u pr fuel e pe a g'
    (r.2:R)/sR+evalSt r.1 ≤
     (g' : R)/sR+evalSt a +
     ((pr:R)/sR) *
      ((∑ j∈Ico e me,((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j))) +
       (if e≤ me then ∑' j:ℕ,(if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0) else 0)):=by
   intro fuel
   induction fuel with
   | zero =>
    intro e pe a g' n6 _;have hM : ¬ (e≤ me):=by omega
    have hQ:Ico e me=∅:=Finset.Ico_eq_empty (by omega)
    simp[y5.goStates.goE,hM,hQ]
   | succ fuel ih =>
    intro e pe a g' n6 p9;have hw:e≤ me:=by omega
    have hl:0< pe:=by rw[p9];exact Q3 hp.pos e
    have hn:(pe:R)=(p:R)^e:=by rw[p9,Nat.cast_pow]
    simp only[y5.goStates.goE,ite_true,Bool.false_eq_true,ite_false];set pr2:=if e< me then pr*(p-1)/(pe*p) else pr/pe;set nu2:=if e == 0 then n else (n*(pe*p-1)+u*(pe-p))/((p-1)*pe);set sg2:=if e == 0 then u else if e< me then u*(pe+1)/pe else u;have h4 :
      ((pr2:R)/sR)*W ((nu2:R)/dR) ((sg2:R)/dR) ≤
      if e< me then
       ((pr:R)/sR)*(((1-1/(p:R))/(p:R)^e) *
        W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
         (((u:R)/dR)*gU (p^e)))
      else
       ((pr:R)/sR)*(∑' j:ℕ,if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0):=by
     by_cases a8:e< me
     ·rw[Qf     a8]
      have hD:(pr2:R)/sR≤((pr:R)/sR)*((1-1/(p:R))/(p:R)^e):=by
       dsimp only[pr2];rw[Qf a8];have hd:=Qb (zJ (pr*(p-1)) (pe*p)) ht.le;have a5:((pr:R)/sR)*((1-1/(p:R))/(p:R)^e) =
         (((pr*(p-1):ℕ):R)/((pe*p:ℕ):R))/sR:=by
        rw[Nat.cast_mul,Nat.cast_mul,Qj hp.one_le,hn];push_cast;field_simp[b0.ne',ht.ne',(Q3 b0 e).ne']
       linarith
      have hJ:W ((nu2:R)/dR) ((sg2:R)/dR) ≤
        W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
         (((u:R)/dR)*gU (p^e)):=by
       refine i9 _ _ _ _ ?_ ?_
       ·cases e with
        | zero=>dsimp only[nu2];simp[r6,rM]
        | succ e' =>
         have m7:1≤ e'+1:=by omega
         dsimp only[nu2];rw[Qe (by simp)]
         rw[zW hp (e'+1),zX hp m7];have h9:p≤ pe:=by rw[p9];exact le_self_pow₀ hp.one_le (by omega)
         have h8:1≤ pe*p:=Qz hl hp.pos;have hd:=Qb (zJ (n*(pe*p-1)+u*(pe-p)) ((p-1)*pe)) hf.le;have a5:((n:R)/dR)*(((p:R)^(e'+1+1)-1)/(((p:R)-1)*(p:R)^(e'+1))) +
           ((u:R)/dR)*(((p:R)^(e'+1)-(p:R))/(((p:R)-1)*(p:R)^(e'+1))) =
           (((n*(pe*p-1)+u*(pe-p):ℕ):R)/(((p-1)*pe:ℕ):R))/dR:=by
          rw[Nat.cast_add,Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,
           Qj h8,Qj h9,Qj hp.one_le,Nat.cast_mul,hn,pow_succ]
          push_cast;field_simp[c5.ne',(Q3 b0 (e'+1)).ne',hf.ne']
         linarith
       ·cases e with
        | zero=>dsimp only[sg2];simp[q3]
        | succ e' =>
         dsimp only[sg2];rw[Qe (by simp),Qf a8]
         rw[wI hp (by omega)]
         have hd:=Qb (zJ (u*(pe+1)) pe) hf.le;have a5:((u:R)/dR)*(((p:R)^(e'+1)+1)/(p:R)^(e'+1)) =
           (((u*(pe+1):ℕ):R)/(pe:R))/dR:=by
          rw[Nat.cast_mul,Nat.cast_add,hn];push_cast;field_simp[(Q3 b0 (e'+1)).ne',hf.ne']
         linarith
      have h0:=n3 ((nu2:R)/dR) ((sg2:R)/dR)
      calc ((pr2:R)/sR)*W _ _
          ≤ (((pr:R)/sR)*((1-1/(p:R))/(p:R)^e)) *
              W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
                (((u:R)/dR)*gU (p^e)) :=
            QV hD hJ h0 (Qh (by positivity) (Ql hk (QI b0.le e)))
        _=((pr:R)/sR)*(((1-1/(p:R))/(p:R)^e)*W _ _):=by ring
     ·rw[Qe     a8]
      have hr:e=me:=by omega
      have hD:(pr2:R)/sR≤((pr:R)/sR)*(1/(p:R)^me):=by
       dsimp only[pr2];rw[Qe a8];have hd:=Qb (zJ pr pe) ht.le;have a5:((pr:R)/sR)*(1/(p:R)^me)=((pr:R)/(pe:R))/sR:=by
        rw[hn,hr];ring
       linarith
      have hv:∀ j:ℕ,me≤ j →
        W ((nu2:R)/dR) ((sg2:R)/dR) ≤
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)):=by
       intro j hj;refine i9 _ _ _ _ ?_ ?_
       ·dsimp only[nu2];rw[Qe (by simp;omega)]
        have hG:g (p^me)≤ g (p^j):=uF hp hj;have hE:nu (p^me)≤ nu (p^j):=u7 hp fo hj;have h9:p≤ pe:=by rw[p9,hr];exact le_self_pow₀ hp.one_le (by omega)
        have h8:1≤ pe*p:=Qz hl hp.pos;have hd:=Qb (zJ (n*(pe*p-1)+u*(pe-p)) ((p-1)*pe)) hf.le;have a5:((n:R)/dR)*g (p^me)+((u:R)/dR)*nu (p^me) =
          (((n*(pe*p-1)+u*(pe-p):ℕ):R)/(((p-1)*pe:ℕ):R))/dR:=by
         rw[zW hp me,zX hp fo];rw[Nat.cast_add,Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,
          Qj h8,Qj h9,Qj hp.one_le,Nat.cast_mul,hn,hr,pow_succ]
         push_cast;field_simp[c5.ne',(Q3 b0 me).ne',hf.ne']
        have ha:=Qa hG (by positivity:(0:R)≤(n:R)/dR)
        have hb:=Qa hE (by positivity:(0:R)≤(u:R)/dR)
        linarith
       ·dsimp only[sg2];rw[Qe (by simp;omega),Qe a8]
        have yx:1≤ gU (p^j):=rX (Q3 hp.pos j);have p7:(0:R)≤(u:R)/dR:=by positivity
        nlinarith
      have hi:(1/(p:R)^me)*W ((nu2:R)/dR) ((sg2:R)/dR) ≤
        (∑' j:ℕ,if me≤ j then ((1-1/(p:R))/(p:R)^j) *
         W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
          (((u:R)/dR)*gU (p^j)) else 0):=by
       have dg:Summable (λ j:ℕ↦ if me≤ j then ((1-1/(p:R))/(p:R)^j) *
         W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
          (((u:R)/dR)*gU (p^j)) else 0) :=
        ((d9 ((n:R)/dR) ((u:R)/dR)).indicator {j | me≤ j}).congr (λ j↦ by simp[Set.indicator])
       have bu:Summable (λ j:ℕ↦ (if me≤ j then (1-1/(p:R))/(p:R)^j else 0) *
         W ((nu2:R)/dR) ((sg2:R)/dR)) :=
        (h5.indicator {j | me≤ j} |>.congr (λ j↦ by simp[Set.indicator])).mul_right _
       calc (1/(p:R)^me)*W ((nu2:R)/dR) ((sg2:R)/dR)
           = (∑' j:ℕ,if me≤ j then (1-1/(p:R))/(p:R)^j else 0) *
               W ((nu2:R)/dR) ((sg2:R)/dR):=by rw[vC hp me]
         _=∑' j:ℕ,(if me≤ j then (1-1/(p:R))/(p:R)^j else 0) *
               W ((nu2:R)/dR) ((sg2:R)/dR):=tsum_mul_right.symm
         _≤∑' j:ℕ,if me≤ j then _ else 0 :=
             bu.tsum_le_tsum  (λ j↦ by
               by_cases hj:me≤ j
               · rw[Qf hj,Qf hj]
                 exact Qa (hv j hj) (Ql hk (QI b0.le j))
               · rw[Qe hj,Qe hj,zero_mul]) dg
      have dn:=Qa hi (by positivity:(0:R)≤(pr:R)/sR)
      have ij:=Qc hD (n3 ((nu2:R)/dR) ((sg2:R)/dR));linarith [show ((pr:R)/sR)*((1/(p:R)^me)*W ((nu2:R)/dR) ((sg2:R)/dR)) =
        (((pr:R)/sR)*(1/(p:R)^me))*W ((nu2:R)/dR) ((sg2:R)/dR) by ring]
    have hh:(if (e == 0)=true then (n,u)
      else if (e< me || !false)=true then
       ((n*(pe*p-1)+u*(pe-p))/((p-1)*pe),if e< me then u*(pe+1)/pe else u)
      else (z2 (n*p+u) (p-1),z2 (u*(pe+1)) pe))=(nu2,sg2):=by
     dsimp only[nu2,sg2]
     by_cases bi:(e == 0)=true
     ·simp[bi]
     ·by_cases a8:e< me <;> simp[bi,a8]
    have hg:pe*p=p^(e+1):=by rw[p9,pow_succ]
    have h7 :
      ((∑ j∈Ico e me,((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j))) +
       (if e≤ me then ∑' j:ℕ,(if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0) else 0)) =
      (if e< me then ((1-1/(p:R))/(p:R)^e) *
        W (((n:R)/dR)*g (p^e)+((u:R)/dR)*nu (p^e))
         (((u:R)/dR)*gU (p^e))
       else ∑' j:ℕ,if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0) +
      ((∑ j∈Ico (e+1) me,((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j))) +
       (if e+1≤ me then ∑' j:ℕ,(if me≤ j then ((1-1/(p:R))/(p:R)^j) *
        W (((n:R)/dR)*g (p^j)+((u:R)/dR)*nu (p^j))
         (((u:R)/dR)*gU (p^j)) else 0) else 0)):=by
     by_cases a8:e< me
     ·rw[Qf hw,Qf a8,Qf (by omega:e+1≤ me)]
      have hN:Ico e me=insert e (Ico (e+1) me):=by
       ext j;simp only[mem_Ico,mem_insert];omega
      rw[hN,QB (by simp)];ring
     ·rw[Qf hw,Qe a8,Qe (by omega : ¬ (e+1≤ me))]
      rw[Finset.Ico_eq_empty (by omega),Finset.Ico_eq_empty (by omega)];simp
    have h6 :
      (if nu2≥D_sc then ((g'+pr2:ℕ):R)/sR+evalSt a
       else (g' : R)/sR+evalSt ((nu2,sg2,pr2) :: a)) ≤
      (g' : R)/sR+evalSt a+((pr2:R)/sR)*W ((nu2:R)/dR) ((sg2:R)/dR):=by
     by_cases b4:nu2≥D_sc
     ·rw[Qf b4,Nat.cast_add,add_div]
      have h1:(1:R)≤(nu2:R)/dR:=by
       rw[Zb hf];exact_mod_cast b4
      rw[df _ _ h1 (by positivity),mul_one];linarith
     ·rw[Qe b4]
      dsimp only[evalSt];simp only[List.map_cons,List.sum_cons];linarith
    by_cases b4:nu2≥D_sc
    ·have b6:=ih (e+1) (pe*p) a (g'+pr2) (by omega) hg
     simp only[hh,Qf b4] at h6 ⊢;have h3:=congrArg (((pr:R)/sR)*·) h7;rw[mul_add] at h3
     by_cases a8:e< me
     ·simp only[Qf a8] at h4 h3;linarith
     ·simp only[Qe a8] at h4 h3;linarith
    ·have b6:=ih (e+1) (pe*p) ((nu2,sg2,pr2) :: a) g' (by omega) hg
     simp only[hh,Qe b4] at h6 ⊢;have h3:=congrArg (((pr:R)/sR)*·) h7;rw[mul_add] at h3
     by_cases a8:e< me
     ·simp only[Qf a8] at h4 h3;linarith
     ·simp only[Qe a8] at h4 h3;linarith
  have h0:=hO (me+1) 0 1 acc g0 (by omega) (by simp)
  simp only[Nat.Ico_zero_eq_range,Nat.zero_le,ite_true] at h0;rw[<-ba] at h0;exact h0
 have hm:∀ (l acc:List (ℕ × ℕ × ℕ)) (g0:ℕ),
   let r:=y5.goStates false p me l acc g0
   (r.2:R)/sR+evalSt r.1 ≤
    (g0:R)/sR+evalSt acc +
    (l.map (λ (n,u,pr)↦ ((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR))).sum:=by
  intro l
  induction l with
  | nil=>intro acc g0;simp[y5.goStates]
  | cons x rest ih =>
   intro acc g0;rcases x with ⟨n,u,pr⟩;simp only[y5.goStates,List.map_cons,List.sum_cons];have h1:=hu n u pr acc g0;set r1:=y5.goStates.goE false p me n u pr (me+1) 0 1 acc g0;have h2:=ih r1.1 r1.2;linarith
 have ho:=hm st [] ge1;simp only[evalSt,List.map_nil,List.sum_nil,add_zero] at ho;exact ho
lemma tT (W:R→ R→ R)
  (i9:∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W x1 y1≤W x2 y2)
  (n3:∀ x y,0≤W x y) (ae:∀ x y,W x y≤1) :
  let res:=wF true
  ∑' s:ℕ,z5 (zA 13) s*W (nu s) (gU s) ≤
   (res.2:R)/sR +
   (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*W ((n:R)/dR) ((u:R)/dR))).sum:=by
 have h7:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h8:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 have h5:∀ (spec:List (ℕ × ℕ)) (S:E) (st:List (ℕ × ℕ × ℕ)) (g0:ℕ),
   (spec.map Prod.fst).Nodup→ (∀ q∈S,q.Prime) →
   (∀ x∈spec,x.1.Prime∧1≤ x.2∧x.1 ∉ S) →
   (∀ W' : R→ R→ R,
    (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W' x1 y1≤W' x2 y2) →
    (∀ x y,0≤W' x y)→ (∀ x y,W' x y≤1) →
    ∑' s:ℕ,z5 S s*W' (nu s) (gU s) ≤
     (g0:R)/sR +
     (st.map (λ (n,u,pr)↦ ((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR))).sum) →
   let res:=spec.foldl (λ (st,g) (p,me)↦ y5 true p me st g) (st,g0)
   ∀ W' : R→ R→ R,
    (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W' x1 y1≤W' x2 y2) →
    (∀ x y,0≤W' x y)→ (∀ x y,W' x y≤1) →
    ∑' s:ℕ,z5 ((spec.map Prod.fst).toFinset ∪ S) s*W' (nu s) (gU s) ≤
     (res.2:R)/sR +
     (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR))).sum:=by
  intro spec
  induction spec with
  | nil=>intro S st g0 _ _ _ f3;simpa using f3
  | cons x rest ih =>
   intro S st g0 f8 hS o6 f3;rcases x with ⟨p,me⟩;simp only[List.map_cons,Zf] at f8;have hx:=o6 (p,me) (by simp)
   have h4:=s4 hS hx.1 hx.2.2 hx.2.1 st g0 f3;set r1:=y5 true p me st g0;have b6:=ih (insert p S) r1.1 r1.2 f8.2
    (λ q hq↦ by rcases mem_insert.1 hq with rfl | hq;exact hx.1;exact hS q hq)
    (λ y hy↦ by
     have bt:=o6 y (by simp[hy])
     refine ⟨bt.1,bt.2.1,λ hm↦ ?_⟩;rcases mem_insert.1 hm with a5 | hS'
     ·exact f8.1 (List.mem_map.2 ⟨y,hy,a5⟩)
     ·exact bt.2.2 hS')
    h4
   have k4:(((p,me) :: rest).map Prod.fst).toFinset ∪ S=(rest.map Prod.fst).toFinset ∪ insert p S:=by
    ext q;simp only[List.map_cons,List.toFinset_cons,mem_union,mem_insert];tauto
   simpa only [QQ,k4] using b6
 have h6:∀ W' : R→ R→ R,
   (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W' x1 y1≤W' x2 y2) →
   (∀ x y,0≤W' x y)→ (∀ x y,W' x y≤1) →
   ∑' s:ℕ,z5 ∅ s*W' (nu s) (gU s) ≤
    ((0:ℕ):R)/sR +
    (([(0,D_sc,S_sc)]:List (ℕ × ℕ × ℕ)).map (λ (n,u,pr)↦ ((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR))).sum:=by
  intro W' _ _ _;rw[Zv 1 (λ r hr↦ by
   have h9 : ¬ z3 ∅ r:=by
    intro b9;obtain ⟨p,hp,a7⟩:=Qx hr;exact notMem_empty p (b9.2 p hp a7)
   simp[z5,h9])]
  simp[z5,yF,yN,rM,q3,QR h7.ne',QR h8.ne']
 have h3:(wG.map Prod.fst).Nodup:=by decide
 have h2:∀ x∈wG,x.1.Prime∧1≤ x.2∧x.1 ∉ (∅ : E):=by decide
 have h1:(wG.map Prod.fst).toFinset ∪ ∅=zA 13:=by decide
 have h0:=h5 wG ∅ [(0,D_sc,S_sc)] 0 h3 (by simp) h2 h6
 rw[h1] at h0;exact h0 W i9 n3 ae
lemma tU (W:R→ R→ R)
  (i9:∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W x1 y1≤W x2 y2)
  (n3:∀ x y,0≤W x y) (ae:∀ x y,W x y≤1)
  (df:∀ x y,1≤ x→ 0≤ y→ W x y=1) :
  let res:=wF false
  (res.2:R)/sR +
   (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*W ((n:R)/dR) ((u:R)/dR))).sum ≤
   ∑' s:ℕ,z5 (zA 13) s*W (nu s) (gU s):=by
 have h7:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h8:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 have h5:∀ (spec:List (ℕ × ℕ)) (S:E) (st:List (ℕ × ℕ × ℕ)) (g0:ℕ),
   (spec.map Prod.fst).Nodup→ (∀ q∈S,q.Prime) →
   (∀ x∈spec,x.1.Prime∧1≤ x.2∧x.1 ∉ S) →
   (∀ W' : R→ R→ R,
    (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W' x1 y1≤W' x2 y2) →
    (∀ x y,0≤W' x y)→ (∀ x y,W' x y≤1)→ (∀ x y,1≤ x→ 0≤ y→ W' x y=1) →
    (g0:R)/sR +
     (st.map (λ (n,u,pr)↦ ((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR))).sum ≤
     ∑' s:ℕ,z5 S s*W' (nu s) (gU s)) →
   let res:=spec.foldl (λ (st,g) (p,me)↦ y5 false p me st g) (st,g0)
   ∀ W' : R→ R→ R,
    (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W' x1 y1≤W' x2 y2) →
    (∀ x y,0≤W' x y)→ (∀ x y,W' x y≤1)→ (∀ x y,1≤ x→ 0≤ y→ W' x y=1) →
    (res.2:R)/sR +
     (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR))).sum ≤
     ∑' s:ℕ,z5 ((spec.map Prod.fst).toFinset ∪ S) s*W' (nu s) (gU s):=by
  intro spec
  induction spec with
  | nil=>intro S st g0 _ _ _ f3;simpa using f3
  | cons x rest ih =>
   intro S st g0 f8 hS o6 f3;rcases x with ⟨p,me⟩;simp only[List.map_cons,Zf] at f8;have hx:=o6 (p,me) (by simp)
   have h4:=s5 hS hx.1 hx.2.2 hx.2.1 st g0 f3;set r1:=y5 false p me st g0;have b6:=ih (insert p S) r1.1 r1.2 f8.2
    (λ q hq↦ by rcases mem_insert.1 hq with rfl | hq;exact hx.1;exact hS q hq)
    (λ y hy↦ by
     have bt:=o6 y (by simp[hy])
     refine ⟨bt.1,bt.2.1,λ hm↦ ?_⟩;rcases mem_insert.1 hm with a5 | hS'
     ·exact f8.1 (List.mem_map.2 ⟨y,hy,a5⟩)
     ·exact bt.2.2 hS')
    h4
   have k4:(((p,me) :: rest).map Prod.fst).toFinset ∪ S=(rest.map Prod.fst).toFinset ∪ insert p S:=by
    ext q;simp only[List.map_cons,List.toFinset_cons,mem_union,mem_insert];tauto
   simpa only [QQ,k4] using b6
 have h6:∀ W' : R→ R→ R,
   (∀ x1 x2 y1 y2,x1≤ x2→ y1≤ y2→ W' x1 y1≤W' x2 y2) →
   (∀ x y,0≤W' x y)→ (∀ x y,W' x y≤1)→ (∀ x y,1≤ x→ 0≤ y→ W' x y=1) →
   ((0:ℕ):R)/sR +
    (([(0,D_sc,S_sc)]:List (ℕ × ℕ × ℕ)).map (λ (n,u,pr)↦ ((pr:R)/sR)*W' ((n:R)/dR) ((u:R)/dR))).sum ≤
    ∑' s:ℕ,z5 ∅ s*W' (nu s) (gU s):=by
  intro W' _ _ _ _;rw[Zv 1 (λ r hr↦ by
   have h9 : ¬ z3 ∅ r:=by
    intro b9;obtain ⟨p,hp,a7⟩:=Qx hr;exact notMem_empty p (b9.2 p hp a7)
   simp[z5,h9])]
  simp[z5,yF,yN,rM,q3,QR h7.ne',QR h8.ne']
 have h3:(wG.map Prod.fst).Nodup:=by decide
 have h2:∀ x∈wG,x.1.Prime∧1≤ x.2∧x.1 ∉ (∅ : E):=by decide
 have h1:(wG.map Prod.fst).toFinset ∪ ∅=zA 13:=by decide
 have h0:=h5 wG ∅ [(0,D_sc,S_sc)] 0 h3 (by simp) h2 h6
 rw[h1] at h0;exact h0 W i9 n3 ae df
end Soundness5F
section Soundness5G
open scoped Classical
lemma v5 {lo hi:ℕ}:(zL lo hi).Pairwise (· < ·):=by
 unfold zL;dsimp only;have m3:∀ (fuel n:ℕ) (acc:List ℕ),
   (∀ x∈acc,n< x)→ acc.Pairwise (· < ·) →
   (zL.go lo fuel n acc).Pairwise (· < ·):=by
  intro fuel
  induction fuel with
  | zero=>intro _ _ _ hp;exact hp
  | succ fuel ih =>
   intro n acc k6 hp;simp only[zL.go];split_ifs
   ·exact hp
   ·exact ih (n-2) (n :: acc)
     (λ x hx↦ by rcases List.mem_cons.1 hx with rfl | hx;omega;have:=k6 x hx;omega)
     (ZN.2 ⟨k6,hp⟩)
   ·exact ih (n-2) acc (λ x hx↦ by have:=k6 x hx;omega) hp
 exact m3 _ _ [] (by simp) List.Pairwise.nil
lemma vG (D:ℕ) :
  let qtAll:=xU y3 1 v8 []
  qtAll.length=36 ∧
  ∀ d∈Icc (1:ℕ) 36,
   z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
    (qtAll[d-1]! : R)/qR:=by
 have bj:=xO D;dsimp only at bj;rcases bj with ⟨ie,b8,b7,di,dh,c5,f0,fk,hp4⟩;dsimp only;generalize sy:y3=cp at ie b8 b7 di dh c5 f0 fk hp4 ⊢;have h2:∀ yi u d:ℕ,(u=2∨u=3∨u=4) →
   let (Y,s2S,phQ):=vT cp yi
   z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
    (sS Y s2S phQ u d:R)/qR:=by
  intro yi u d hu
  match yi with
  | 0=>exact wE (by norm_num) hu ie (by simp[z0])
  | 1=>exact wE (by norm_num) hu b8 c5
  | 2=>exact wE (by norm_num) hu b7 f0
  | 3=>exact wE (by norm_num) hu di fk
  | _+4=>exact wE (by norm_num) hu dh hp4
 have vu:∀ (cs:List (ℕ × ℕ)) (d:ℕ) (acc:List ℕ),
   (∀ c∈cs,c.2=2∨c.2=3∨c.2=4) →
   acc.length+1=d →
   (∀ j∈Icc 1 acc.length,
    z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((j:R)/12000)≤ g r) ≤
     (acc[acc.length-j]! : R)/qR) →
   let res:=xU cp d cs acc
   res.length=acc.length+cs.length ∧
   ∀ j∈Icc 1 (acc.length+cs.length),
    z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((j:R)/12000)≤ g r) ≤
     (res[j-1]! : R)/qR:=by
  intro cs
  induction cs with
  | nil =>
   intro d acc _ _ i8;simp only[xU,List.length_reverse,List.length_nil,add_zero];refine ⟨trivial,λ j hj↦ ?_⟩;simp only[mem_Icc] at hj;have h5:acc.reverse[j-1]! = acc[acc.length-j]!:=by
    simp only[List.getElem!_eq_getElem?_getD,List.getElem?_reverse (by omega:j-1< acc.length)]
    have:acc.length-1 - (j-1)=acc.length-j:=by omega
    rw[this]
   rw[h5];exact i8 j (mem_Icc.2 hj)
  | cons c rest ih =>
   intro d acc qf hd i8;rcases c with ⟨yi,u⟩;have hu:u=2∨u=3∨u=4:=qf (yi,u) (by simp)
   have h3:∀ x∈rest,x.2=2∨x.2=3∨x.2=4:=fun x hx=>qf x (by simp[hx])
   simp only[xU];set v:=sS (vT cp yi).1 (vT cp yi).2.1 (vT cp yi).2.2 u d;have hv:z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
     (v:R)/qR:=h2 yi u d hu
   have b6:=ih (d+1) (v :: acc) h3 (by simp;omega) (λ j hj↦ by
    simp only[mem_Icc,List.length_cons] at hj
    by_cases ve:j≤ acc.length
    ·have h1:acc.length+1-j=(acc.length-j)+1:=by omega
     rw[List.length_cons,h1];have fh:(v :: acc)[acc.length-j+1]! = acc[acc.length-j]!:=rfl;rw[fh];exact i8 j (mem_Icc.2 ⟨hj.1,ve⟩)
    ·have h6:j=d:=by omega
     have h1:acc.length+1-j=0:=by omega
     rw[List.length_cons,h1,h6];have h0:(v :: acc)[0]! = v:=rfl;rw[h0];exact hv)
   refine ⟨by rw[b6.1,List.length_cons,List.length_cons];omega,λ j hj↦ ?_⟩
   simp only[mem_Icc,List.length_cons] at hj;exact b6.2 j (mem_Icc.2 ⟨hj.1,by rw[List.length_cons];omega⟩)
 have tw:∀ c∈v8,c.2=2∨c.2=3∨c.2=4:=by decide
 have h4:v8.length=36:=by decide
 have h0:=vu v8 1 [] tw rfl (by simp)
 rw[List.length_nil,zero_add,h4] at h0;exact h0
lemma tA {ps:List ℕ} (f8:ps.Nodup) (bv:ps.Pairwise (· > ·))
  (g6:∀ p∈ps,p.Prime∧13< p∧p≤2200) :
  let res:=ps.foldl
   (λ (r,o) p↦ yC (xF p 12000) (p*(p-1)) (p-1) (p*p) (xB p 12000) r o)
   ([S_sc],(0:ℕ))
  1≤ res.1.length∧res.1.length≤2461 ∧
  ∀ F:ℕ→ R,Monotone F→ (∀ k,0≤F k)→ (∀ k,F k≤1) →
   ∑' m:ℕ,z5 ps.toFinset m*(if Squarefree m then F (xA ps.toFinset m) else 0) ≤
    (res.2:R)/sR+∑ j∈range res.1.length,((res.1[j]! : R)/sR)*F j:=by
 have h8:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h5:∀ p:ℕ,xB p 12000≤2460:=by
  intro p;unfold xB;split_ifs <;> norm_num
 have h6:∀ (l:List ℕ) (S:E) (r:List ℕ) (ov:ℕ),
   l.Nodup→ l.Pairwise (· > ·) →
   (∀ q∈S,q.Prime)→ (∀ p∈l,p.Prime∧13< p∧p≤2200) →
   (∀ p∈l,p ∉ S) →
   1≤ r.length→ r.length≤2461 →
   (∀ p∈l,r.length≤ xB p 12000+1) →
   (∀ F:ℕ→ R,Monotone F→ (∀ k,0≤F k)→ (∀ k,F k≤1) →
    ∑' m:ℕ,z5 S m*(if Squarefree m then F (xA S m) else 0) ≤
     (ov:R)/sR+∑ j∈range r.length,((r[j]! : R)/sR)*F j) →
   let res:=l.foldl
    (λ (r,o) p↦ yC (xF p 12000) (p*(p-1)) (p-1) (p*p) (xB p 12000) r o)
    (r,ov)
   1≤ res.1.length∧res.1.length≤2461 ∧
   ∀ F:ℕ→ R,Monotone F→ (∀ k,0≤F k)→ (∀ k,F k≤1) →
    ∑' m:ℕ,z5 (l.toFinset ∪ S) m*(if Squarefree m then F (xA (l.toFinset ∪ S) m) else 0) ≤
     (res.2:R)/sR+∑ j∈range res.1.length,((res.1[j]! : R)/sR)*F j:=by
  intro l
  induction l with
  | nil =>
   intro S r ov _ _ _ _ _ f5 i7 _ f3;simp only[List.foldl_nil,List.toFinset_nil,XZ];exact ⟨f5,i7,f3⟩
  | cons p rest ih =>
   intro S r ov k8 bn hS dk c3 f5 i7 bq f3;rw[Zf] at k8;rw[ZN] at bn;have hp:=dk p (by simp)
   have h4:p ∉ S:=c3 p (by simp)
   have h1:=s6 hS hp.1 h4 (bq p (by simp)) ov f3
   set res1:=yC (xF p 12000) (p*(p-1)) (p-1) (p*p) (xB p 12000) r ov;have h3:res1.1.length≤2461:=h1.1.trans (QL (h5 p) 1);have h2:∀ q∈rest,res1.1.length≤ xB q 12000+1:=by
    intro q hq;have g2:q< p:=bn.1 q hq;exact h1.1.trans (QL (t0 g2.le) 1)
   have b6:=ih (insert p S) res1.1 res1.2 k8.2 bn.2
    (λ q hq↦ by rcases mem_insert.1 hq with rfl | hq;exact hp.1;exact hS q hq)
    (λ q hq↦ dk q (by simp[hq]))
    (λ q hq o8↦ by
     rcases mem_insert.1 o8 with rfl | f7
     ·exact k8.1 hq
     ·exact c3 q (by simp[hq]) f7)
    (h1.2.1 f5) h3 h2 h1.2.2
   have k4:(p :: rest).toFinset ∪ S=rest.toFinset ∪ insert p S:=by
    ext x;simp only[List.toFinset_cons,mem_union,mem_insert];tauto
   rw[k4];exact b6
 have h7:∀ F:ℕ→ R,Monotone F→ (∀ k,0≤F k)→ (∀ k,F k≤1) →
   ∑' m:ℕ,z5 ∅ m*(if Squarefree m then F (xA ∅ m) else 0) ≤
    ((0:ℕ):R)/sR+∑ j∈range ([S_sc]:List ℕ).length,(([S_sc][j]! : R)/sR)*F j:=by
  intro F _ _ _;rw[Zv 1 (λ m hm↦ by
   have h9 : ¬ z3 ∅ m:=by
    intro b9;obtain ⟨q,hq,a7⟩:=Qx hm;exact notMem_empty q (b9.2 q hq a7)
   simp[z5,h9])]
  simp[z5,yF,yN,xA,QR h8.ne']
 have h0:=h6 ps ∅ [S_sc] 0 f8 bv (by simp) g6 (by simp) (by simp) (by simp)
  (λ p _↦ by simp) h7
 simp only[XX] at h0;exact h0
lemma t7:exp ((2460:R)/12000)≤(100:R)/81:=by
 have i6:(0:R)≤19/81:=by norm_num
 have ag:(19:R)/81≤1:=by norm_num
 have h0:=vS i6 ag;have h1:(2460:R)/12000≤ log (1+19/81):=by norm_num at h0 ⊢;linarith
 have h2:(1:R)+19/81=100/81:=by norm_num
 rw[h2] at h1
 calc exp ((2460:R)/12000)≤ exp (log (100/81)):=Q2.2 h1
   _=100/81:=Zx (by norm_num)
lemma wW!_eq {l:List ℕ} (h:1≤ l.length):l.getLast! = l[l.length-1]!:=by
 induction l with
 | nil=>simp at h
 | cons a t ih =>
  cases t with
  | nil=>rfl
  | cons b t' =>
   have h0:1≤(b :: t').length:=by simp
   have h1:(a :: b :: t').getLast! = (b :: t').getLast!:=by
    simp[List.getLast!,List.getLastD]
   have h2:(a :: b :: t')[(a :: b :: t').length-1]! = (b :: t')[(b :: t').length-1]!:=by
    simp only[List.length_cons,Nat.add_sub_cancel];rfl
   rw[h1,h2,ih h0]
lemma rD (rHi qt:List ℕ) (ov qRem:ℕ) :
  let ubTab:=x7 rHi ov qt qRem
  ubTab.length=rHi.length ∧
  ∀ k< rHi.length,
   ubTab[k]! = min S_sc (ov+(rHi.drop k).sum +
    z2 (∑ d∈Icc 1 (min k qt.length),rHi[k-d]!*qt[d-1]!) SQ_sc +
    z2 (qRem*S_sc) SQ_sc):=by
 set sufs:=yV rHi;set h5:=y4 rHi qt;set h0:=z2 (qRem*S_sc) SQ_sc;have h3:=uV rHi;have h4:=uH rHi qt;have h6:∀ (ss cs acc:List ℕ),ss.length=cs.length →
   (x7.combine ov h0 ss cs acc).length=acc.length+ss.length ∧
   (∀ i< acc.length,(x7.combine ov h0 ss cs acc)[i]! = acc[acc.length-1 - i]!) ∧
   (∀ i< ss.length,(x7.combine ov h0 ss cs acc)[acc.length+i]! =
    min S_sc (ov+ss[i]!+z2 cs[i]! SQ_sc+h0)):=by
  intro ss
  induction ss with
  | nil =>
   intro cs acc am
   cases cs with
   | nil =>
    simp only[x7.combine,List.length_reverse,List.length_nil,add_zero];refine ⟨trivial,λ i hi↦ ?_,λ i hi↦ by omega⟩
    simp only[List.getElem!_eq_getElem?_getD,List.getElem?_reverse hi]
   | cons _ _=>simp at am
  | cons s ss' ih =>
   intro cs acc am
   cases cs with
   | nil=>simp at am
   | cons c cs' =>
    simp only[x7.combine,List.length_cons] at am ⊢;set v:=min S_sc (ov+s+z2 c SQ_sc+h0);have b6:=ih cs' (v :: acc) (by omega)
    refine ⟨by rw[b6.1,List.length_cons];omega,?_,?_⟩
    ·intro i hi
     have h1:=b6.2.1 i (by rw[List.length_cons];omega)
     rw[h1,List.length_cons];have h7:acc.length+1-1 - i=(acc.length-1 - i)+1:=by omega
     rw[h7];rfl
    ·intro i hi
     cases i with
     | zero =>
      have h1:=b6.2.1 acc.length (by rw[List.length_cons];omega)
      rw[add_zero,h1,List.length_cons,Nat.add_sub_cancel,Nat.sub_self];rfl
     | succ i' =>
      have h1:=b6.2.2 i' (by omega)
      rw[List.length_cons] at h1;have h8:acc.length+(i'+1)=acc.length+1+i':=by omega
      rw[h8,h1];rfl
 have h2:=h6 sufs h5 [] (by rw[h3.1,h4.1])
 dsimp only;have h9:x7 rHi ov qt qRem=x7.combine ov h0 sufs h5 []:=rfl;rw[h9];refine ⟨by rw[h2.1,List.length_nil,zero_add,h3.1],λ k hk↦ ?_⟩
 have h1:=h2.2.2 k (by rw[h3.1];exact hk)
 rw[List.length_nil,zero_add] at h1;rw[h1,h3.2 k hk,h4.2 k hk]
lemma uJ {D:ℕ} (hD:2200≤D)
  {rHi qt:List ℕ} {ov qRem:ℕ}
  (f5:1≤ rHi.length) (i7:rHi.length≤2461)
  (au:∀     F:ℕ→ R,Monotone F→ (∀ k,0≤F k)→ (∀ k,F k≤1) →
   ∑' m:ℕ,z5 (z0 13 2200) m*(if Squarefree m then F (xA (z0 13 2200) m) else 0) ≤
    (ov:R)/sR+∑ j∈range rHi.length,((rHi[j]! : R)/sR)*F j)
  (iy:qt.length=35)
  (tu:∀  d∈Icc (1:ℕ) 35,
   z4 (z0 2200 D) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
    (qt[d-1]! : R)/(SQ_sc:R))
  (xh:z4    (z0 2200 D) (λ r↦ Squarefree r∧exp ((36:R)/12000)≤ g r) ≤
    (qRem:R)/(SQ_sc:R)) :
  let ubTab:=x7 rHi ov qt qRem
  let ubLast:=ubTab.getLast!
  ubTab.length=rHi.length ∧
  (∀ k:ℕ,k≤2460 →
   z4 (z0 13 D) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
    (ubTab.getD k ubLast:R)/sR) ∧
  z4 (z0 13 D) (λ r↦ Squarefree r∧(100:R)/81≤ g r) ≤
   (ubLast:R)/sR:=by
 have he:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have vz:(0:R)<(SQ_sc:R):=by unfold SQ_sc;norm_num
 have hf:0<SQ_sc:=by unfold SQ_sc;norm_num
 have hg:=rD rHi qt ov qRem;dsimp only at hg ⊢;generalize sc:x7 rHi ov qt qRem=ubTab at hg ⊢;set h7:=z2 (qRem*S_sc) SQ_sc;have h3:ubTab.length=rHi.length:=hg.1;have h9:∀ k< rHi.length,
   ubTab[k]! = min S_sc (ov+(rHi.drop k).sum +
    z2 (∑ d∈Icc 1 (min k 35),rHi[k-d]!*qt[d-1]!) SQ_sc+h7):=by
  intro k hk;simpa only [iy] using hg.2 k hk
 set S1:=z0 13 2200;set S2:=z0 2200 D;have c9:∀ p∈S1,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have d7:∀ p∈S2,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have h8:Disjoint S1 S2:=Qm.2 λ p h1 h2↦ by
  have a:=(mem_Ioc.1 (mem_filter.1 h1).1).2;have b:=(mem_Ioc.1 (mem_filter.1 h2).1).1;omega
 have hi:z0 13 D=S1 ∪ S2:=by
  ext p;simp only[S1,S2,z0,mem_union,mem_filter,mem_Ioc];constructor
  ·rintro ⟨⟨h1,h2⟩,hp⟩
   by_cases wt:p≤2200
   ·left;exact ⟨⟨h1,wt⟩,hp⟩
   ·right;exact ⟨⟨by omega,h2⟩,hp⟩
  ·rintro (⟨⟨h1,h2⟩,hp⟩ | ⟨⟨h1,h2⟩,hp⟩) <;> exact ⟨⟨by omega,by omega⟩,hp⟩
 have h4:∀ k< rHi.length,
   z4 (z0 13 D) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
    (ubTab[k]! : R)/sR:=by
  intro k hk;have hu:z4 (z0 13 D) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r)≤1 :=
   yS (λ p hp↦ (mem_filter.1 hp).2) _
  rw[h9 k hk];rcases min_cases S_sc (ov+(rHi.drop k).sum +
    z2 (∑ d∈Icc 1 (min k 35),rHi[k-d]!*qt[d-1]!) SQ_sc+h7) with ⟨bp,_⟩ | ⟨bp,_⟩
  ·rw[bp,QR he.ne'];exact hu
  ·rw[bp]
   let F:ℕ→ R:=fun j =>
    if j+35< k then 0
    else z4 S2 (λ r2↦ Squarefree r2∧exp ((k:R)/12000)≤ exp ((j:R)/12000)*g r2)
   have cn:∀ j,0≤F j:=fun j=>by dsimp only[F];split_ifs;exact Qp 0;exact zF d7 _
   have bm:∀ j,F j≤1:=fun j=>by dsimp only[F];split_ifs;exact Q4;exact yS d7 _
   have hn:Monotone F:=by
    intro j1 j2 hj;dsimp only[F]
    by_cases h1:j1+35< k
    ·rw[Qf h1];split_ifs;exact Qp 0;exact zF d7 _
    ·rw[Qe h1,Qe (by omega)]
     refine zI d7 λ r2 _ i7↦ ⟨i7.1,i7.2.trans ?_⟩;exact Qc (Q2.2 (Qb (by exact_mod_cast hj) (by norm_num))) (yQ r2)
   have xm:z4    (z0 13 D) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
     (∑' r1:ℕ,z5 S1 r1*(if Squarefree r1 then F (xA S1 r1) else 0)) +
     z4 S2 (λ r2↦ Squarefree r2∧exp ((36:R)/12000)≤ g r2):=by
    rw[hi,yR c9 d7 h8];have dg:=z9 c9 (f:=fun r1=>z4 S2 (λ r2↦ Squarefree (r1*r2)∧exp ((k:R)/12000)≤ g (r1*r2)))
     (C:=1) (λ _↦ zF d7 _) (λ _↦ yS d7 _)
    have bu:=z9 c9 (f:=fun r1=>if Squarefree r1 then F (xA S1 r1) else 0)
     (C:=1) (λ _↦ by split_ifs;exact cn _;exact Qp 0) (λ _↦ by split_ifs;exact bm _;exact Q4)
    have hl:z4 S2 (λ r2↦ Squarefree r2∧exp ((36:R)/12000)≤ g r2) =
      ∑' r1:ℕ,z5 S1 r1*z4 S2 (λ r2↦ Squarefree r2∧exp ((36:R)/12000)≤ g r2):=by
     rw[tsum_mul_right,xV S1 c9,one_mul]
    rw[hl,<-bu.tsum_add ((yM S1 c9).mul_right _)];refine dg.tsum_le_tsum (λ r1↦ ?_) (bu.add ((yM S1 c9).mul_right _))
    by_cases f5:z3 S1 r1
    ·have dp:=zE S1 c9 r1
     rw[<-mul_add];refine Qa ?_ dp
     by_cases hh:Squarefree r1
     ·rw[Qf hh]
      have ha:=rP c9 f5 hh
      by_cases a8:xA S1 r1+35< k
      ·dsimp only[F];rw[Qf a8,zero_add]
       refine zI d7 λ r2 i7 h↦ ?_;have h6:=zV h8 f5 i7;have ht:Squarefree r2:=(Zp h6).1 h.1 |>.2;refine ⟨ht,?_⟩;rw[v6 h6] at h;have wn:exp ((xA S1 r1:R)/12000)*exp ((36:R)/12000)≤ exp ((k:R)/12000):=by
        rw[<-ZL,<-add_div];exact Q2.2 (Qb (by exact_mod_cast (by omega:xA S1 r1+36≤ k)) (by norm_num))
       have hq:exp ((xA S1 r1:R)/12000)*exp ((36:R)/12000)≤ exp ((xA S1 r1:R)/12000)*g r2 :=
        wn.trans (h.2.trans (Qc ha (yQ r2)))
       exact XH hq (QG _)
      ·dsimp only[F];rw[Qe a8]
       have h1:z4 S2 (λ r2↦ Squarefree (r1*r2)∧exp ((k:R)/12000)≤ g (r1*r2)) ≤
         z4 S2 (λ r2↦ Squarefree r2∧exp ((k:R)/12000)≤ exp ((xA S1 r1:R)/12000)*g r2):=by
        refine zI d7 λ r2 i7 h↦ ?_;have h6:=zV h8 f5 i7;refine ⟨(Zp h6).1 h.1 |>.2,?_⟩;rw[v6 h6] at h;exact h.2.trans (Qc ha (yQ r2))
       linarith [zF d7 (λ r2↦ Squarefree r2∧exp ((36:R)/12000)≤ g r2)]
     ·rw[Qe hh,zero_add]
      have h0:z4 S2 (λ r2↦ Squarefree (r1*r2)∧exp ((k:R)/12000)≤ g (r1*r2))=0:=by
       rw[zM d7 (Q:=fun _=>False) (λ r2 i7↦ by
        have h6:=zV h8 f5 i7;simp[Zp h6,hh]),x6]
      rw[h0];exact zF d7 _
    ·simp[z5,f5]
   have zy:=au F hn cn bm;have qx:∑ j∈range rHi.length,((rHi[j]! : R)/sR)*F j =
     (∑ j∈range k,((rHi[j]! : R)/sR)*F j) +
     (∑ j∈Ico k rHi.length,((rHi[j]! : R)/sR)*F j):=by
    have k4:range rHi.length=range k ∪ Ico k rHi.length:=by
     ext j;simp only[mem_union,mem_range,mem_Ico];omega
    rw[k4,sum_union (Qm.2 λ j h1 h2↦ by simp at h1 h2;omega)]
   have si:∑      j∈Ico k rHi.length,((rHi[j]! : R)/sR)*F j ≤
     ((rHi.drop k).sum:R)/sR:=by
    calc ∑ j∈Ico k rHi.length,((rHi[j]! : R)/sR)*F j
        ≤ ∑ j∈Ico k rHi.length,((rHi[j]! : R)/sR)*1 :=
          QE λ j _↦ Qa (bm j) (by positivity)
      _=((∑ j∈Ico k rHi.length,rHi[j]! : ℕ):R)/sR:=by
          simp only[mul_one,Nat.cast_sum,sum_div]
      _=((rHi.drop k).sum:R)/sR:=by rw[<-xS]
   have rv:∑       j∈range k,((rHi[j]! : R)/sR)*F j ≤
     (z2 (∑ d∈Icc 1 (min k 35),rHi[k-d]!*qt[d-1]!) SQ_sc:R)/sR:=by
    have hs:∑ j∈range k,((rHi[j]! : R)/sR)*F j =
      ∑ d∈Icc 1 (min k 35),((rHi[k-d]! : R)/sR)*F (k-d):=by
     have hr:∑ j∈range k,((rHi[j]! : R)/sR)*F j =
       ∑ j∈(range k).filter (λ j↦ ¬ (j+35< k)),((rHi[j]! : R)/sR)*F j:=by
      rw[ZD];refine Qs rfl λ j _↦ ?_
      by_cases h:j+35< k
      ·rw[Qe (not_not.2 h)];dsimp only[F];rw[Qf h,mul_zero]
      ·rw[Qf h]
     rw[hr];refine ZP (λ j _↦ k-j) ?_ ?_ ?_ ?_
     ·intro j hj;simp only[mem_filter,mem_range] at hj
      exact mem_Icc.2 ⟨by omega,by omega⟩
     ·intro j1 h1 j2 h2 a5;simp only[mem_filter,mem_range] at h1 h2;omega
     ·intro d hd;simp only[mem_Icc] at hd
      exact ⟨k-d,mem_filter.2 ⟨mem_range.2 (by omega),by omega⟩,by omega⟩
     ·intro j hj;simp only[mem_filter,mem_range] at hj
      have:k-(k-j)=j:=by omega
      rw[this]
    rw[hs];have ho:∀ d∈Icc 1 (min k 35),
      ((rHi[k-d]! : R)/sR)*F (k-d) ≤
       (((rHi[k-d]!*qt[d-1]! : ℕ):R)/(SQ_sc:R))/sR:=by
     intro d hd;simp only[mem_Icc] at hd;have wi:F (k-d)≤(qt[d-1]! : R)/(SQ_sc:R):=by
      dsimp only[F];rw[Qe (by omega)]
      have hm:z4 S2 (λ r2↦ Squarefree r2∧exp ((k:R)/12000)≤ exp (((k-d:ℕ):R)/12000)*g r2) =
        z4 S2 (λ r2↦ Squarefree r2∧exp ((d:R)/12000)≤ g r2):=by
       refine zM d7 λ r2 _↦ ?_;have hv:exp ((k:R)/12000)=exp (((k-d:ℕ):R)/12000)*exp ((d:R)/12000):=by
        rw[<-ZL,<-add_div,<-Nat.cast_add,XW (by omega)]
       rw[hv,mul_le_mul_iff_right₀ (QG _)]
      rw[hm];exact tu d (mem_Icc.2 ⟨hd.1,by omega⟩)
     have dn:=Qa wi (by positivity:(0:R)≤(rHi[k-d]! : R)/sR)
     rw[Nat.cast_mul];linarith [show ((rHi[k-d]! : R)/sR)*((qt[d-1]! : R)/(SQ_sc:R)) =
       ((rHi[k-d]! : R)*(qt[d-1]! : R)/(SQ_sc:R))/sR by ring]
    calc ∑ d∈Icc 1 (min k 35),((rHi[k-d]! : R)/sR)*F (k-d)
        ≤ ∑ d∈Icc 1 (min k 35),(((rHi[k-d]!*qt[d-1]! : ℕ):R)/(SQ_sc:R))/sR :=
          QE ho
      _=(((∑ d∈Icc 1 (min k 35),rHi[k-d]!*qt[d-1]! : ℕ):R)/(SQ_sc:R))/sR:=by
          rw[Nat.cast_sum,sum_div,sum_div]
      _≤(z2 (∑ d∈Icc 1 (min k 35),rHi[k-d]!*qt[d-1]!) SQ_sc:R)/sR :=
          Qb (z8 hf) he.le
   have rc:(qRem:R)/(SQ_sc:R)≤(h7:R)/sR:=by
    dsimp only[h7];have hc:=z8 (a:=qRem*S_sc) hf;rw[le_div_iff₀ he]
    calc (qRem:R)/(SQ_sc:R)*sR=((qRem*S_sc:ℕ):R)/(SQ_sc:R):=by push_cast;ring
      _≤(z2 (qRem*S_sc) SQ_sc:R):=hc
   rw[Nat.cast_add,Nat.cast_add,Nat.cast_add];simp only[add_div];linarith
 have h5:ubTab.getLast! = ubTab[rHi.length-1]!:=by
  rw[wW!_eq (by rw[h3];exact f5),h3]
 refine ⟨h3,?_,?_⟩
 ·intro k hk
  by_cases k5:k< rHi.length
  ·have hb:ubTab.getD k ubTab.getLast! = ubTab[k]!:=by
    simp only[List.getD_eq_getElem?_getD,List.getElem!_eq_getElem?_getD,List.getElem?_eq_getElem (by rw[h3];exact k5)]
    rfl
   rw[hb];exact h4 k k5
  ·have hb:ubTab.getD k ubTab.getLast! = ubTab.getLast!:=by
    rw[List.getD_eq_getElem?_getD,List.getElem?_eq_none (by rw[h3];omega)];rfl
   rw[hb,h5];refine Zg ?_ (h4 (rHi.length-1) (by omega))
   refine zI (λ p hp↦ (mem_filter.1 hp).2) λ r _ h↦ ⟨h.1,Zg ?_ h.2⟩;exact Q2.2 (Qb (by exact_mod_cast (by omega:rHi.length-1≤ k)) (by norm_num))
 ·rw[h5]
  refine Zg ?_ (h4 (rHi.length-1) (by omega))
  refine zI (λ p hp↦ (mem_filter.1 hp).2) λ r _ h↦ ⟨h.1,Zg ?_ h.2⟩
  calc exp (((rHi.length-1:ℕ):R)/12000)
      ≤ exp ((2460:R)/12000) :=
        Q2.2 (Qb (by exact_mod_cast (by omega:rHi.length-1≤2460)) (by norm_num))
    _≤100/81:=t7
def yB (r:ℕ):Prop:=∀ q∈z0 13 100,¬ q^2 ∣ r
def xX (k r:ℕ):Prop :=
 yB r ∧
  (k≤ zS (z0 13 800) r ∨
   ∃ d∈({1,2,3,4}:E),d≤ k∧zS (z0 13 800) r=k-d∧∃ q∈y7 d,q ∣ r)
def zK (mp r:ℕ):Prop :=
 (mp ∣ r∧¬ mp^2 ∣ r) ∧
  (∀ p∈(z0 13 800).erase mp,¬ p ∣ r) ∧
  (∀ q∈y7 1,¬ q ∣ r)
lemma rI {ps:List ℕ} (f8:ps.Nodup) (bv:ps.Pairwise (· > ·))
  (g6:∀ p∈ps,p.Prime∧13< p∧p≤800) :
  let rLo:=ps.foldl
   (λ r p ↦
    if p≤100 then zZ (x5 p 4000) (p*(p-1)) (p-1) (p*p) (xB p 4000) r
    else zZ (x5 p 4000) (p-1) 1 p (xB p 4000) r)
   [S_sc]
  1≤ rLo.length∧rLo.length≤821 ∧
  ∀ k< rLo.length,(rLo[k]! : R)/sR ≤
   z4 ps.toFinset (λ m↦ (∀ q∈ps.toFinset,q≤100→ ¬ q^2 ∣ m)∧zS ps.toFinset m=k):=by
 have h8:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h4:∀ p:ℕ,xB p 4000≤820:=by
  intro p;unfold xB;split_ifs <;> norm_num
 have h6:∀ (l:List ℕ) (S:E) (r:List ℕ),
   l.Nodup→ l.Pairwise (· > ·) →
   (∀ q∈S,q.Prime)→ (∀ p∈l,p.Prime∧13< p∧p≤800) →
   (∀ p∈l,p ∉ S) →
   1≤ r.length→ r.length≤821 →
   (∀ p∈l,r.length≤ xB p 4000+1) →
   (∀ k< r.length,(r[k]! : R)/sR ≤
    z4 S (λ m↦ (∀ q∈S,q≤100→ ¬ q^2 ∣ m)∧zS S m=k)) →
   let out:=l.foldl
    (λ r p ↦
     if p≤100 then zZ (x5 p 4000) (p*(p-1)) (p-1) (p*p) (xB p 4000) r
     else zZ (x5 p 4000) (p-1) 1 p (xB p 4000) r) r
   1≤ out.length∧out.length≤821 ∧
   ∀ k< out.length,(out[k]! : R)/sR ≤
    z4 (l.toFinset ∪ S) (λ m↦ (∀ q∈l.toFinset ∪ S,q≤100→ ¬ q^2 ∣ m)∧zS (l.toFinset ∪ S) m=k):=by
  intro l
  induction l with
  | nil =>
   intro S r _ _ _ _ _ f5 i7 _ f3;simp only[List.foldl_nil,List.toFinset_nil,XZ];exact ⟨f5,i7,f3⟩
  | cons p rest ih =>
   intro S r k8 bn hS dk c3 f5 i7 bq f3;rw[Zf] at k8;rw[ZN] at bn;have hp:=dk p (by simp)
   have h3:p ∉ S:=c3 p (by simp)
   have h1:=s7 hS hp.1 h3 hp.2.2 (bq p (by simp)) f3
   set r1:=if p≤100 then zZ (x5 p 4000) (p*(p-1)) (p-1) (p*p) (xB p 4000) r
    else zZ (x5 p 4000) (p-1) 1 p (xB p 4000) r
   have h5:r1.length≤821:=h1.1.trans (QL (h4 p) 1);have h2:∀ q∈rest,r1.length≤ xB q 4000+1:=fun q hq =>
    h1.1.trans (QL (t0 (bn.1 q hq).le) 1)
   have b6:=ih (insert p S) r1 k8.2 bn.2
    (λ q hq↦ by rcases mem_insert.1 hq with rfl | hq;exact hp.1;exact hS q hq)
    (λ q hq↦ dk q (by simp[hq]))
    (λ q hq o8↦ by rcases mem_insert.1 o8 with rfl | f7;exact k8.1 hq;exact c3 q (by simp[hq]) f7)
    (h1.2.1 f5) h5 h2 h1.2.2
   have k4:(p :: rest).toFinset ∪ S=rest.toFinset ∪ insert p S:=by
    ext x;simp only[List.toFinset_cons,mem_union,mem_insert];tauto
   rw[k4];exact b6
 have h7:∀ k<([S_sc]:List ℕ).length,(([S_sc][k]! : ℕ):R)/sR ≤
   z4 ∅ (λ m↦ (∀ q∈(∅ : E),q≤100→ ¬ q^2 ∣ m)∧zS ∅ m=k):=by
  intro k hk;have mx:k=0:=by simp at hk;omega
  subst mx;rw[rJ];simp[zS,QR h8.ne']
 have h0:=h6 ps ∅ [S_sc] f8 bv (by simp) g6 (by simp) (by simp) (by simp)
  (λ p _↦ by simp) h7
 simp only[XX] at h0;exact h0
lemma rE (rLo lt:List ℕ) :
  let lbTab:=xC rLo lt
  lbTab.length=rLo.length ∧
  ∀ k< rLo.length,
   lbTab[k]! = (rLo.drop k).sum +
    (∑ d∈Icc 1 (min k lt.length),rLo[k-d]!*lt[d-1]!)/SQ_sc:=by
 set sufs:=yV rLo;set h4:=y4 rLo lt;have h2:=uV rLo;have h3:=uH rLo lt;have h5:∀ (ss cs acc:List ℕ),ss.length=cs.length →
   (xC.combine ss cs acc).length=acc.length+ss.length ∧
   (∀ i< acc.length,(xC.combine ss cs acc)[i]! = acc[acc.length-1 - i]!) ∧
   (∀ i< ss.length,(xC.combine ss cs acc)[acc.length+i]! = ss[i]!+cs[i]! / SQ_sc):=by
  intro ss
  induction ss with
  | nil =>
   intro cs acc am
   cases cs with
   | nil =>
    simp only[xC.combine,List.length_reverse,List.length_nil,add_zero];refine ⟨trivial,λ i hi↦ ?_,λ i hi↦ by omega⟩
    simp only[List.getElem!_eq_getElem?_getD,List.getElem?_reverse hi]
   | cons _ _=>simp at am
  | cons s ss' ih =>
   intro cs acc am
   cases cs with
   | nil=>simp at am
   | cons c cs' =>
    simp only[xC.combine,List.length_cons] at am ⊢;have b6:=ih cs' ((s+c/SQ_sc) :: acc) (by omega)
    refine ⟨by rw[b6.1,List.length_cons];omega,?_,?_⟩
    ·intro i hi
     have h1:=b6.2.1 i (by rw[List.length_cons];omega)
     rw[h1,List.length_cons];have h6:acc.length+1-1 - i=(acc.length-1 - i)+1:=by omega
     rw[h6];rfl
    ·intro i hi
     cases i with
     | zero =>
      have h1:=b6.2.1 acc.length (by rw[List.length_cons];omega)
      rw[add_zero,h1,List.length_cons,Nat.add_sub_cancel,Nat.sub_self];rfl
     | succ i' =>
      have h1:=b6.2.2 i' (by omega)
      rw[List.length_cons] at h1;have h7:acc.length+(i'+1)=acc.length+1+i':=by omega
      rw[h7,h1];rfl
 have h0:=h5 sufs h4 [] (by rw[h2.1,h3.1])
 dsimp only;have h8:xC rLo lt=xC.combine sufs h4 []:=rfl;rw[h8];refine ⟨by rw[h0.1,List.length_nil,zero_add,h2.1],λ k hk↦ ?_⟩
 have h1:=h0.2.2 k (by rw[h2.1];exact hk)
 rw[List.length_nil,zero_add] at h1;rw[h1,h2.2 k hk,h3.2 k hk]
lemma r3 {rLo:List ℕ} (f5:1≤ rLo.length) (i7:rLo.length≤821)
  (au:∀ k< rLo.length,(rLo[k]! : R)/sR ≤
   z4 (z0 13 800) (λ m↦ yB m∧zS (z0 13 800) m=k)) :
  let lt:=x4.1
  let lbTab:=xC rLo lt
  lbTab.length=rLo.length ∧
  (∀ k:ℕ,(lbTab.getD k 0:R)/sR≤ z4 (z0 13 4000) (xX k)) ∧
  (∀ k r,z3 (z0 13 4000) r→ xX k r→ exp ((k:R)/4000)≤ g r) ∧
  (∀ mp∈({31,127}:E),
   ((rLo.head!*x4.2/(mp*SQ_sc):ℕ):R)/sR ≤
    z4 (z0 13 4000) (zK mp)):=by
 have hI:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have hV:(0:R)<(SQ_sc:R):=by unfold SQ_sc;norm_num
 have hu:=sT;have hB:=rE rLo x4.1;dsimp only at hu hB ⊢;generalize sl:x4=ltPair at hu hB ⊢;generalize sr:xC rLo ltPair.1=lbTab at hB ⊢;set lt:=ltPair.1;set p1Lo:=ltPair.2;have hg:lbTab.length=rLo.length:=hB.1;have hA:∀ k< rLo.length,
   lbTab[k]! = (rLo.drop k).sum+(∑ d∈Icc 1 (min k 4),rLo[k-d]!*lt[d-1]!)/SQ_sc:=by
  intro k hk;simpa only [hu.1] using hB.2 k hk
 set S1:=z0 13 800;set S2:=z0 800 4000;have c9:∀ p∈S1,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have d7:∀ p∈S2,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have hn:∀ p∈z0 13 4000,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have h6:Disjoint S1 S2:=Qm.2 λ p h1 h2↦ by
  have a:=(mem_Ioc.1 (mem_filter.1 h1).1).2;have b:=(mem_Ioc.1 (mem_filter.1 h2).1).1;omega
 have ho:z0 13 4000=S1 ∪ S2:=by
  ext p;simp only[S1,S2,z0,mem_union,mem_filter,mem_Ioc];constructor
  ·rintro ⟨⟨h1,h2⟩,hp⟩
   by_cases h8:p≤800
   ·left;exact ⟨⟨h1,h8⟩,hp⟩
   ·right;exact ⟨⟨by omega,h2⟩,hp⟩
  ·rintro (⟨⟨h1,h2⟩,hp⟩ | ⟨⟨h1,h2⟩,hp⟩) <;> exact ⟨⟨by omega,by omega⟩,hp⟩
 have h7:∀ s1 s2,z3 S1 s1→ z3 S2 s2→ zS S1 (s1*s2)=zS S1 s1:=by
  intro s1 s2 _ b7;unfold zS;refine Qs rfl λ p hp↦ ?_;have hv:Nat.Coprime p s2:=(c9 p hp).coprime_iff_not_dvd.2 λ hd ↦
   Qm.1 h6 hp (b7.2 p (c9 p hp) hd)
  simp[hv.dvd_mul_right]
 have hf:∀ s1 s2,z3 S1 s1→ z3 S2 s2→ (yB (s1*s2)↔ yB s1):=by
  intro s1 s2 _ b7;unfold yB;refine forall₂_congr λ q hq↦ ?_;have hP:q∈S1:=by simp only[S1,z0,mem_filter,mem_Ioc] at hq ⊢;exact ⟨⟨hq.1.1,by omega⟩,hq.2⟩
  have hv:Nat.Coprime (q^2) s2:=Qk 2
   ((c9 q hP).coprime_iff_not_dvd.2 λ hd↦ Qm.1 h6 hP (b7.2 q (c9 q hP) hd))
  simp[hv.dvd_mul_right]
 have he:∀ d,y7 d ⊆ S2:=fun d=>QM _ _;have hH:∀ d s1 s2,z3 S1 s1→ z3 S2 s2 →
   ((∃ q∈y7 d,q ∣ s1*s2)↔ (∃ q∈y7 d,q ∣ s2)):=by
  intro d s1 s2 b8 _;refine exists_congr λ q↦ Z3 λ hq↦ ?_;have hl:q∈S2:=he d hq;have hv:Nat.Coprime q s1:=(d7 q hl).coprime_iff_not_dvd.2 λ hd ↦
   Qm.1 h6 (b8.2 q (d7 q hl) hd) hl
  exact hv.dvd_mul_left
 have j3:∀ k< rLo.length,(lbTab[k]! : R)/sR≤ z4 (z0 13 4000) (xX k):=by
  intro k hk;rw[hA k hk,Nat.cast_add,add_div];have uc:((rLo.drop k).sum:R)/sR ≤
    z4 (z0 13 4000) (λ r↦ yB r∧k≤ zS S1 r):=by
   rw[xS,Nat.cast_sum,sum_div];have sv:z4 (z0 13 4000) (λ r↦ ∃ j∈Ico k rLo.length,yB r∧zS S1 r=j) =
     ∑ j∈Ico k rLo.length,z4 (z0 13 4000) (λ r↦ yB r∧zS S1 r=j) :=
    wA hn _ _ (λ i _ j _ my r _ ⟨h1,h2⟩↦ my (h1.2.symm.trans h2.2))
   have xl:z4 (z0 13 4000) (λ r↦ ∃ j∈Ico k rLo.length,yB r∧zS S1 r=j) ≤
     z4 (z0 13 4000) (λ r↦ yB r∧k≤ zS S1 r) :=
    zI hn λ r _ ⟨j,hj,b3,a5⟩↦ ⟨b3,by rw[a5];exact (mem_Ico.1 hj).1⟩
   have se:∑ j∈Ico k rLo.length,(rLo[j]! : R)/sR ≤
     ∑ j∈Ico k rLo.length,z4 (z0 13 4000) (λ r↦ yB r∧zS S1 r=j):=by
    refine QE λ j hj↦ ?_;have bh:=(mem_Ico.1 hj).2;have a5:z4 (z0 13 4000) (λ r↦ yB r∧zS S1 r=j) =
      z4 S1 (λ s1↦ yB s1∧zS S1 s1=j):=by
     rw[ho,zQ c9 d7 h6 (P1:=fun s1=>yB s1∧zS S1 s1=j) (P2:=fun _=>True)]
     ·rw[xQ d7,mul_one]
     ·intro s1 s2 b8 b7;simp[hf s1 s2 b8 b7,h7 s1 s2 b8 b7]
    rw[a5];exact au j bh
   linarith
  have mh:(((∑ d∈Icc 1 (min k 4),rLo[k-d]!*lt[d-1]!)/SQ_sc:ℕ):R)/sR ≤
    z4 (z0 13 4000) (λ r↦ ∃ d∈Icc 1 (min k 4),
     yB r∧zS S1 r=k-d∧∃ q∈y7 d,q ∣ r):=by
   have hK:=wA hn (Icc 1 (min k 4))
    (λ d r↦ yB r∧zS S1 r=k-d∧∃ q∈y7 d,q ∣ r)
    (λ d1 h1 d2 h2 a6 r _ ⟨a1,a2⟩↦ by
     simp only[mem_Icc] at h1 h2;omega)
   rw[hK];have hS:=Qb (zJ (∑ d∈Icc 1 (min k 4),rLo[k-d]!*lt[d-1]!) SQ_sc) hI.le;rw[Nat.cast_sum,sum_div,sum_div] at hS;refine hS.trans (QE λ d hd↦ ?_);simp only[mem_Icc] at hd;have ni:d∈({1,2,3,4}:E):=by
    simp only[mem_insert,mem_singleton];omega
   have hR:z4 (z0 13 4000) (λ r↦ yB r∧zS S1 r=k-d∧∃ q∈y7 d,q ∣ r) =
     z4 S1 (λ s1↦ yB s1∧zS S1 s1=k-d) *
     z4 S2 (λ s2↦ ∃ q∈y7 d,q ∣ s2):=by
    rw[ho,zQ c9 d7 h6];intro s1 s2 b8 b7;rw[hf s1 s2 b8 b7,h7 s1 s2 b8 b7,hH d s1 s2 b8 b7];exact We.symm
   rw[hR,uP d7 (he d)];have ha:=au (k-d) (by omega)
   have hb:=hu.2.1 d ni;have a5:((rLo[k-d]!*lt[d-1]! : ℕ):R)/(SQ_sc:R)/sR =
     ((rLo[k-d]! : R)/sR)*((lt[d-1]! : R)/(SQ_sc:R)):=by rw[Nat.cast_mul];ring
   rw[a5];exact QV ha hb (by positivity) (zF c9 _)
  have ru:z4 (z0 13 4000) (λ r↦ (yB r∧k≤ zS S1 r) ∨
    (∃ d∈Icc 1 (min k 4),yB r∧zS S1 r=k-d∧∃ q∈y7 d,q ∣ r)) =
    z4 (z0 13 4000) (λ r↦ yB r∧k≤ zS S1 r) +
    z4 (z0 13 4000) (λ r↦ ∃ d∈Icc 1 (min k 4),
     yB r∧zS S1 r=k-d∧∃ q∈y7 d,q ∣ r):=by
   refine yJ hn λ r _ ⟨h1,d,hd,_,h2,_⟩↦ ?_;simp only[mem_Icc] at hd;omega
  have aj:z4 (z0 13 4000) (λ r↦ (yB r∧k≤ zS S1 r) ∨
    (∃ d∈Icc 1 (min k 4),yB r∧zS S1 r=k-d∧∃ q∈y7 d,q ∣ r)) ≤
    z4 (z0 13 4000) (xX k):=by
   refine zI hn λ r _ h↦ ?_;rcases h with ⟨b3,b4⟩ | ⟨d,hd,b3,a5,hq⟩
   ·exact ⟨b3,Or.inl b4⟩
   ·simp only[mem_Icc] at hd
    exact ⟨b3,Or.inr ⟨d,by simp;omega,by omega,a5,hq⟩⟩
  linarith
 refine ⟨hg,?_,?_,?_⟩
 ·intro k
  by_cases k5:k< rLo.length
  ·have hF:lbTab.getD k 0=lbTab[k]!:=by
    simp only[List.getD_eq_getElem?_getD,List.getElem!_eq_getElem?_getD,List.getElem?_eq_getElem (by rw[hg];exact k5)]
    rfl
   rw[hF];exact j3 k k5
  ·have hF:lbTab.getD k 0=0:=by
    rw[List.getD_eq_getElem?_getD,List.getElem?_eq_none (by rw[hg];omega)];rfl
   rw[hF];simp[zF hn]
 ·intro k r hr cy
  have hh:r=zH S1 r*zH S2 r:=by
   have f5:=zC c9 r;have i7:=zC d7 r;apply Qi hr.1.ne' (Qz f5 i7).ne';intro p;rw[Qn f5.ne' i7.ne',Finsupp.add_apply,
    z6 c9,z6 d7]
   by_cases c5:p∈S1
   ·have f0:p ∉ S2:=Qm.1 h6 c5
    simp[c5,f0]
   ·by_cases f0:p∈S2
    ·simp[c5,f0]
    ·simp only[c5,f0,ite_false,add_zero]
     by_contra a6;have c4:p∈r.primeFactors:=by rw[<-Qd];exact Qg.2 a6
     have hZ:=hr.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4);rw[ho,mem_union] at hZ;rcases hZ with h1 | h2;exact c5 h1;exact f0 h2
  set r1:=zH S1 r;set r2:=zH S2 r;have hJ:z3 S1 r1:=⟨zC c9 r,λ p hp hd↦ by
   have hs:0< r1.factorization p:=(hp.dvd_iff_one_le_factorization (zC c9 r).ne').1 hd;rw[z6 c9] at hs;split_ifs at hs with h;exact h;omega⟩
  have hy:z3 S2 r2:=⟨zC d7 r,λ p hp hd↦ by
   have hs:0< r2.factorization p:=(hp.dvd_iff_one_le_factorization (zC d7 r).ne').1 hd;rw[z6 d7] at hs;split_ifs at hs with h;exact h;omega⟩
  have hv:=zV h6 hJ hy;have hG:g r=g r1*g r2:=by conv_lhs=>rw[hh];exact v6 hv
  have hM:zS S1 r=zS S1 r1:=by conv_lhs=>rw[hh];exact h7 r1 r2 hJ hy
  have o0:exp ((zS S1 r1:R)/4000)≤ g r1:=rQ c9 hJ;rcases cy.2 with b4 | ⟨d,_,o9,a5,q,de,fi⟩
  ·have cd:1≤  g r2:=w0 hy.1
   calc exp ((k:R)/4000)≤ exp ((zS S1 r1:R)/4000) :=
         Q2.2 (Qb (by exact_mod_cast (hM ▸ b4)) (by norm_num))
     _≤ g r1:=o0
     _≤ g r1*g r2:=ZX (yQ r1) cd
     _=g r:=hG.symm
  ·have hl:q∈S2:=he d de
   have h5:=d7 q hl;have hO:q ∣ r2:=by
    rw[hh] at fi;have hT:Nat.Coprime q r1:=h5.coprime_iff_not_dvd.2 λ hd ↦
     Qm.1 h6 (hJ.2 q h5 hd) hl
    exact hT.dvd_of_dvd_mul_left fi
   have hX:1≤ r2.factorization q:=(h5.dvd_iff_one_le_factorization hy.1.ne').1 hO;have cd:exp ((d:R)/4000)≤ g r2:=by
    have h1:exp ((d:R)/4000)≤1+1/(q:R):=by
     calc exp ((d:R)/4000)≤ exp (log (1+1/(q:R))):=Q2.2 (rA de)
       _=1+1/(q:R):=Zx (add_pos zero_lt_one (Zm zero_lt_one (by exact_mod_cast h5.pos)))
    have h2:1+1/(q:R)≤ g (q^r2.factorization q):=xY h5 hX;have hC:r2=q^r2.factorization q*zH (S2.erase q) r2:=by
     have ha:=Q3 h5.pos (r2.factorization q);have hb:=zC (S:=S2.erase q) (λ p hp↦ d7 p (Qr hp)) r2;apply Qi hy.1.ne' (Qz ha hb).ne';intro p;rw[Qn ha.ne' hb.ne',Finsupp.add_apply,Nat.factorization_pow,Finsupp.smul_apply,
      smul_eq_mul,h5.factorization,Finsupp.single_apply,
      z6 (λ x hx↦ d7 x (Qr hx))]
     by_cases c2:q=p
     ·subst c2;simp
     ·simp only[c2,ite_false,mul_zero,zero_add,mem_erase,ne_eq,Ne.symm c2,not_false_eq_true,true_and]
      by_cases f0:p∈S2
      ·simp[f0]
      ·simp only[f0,ite_false]
       by_contra a6;have c4:p∈r2.primeFactors:=by rw[<-Qd];exact Qg.2 a6
       exact f0 (hy.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4))
    have hL:Nat.Coprime (q^r2.factorization q) (zH (S2.erase q) r2) :=
     Qk                   _ (h5.coprime_iff_not_dvd.2 λ   hd↦ by
      have hs:0<(zH (S2.erase q) r2).factorization q :=
       (h5.dvd_iff_one_le_factorization (zC (λ x hx↦ d7 x (Qr hx)) r2).ne').1 hd
      rw[z6 (λ x hx↦ d7 x (Qr hx))] at hs;simp at hs)
    have vk:g (q^r2.factorization q)≤ g r2:=by
     conv_rhs=>rw[hC]
     rw[v6 hL];have j5:=w0 (zC (S:=S2.erase q) (λ x hx↦ d7 x (Qr hx)) r2);exact ZX (yQ _) j5
    linarith
   calc exp ((k:R)/4000)
       = exp (((k-d:ℕ):R)/4000)*exp ((d:R)/4000):=by
         rw[<-ZL,<-add_div,<-Nat.cast_add,XW o9]
     _≤ g r1*g r2:=QV (by rw[<-hM,a5] at o0;exact o0) cd (QG _).le (yQ r1)
     _=g r:=hG.symm
 ·
  intro mp pw;have h9:mp∈S1:=by
   simp only[mem_insert,mem_singleton] at pw;rcases pw with rfl | rfl <;> decide
  have h4:=c9 mp h9;have j2:(0:R)<(mp:R):=by exact_mod_cast h4.pos
  have hD:(rLo.head! : R)/sR≤∏ p∈S1,(1-1/(p:R)):=by
   have h0:=au 0 f5;have j4:rLo.head! = rLo[0]!:=by cases rLo with | nil=>simp at f5 | cons x xs=>rfl
   rw[j4];refine h0.trans ?_;rw[<-xP c9 (Subset.refl S1)];refine zI c9 λ m hm ⟨_,hlog0⟩ p hp a7↦ ?_;have hs:1≤ x5 p 4000:=rC (c9 p hp).two_le (mem_Ioc.1 (mem_filter.1 hp).1).2;have c0:x5 p 4000≤ zS S1 m:=by
    unfold zS
    have:=X2 (f:=fun q=>if q ∣ m then x5 q 4000 else 0) (λ _ _↦ Nat.zero_le _) hp
    rwa [Qf a7] at this
   omega
  have hw:z4 (z0 13 4000) (zK mp) =
    (1/(mp:R))*(∏ p∈S1,(1-1/(p:R)))*(∏ q∈y7 1,(1-1/(q:R))):=by
   rw[ho,zQ c9 d7 h6
    (P1:=fun s1=>(mp ∣ s1∧¬ mp^2 ∣ s1)∧∀ p∈S1.erase mp,¬ p ∣ s1)
    (P2:=fun s2=>∀ q∈y7 1,¬ q ∣ s2)]
   ·rw[xP d7 (he 1)]
    have hW:S1={mp} ∪ S1.erase mp:=by
     ext q;simp only[mem_union,mem_singleton,mem_erase]
     by_cases h:q=mp <;> simp[h,h9]
    have hN:Disjoint ({mp}:E) (S1.erase mp) :=
     Qv.2 (notMem_erase mp S1)
    have bb:z4 ({mp} ∪ S1.erase mp) (λ s1↦ (mp ∣ s1∧¬ mp^2 ∣ s1)∧∀ p∈S1.erase mp,¬ p ∣ s1) =
      z4 {mp} (λ a↦ a=mp^1)*z4 (S1.erase mp) (λ b↦ ∀ p∈S1.erase mp,¬ p ∣ b):=by
     refine zQ (λ q hq↦ by rw[mem_singleton.1 hq];exact h4)
      (λ q hq↦ c9 q (Qr hq)) hN ?_
     intro a b ha hb;have hv:Nat.Coprime a b:=zV hN ha hb;have hE : ¬ mp ∣ b:=fun hd=>notMem_erase mp S1 (hb.2 mp h4 hd);have ht:Nat.Coprime (mp^2) b:=Qk 2 (h4.coprime_iff_not_dvd.2 hE);have hi:Nat.Coprime mp b:=h4.coprime_iff_not_dvd.2 hE;constructor
     ·rintro ⟨⟨ab,hnd2⟩,d4⟩
      refine ⟨?_,λ p hp hd↦ d4 p hp (QK hd a)⟩;have eg:mp ∣ a:=hi.dvd_of_dvd_mul_right ab;have j0 : ¬ mp^2 ∣ a:=fun h=>hnd2 (Qw h b);have hU:a=mp^a.factorization mp:=by
       apply Qi ha.1.ne' (QP _ h4.ne_zero);intro q;rw[Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,h4.factorization,Finsupp.single_apply]
       by_cases hq:mp=q
       ·subst hq;simp
       ·rw[Qe hq,mul_zero];by_contra a6
        have k9:q∈a.primeFactors:=by rw[<-Qd];exact Qg.2 a6
        exact hq (mem_singleton.1 (ha.2 q (Nat.prime_of_mem_primeFactors k9) (Nat.dvd_of_mem_primeFactors k9))).symm
      have j5:1≤ a.factorization mp:=(h4.dvd_iff_one_le_factorization ha.1.ne').1 eg;have rm:a.factorization mp<2:=by
       by_contra h;push Not at h;exact j0 ((h4.pow_dvd_iff_le_factorization ha.1.ne').2 h)
      rw[hU,show a.factorization mp=1 by omega]
     ·rintro ⟨rfl,d4⟩
      refine ⟨⟨Qw (by simp) b,λ hd↦ ?_⟩,λ p hp hd↦ ?_⟩
      ·have h2:mp^2 ∣ mp^1:=ht.dvd_of_dvd_mul_right hd
       have:=(QJ h4.one_lt).1 h2;omega
      ·have c4:p≠mp:=(mem_erase.1 hp).1
       have hc:Nat.Coprime p (mp^1):=by rw[pow_one];exact (QC (c9 p (Qr hp)) h4).2 c4
       exact d4 p hp (hc.dvd_of_dvd_mul_left hd)
    rw[<-hW] at bb;rw[bb,w5 h4 1,pow_one,xP (λ q hq↦ c9 q (Qr hq)) (Subset.refl _)];have hY:∏ p∈S1,(1-1/(p:R))=(1-1/(mp:R))*∏ p∈S1.erase mp,(1-1/(p:R)):=by
     rw[<-XT S1 (λ p↦ 1-1/(p:R)) h9]
    rw[hY];ring
   ·intro s1 s2 b8 b7
    unfold zK;have ht:Nat.Coprime (mp^2) s2:=Qk 2
     (h4.coprime_iff_not_dvd.2 λ hd↦ Qm.1 h6 h9 (b7.2 mp h4 hd))
    have hi:Nat.Coprime mp s2:=h4.coprime_iff_not_dvd.2 λ hd ↦
     Qm.1 h6 h9 (b7.2 mp h4 hd)
    have h1:(mp ∣ s1*s2∧¬ mp^2 ∣ s1*s2)↔ (mp ∣ s1∧¬ mp^2 ∣ s1):=by
     rw[hi.dvd_mul_right,ht.dvd_mul_right]
    have h2:(∀ p∈S1.erase mp,¬ p ∣ s1*s2)↔ (∀ p∈S1.erase mp,¬ p ∣ s1):=by
     refine forall₂_congr λ p hp↦ ?_;have hQ:=Qr hp;have hc:Nat.Coprime p s2:=(c9 p hQ).coprime_iff_not_dvd.2 λ hd ↦
      Qm.1 h6 hQ (b7.2 p (c9 p hQ) hd)
     rw[hc.dvd_mul_right]
    have h3:(∀ q∈y7 1,¬ q ∣ s1*s2)↔ (∀ q∈y7 1,¬ q ∣ s2):=by
     refine forall₂_congr λ q hq↦ ?_;have hl:=he 1 hq;have hc:Nat.Coprime q s1:=(d7 q hl).coprime_iff_not_dvd.2 λ hd ↦
      Qm.1 h6 (b8.2 q (d7 q hl) hd) hl
     rw[hc.dvd_mul_left]
    rw[h1,h2,h3];exact We.symm
  rw[hw];have hS:=Qb (zJ (rLo.head!*p1Lo) (mp*SQ_sc)) hI.le;have a5:((rLo.head!*p1Lo:ℕ):R)/((mp*SQ_sc:ℕ):R)/sR =
    (1/(mp:R))*((rLo.head! : R)/sR)*((p1Lo:R)/(SQ_sc:R)):=by
   rw[Nat.cast_mul,Nat.cast_mul];field_simp[j2.ne',hV.ne',hI.ne']
  have hz:0≤∏ p∈S1,(1-1/(p:R)):=Z4 λ p hp↦ by
   have b0:(0:R)<(p:R):=by exact_mod_cast (c9 p hp).pos
   have:1/(p:R)≤1:=by rw[Q7 b0];exact_mod_cast (c9 p hp).one_le
   linarith
  have j1:((rLo.head! : R)/sR)*((p1Lo:R)/(SQ_sc:R)) ≤
    (∏ p∈S1,(1-1/(p:R)))*(∏ q∈y7 1,(1-1/(q:R))) :=
   QV hD hu.2.2 (by positivity) hz
  have ij:=Qa j1 (Ql Q4 j2.le);linarith [show (1/(mp:R))*((rLo.head! : R)/sR)*((p1Lo:R)/(SQ_sc:R)) =
    (1/(mp:R))*(((rLo.head! : R)/sR)*((p1Lo:R)/(SQ_sc:R))) by ring,
   show (1/(mp:R))*(∏ p∈S1,(1-1/(p:R)))*(∏ q∈y7 1,(1-1/(q:R))) =
    (1/(mp:R))*((∏ p∈S1,(1-1/(p:R)))*(∏ q∈y7 1,(1-1/(q:R)))) by ring]
end Soundness5G
section Soundness5H
open scoped Classical
lemma xI {S:E} (hS:∀ p∈S,p.Prime) {q:ℕ} (f7:q∈S) (t:R) :
  z4 (S.erase q) (λ r↦ Squarefree r∧t≤ g r) ≤
   ((q:R)^2/((q:R)^2-1))*z4 S (λ r↦ Squarefree r∧t≤ g r):=by
 have hq:=hS q f7;have bf:(2:R)≤(q:R):=by exact_mod_cast hq.two_le
 have c7:(0:R)<(q:R):=by linarith
 have h4:(0:R)<(q:R)^2-1:=by nlinarith
 have h5:S={q} ∪ S.erase q:=by
  ext p;simp only[mem_union,mem_singleton,mem_erase]
  by_cases h:p=q <;> simp[h,f7]
 have h9:Disjoint ({q}:E) (S.erase q):=Qv.2 (notMem_erase q S);have hS' : ∀ p∈S.erase q,p.Prime:=fun p hp=>hS p (Qr hp);have b4:(1-1/(q:R)^2)*z4 (S.erase q) (λ r↦ Squarefree r∧t≤ g r) ≤
   z4 S (λ r↦ Squarefree r∧t≤ g r):=by
  conv_rhs=>rw[h5]
  rw[yR (λ p hp↦ by rw[mem_singleton.1 hp];exact hq) hS' h9]
  rw[zP q hq];have h6:Summable (λ e:ℕ↦ (1-1/(q:R))/(q:R)^e *
    z4 (S.erase q) (λ s↦ Squarefree (q^e*s)∧t≤ g (q^e*s))):=by
   have a8 : |(1/(q:R))| < 1:=by rw[ZY (Zm Xp c7),Zo c7];linarith
   have h3:0≤1-1/(q:R):=by
    have:1/(q:R)≤1:=by rw[Q7 c7];linarith
    linarith
   have h8:Summable (λ e:ℕ↦ (1-1/(q:R))/(q:R)^e):=by
    have h1:=(hasSum_geometric_of_abs_lt_one a8).summable.mul_left (1-1/(q:R));exact h1.congr λ e↦ by rw[Xy];ring
   exact Qq (λ e↦ Qh (Ql h3 (QI c7.le e)) (zF hS' _))
    (λ e↦ by
     have h1:=yS hS' (λ s↦ Squarefree (q^e*s)∧t≤ g (q^e*s));have n7:0≤(1-1/(q:R))/(q:R)^e:=Ql h3 (QI c7.le e);nlinarith) h8
  have h0:=h6.sum_le_tsum ({0,1}:E) (λ e _↦ Qh (by
   have:1/(q:R)≤1:=by rw[Q7 c7];linarith
   exact Ql (by linarith) (QI c7.le e)) (zF hS' _))
  rw[X9 (by norm_num:(0:ℕ)≠1)] at h0
  have bi:z4 (S.erase q) (λ s↦ Squarefree (q^0*s)∧t≤ g (q^0*s)) =
    z4 (S.erase q) (λ s↦ Squarefree s∧t≤ g s):=by simp
  have m7:z4 (S.erase q) (λ s↦ Squarefree s∧t≤ g s) ≤
    z4 (S.erase q) (λ s↦ Squarefree (q^1*s)∧t≤ g (q^1*s)):=by
   refine zI hS' λ s hs ⟨b3,nb⟩↦ ?_;have ha:Nat.Coprime q s:=hq.coprime_iff_not_dvd.2 λ hd↦ notMem_erase q S (hs.2 q hq hd);rw[pow_one,Zp ha,v6 ha];refine ⟨⟨hq.squarefree,b3⟩,?_⟩;have zw:1≤ g q:=w0 hq.pos;nlinarith [yQ s]
  have h3:0≤1-1/(q:R):=by
   have:1/(q:R)≤1:=by rw[Q7 c7];linarith
   linarith
  have yy:(1-1/(q:R))/(q:R)^0+(1-1/(q:R))/(q:R)^1=1-1/(q:R)^2:=by
   simp only[pow_zero,div_one,pow_one];field_simp[c7.ne'];ring
  have h7:=Qa m7 (Ql h3 c7.le);rw[bi] at h0;simp only[pow_zero,div_one,pow_one] at h0 m7 h7;linarith [show (1-1/(q:R)^2)*z4 (S.erase q) (λ s↦ Squarefree s∧t≤ g s) =
    (1-1/(q:R))*z4 (S.erase q) (λ s↦ Squarefree s∧t≤ g s) +
    (1-1/(q:R))/(q:R)*z4 (S.erase q) (λ s↦ Squarefree s∧t≤ g s) by
   rw[<-Xj];congr 1;field_simp[c7.ne'];ring]
 have dn:=Qa b4 (Ql (Z6 (q:R)) h4.le);have h2:(q:R)^2/((q:R)^2-1)*(1-1/(q:R)^2)=1:=by
  field_simp[c7.ne',h4.ne']
 linarith [show (q:R)^2/((q:R)^2-1)*((1-1/(q:R)^2)*z4 (S.erase q) (λ r↦ Squarefree r∧t≤ g r)) =
   z4 (S.erase q) (λ r↦ Squarefree r∧t≤ g r) by rw[<-mul_assoc,h2,one_mul]]
lemma tC {q:ℕ} (d5:q∈z0 13 100) (t:R) :
  ((q:R)/((q:R)-1))*z4 (z0 13 4000) (λ r↦ yB r∧t≤ g r) -
   ((q:R)/((q:R)^2-1))*z4 (z0 13 4000) (λ r↦ Squarefree r∧t/(1+1/(q:R))≤ g r) -
   (1/(q:R))*∑ p∈z0 100 4000,(1:R)/((p:R)^2) ≤
   z4 ((z0 13 4000).erase q) (λ r↦ (∀ p∈(z0 13 100).erase q,¬ p^2 ∣ r)∧t≤ g r):=by
 set S:=z0 13 4000;have hS:∀ p∈S,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have f7:q∈S:=by
  simp only[S,z0,mem_filter,mem_Ioc] at d5 ⊢;exact ⟨⟨d5.1.1,by omega⟩,d5.2⟩
 have hq:=hS q f7;have bf:(2:R)≤(q:R):=by exact_mod_cast hq.two_le
 have c7:(0:R)<(q:R):=by linarith
 have e9:(0:R)<(q:R)-1:=by linarith
 have hS' : ∀ p∈S.erase q,p.Prime:=fun p hp=>hS p (Qr hp);have h7:S={q} ∪ S.erase q:=by
  ext p;simp only[mem_union,mem_singleton,mem_erase]
  by_cases h:p=q <;> simp[h,f7]
 have hl:Disjoint ({q}:E) (S.erase q):=Qv.2 (notMem_erase q S)
 let A' (r:ℕ):Prop:=∀ p∈(z0 13 100).erase q,¬ p^2 ∣ r
 have h6:z4 S (λ r↦ yB r∧t≤ g r) =
   (1-1/(q:R))*z4 (S.erase q) (λ s↦ A' s∧t≤ g s) +
   ((1-1/(q:R))/(q:R))*z4 (S.erase q) (λ s↦ A' s∧t/(1+1/(q:R))≤ g s):=by
  conv_lhs=>rw[h7]
  rw[yR (λ p hp↦ by rw[mem_singleton.1 hp];exact hq) hS' hl]
  rw[zP q hq];have hh:∀ e:ℕ,
    z4 (S.erase q) (λ s↦ yB (q^e*s)∧t≤ g (q^e*s)) =
    if e=0 then z4 (S.erase q) (λ s↦ A' s∧t≤ g s)
    else if e=1 then z4 (S.erase q) (λ s↦ A' s∧t/(1+1/(q:R))≤ g s)
    else 0:=by
   intro e;rcases e with _ | _ | e'
   ·simp only[pow_zero,one_mul,ite_true]
    refine zM hS' λ s hs↦ ?_;have hn : ¬ q^2 ∣ s:=fun hd=>notMem_erase q S (hs.2 q hq (Zs (QY q (by norm_num)) hd))
    refine and_congr_left' ⟨λ h p hp↦ h p (Qr hp),λ h p hp↦ ?_⟩
    by_cases c2:p=q
    ·subst c2;exact hn
    ·exact h p (mem_erase.2 ⟨c2,hp⟩)
   ·simp only[zero_add,pow_one,one_ne_zero,ite_false,ite_true]
    refine zM hS' λ s hs↦ ?_;have hr:Nat.Coprime q s:=hq.coprime_iff_not_dvd.2 λ hd↦ notMem_erase q S (hs.2 q hq hd);have hb : ¬ q^2 ∣ q*s:=fun hd=>by
     have:q ∣ s:=by
      rw[sq] at hd;exact (mul_dvd_mul_iff_left hq.ne_zero).1 hd
     exact notMem_erase q S (hs.2 q hq this)
    have hm:yB (q*s)↔ A' s:=by
     constructor
     ·intro h p hp hd;exact h p (Qr hp) (QK hd q)
     ·intro h p hp hd
      by_cases c2:p=q
      ·subst c2;exact hb hd
      ·have hc:Nat.Coprime (p^2) q:=Qk 2 ((QC (mem_filter.1 hp).2 hq).2 c2)
       exact h p (mem_erase.2 ⟨c2,hp⟩) (hc.dvd_of_dvd_mul_left hd)
    have hg:t≤ g (q*s)↔ t/(1+1/(q:R))≤ g s:=by
     rw[v6 hr,wM hq];have ho:(0:R)<1+1/(q:R):=by positivity
     have a5:((q:R)+1)/(q:R)=1+1/(q:R):=by field_simp[c7.ne']
     rw[a5,div_le_iff₀' ho]
    exact and_congr hm hg
   ·simp only[Z1,one_ne_zero,and_false,ite_false,Nat.succ.injEq]
    refine (zM hS' (Q:=fun _=>False) (λ s _↦ ?_)).trans (x6 _);simp only[iff_false,not_and];intro b3 _;exact b3 q d5 (Qw (ZI q (by omega)) s)
  simp_rw[hh];have hi:∀ e:ℕ,e ∉ ({0,1}:E) →
    (1-1/(q:R))/(q:R)^e *
     (if e=0 then z4 (S.erase q) (λ s↦ A' s∧t≤ g s)
      else if e=1 then z4 (S.erase q) (λ s↦ A' s∧t/(1+1/(q:R))≤ g s) else 0)=0:=by
   intro e he;simp only[mem_insert,mem_singleton,XC] at he;simp[he.1,he.2]
  rw[ZF hi,X9 (by norm_num:(0:ℕ)≠1)]
  simp
 set u:=t/(1+1/(q:R));have h8:z4 (S.erase q) (λ s↦ A' s∧u≤ g s) ≤
   z4 (S.erase q) (λ s↦ Squarefree s∧u≤ g s) +
   ∑ p∈z0 100 4000,(1:R)/((p:R)^2):=by
  have h1:z4 (S.erase q) (λ s↦ A' s∧u≤ g s) ≤
    z4 (S.erase q) (λ s↦ (Squarefree s∧u≤ g s)∨(∃ p∈z0 100 4000,p^2 ∣ s)):=by
   refine zI hS' λ s hs ⟨wl,hu⟩↦ ?_
   by_cases b3:Squarefree s
   ·exact Or.inl ⟨b3,hu⟩
   ·right
    rw[Q6] at b3;push Not at b3;rcases b3 with ⟨p,hp,hpsq⟩;rw[<-sq] at hpsq;have d8 : p∈S.erase q:=hs.2 p hp (Zs (QY p (by norm_num)) hpsq)
    have aa:=Qr d8;have h0:=mem_Ioc.1 (mem_filter.1 aa).1;have hk:100< p:=by
     by_contra c0;push Not at c0;exact wl p (mem_erase.2 ⟨(mem_erase.1 d8).1,mem_filter.2 ⟨mem_Ioc.2 ⟨h0.1,c0⟩,hp⟩⟩) hpsq
    exact ⟨p,mem_filter.2 ⟨mem_Ioc.2 ⟨hk,h0.2⟩,hp⟩,hpsq⟩
  have h2:=yU hS' (λ s↦ Squarefree s∧u≤ g s) (λ s↦ ∃ p∈z0 100 4000,p^2 ∣ s);have h3:=yK hS' (z0 100 4000) (λ p s↦ p^2 ∣ s);have h4:∑ p∈z0 100 4000,z4 (S.erase q) (λ s↦ p^2 ∣ s) =
    ∑ p∈z0 100 4000,(1:R)/((p:R)^2):=by
   refine Qs rfl λ p hp↦ ?_;have d8 : p∈S.erase q:=by
    simp only[S,z0,mem_erase,mem_filter,mem_Ioc] at hp d5 ⊢;exact ⟨by omega,⟨by omega,hp.1.2⟩,hp.2⟩
   exact vI hS' d8 2
  linarith
 have h9:=xI hS f7 u;have ha:(q:R)/((q:R)-1)*(1-1/(q:R))=1:=by field_simp[c7.ne',e9.ne']
 have h5:(q:R)/((q:R)-1)*((1-1/(q:R))/(q:R))=1/(q:R):=by
  field_simp[c7.ne',e9.ne']
 have hj:(1/(q:R))*((q:R)^2/((q:R)^2-1))=(q:R)/((q:R)^2-1):=by
  have a6:(q:R)^2-1≠0:=by nlinarith
  field_simp[c7.ne',a6]
 have yt:(q:R)/((q:R)-1)*z4 S (λ r↦ yB r∧t≤ g r) =
   z4 (S.erase q) (λ s↦ A' s∧t≤ g s)+(1/(q:R))*z4 (S.erase q) (λ s↦ A' s∧u≤ g s):=by
  rw[h6,mul_add,<-mul_assoc,<-mul_assoc,ha,h5,one_mul]
 have hf:=Qa (h8.trans (add_le_add h9 le_rfl)) (Ql Q4 c7.le);rw[mul_add,<-mul_assoc,hj] at hf;linarith
lemma wQ {S:E} {f:ℕ→ R} (hf:∀ p∈S,0≤ f p) :
  2*∑ T∈S.powersetCard 2,∏ p∈T,f p≤(∑ p∈S,f p)^2:=by
 induction S using Finset.induction_on with
 | empty =>
  have h:(∅ : E).powersetCard 2=∅:=by decide
  simp[h]
 | @insert a s ha ih =>
  have ds:0≤ f a:=hf a (Qy a s);have dr:∀ p∈s,0≤ f p:=fun p hp=>hf p (Qu hp);rw[powersetCard_succ_insert ha,sum_union,sum_image,QB ha]
  ·have h1:∑ T∈s.powersetCard 1,∏ p∈insert a T,f p=f a*∑ p∈s,f p:=by
    rw[powersetCard_one,sum_map,Z8];refine Qs rfl λ p hp↦ ?_;simp only[Function.Embedding.coeFn_mk];rw[Q9 (by simp;exact λ a5↦ ha (a5 ▸ hp)),prod_singleton]
   rw[h1];have b6:=ih dr;nlinarith
  ·intro T1 h1 T2 h2 a5
   have eo:a ∉ T1:=fun hm=>ha ((mem_powersetCard.1 h1).1 hm);have ge:a ∉ T2:=fun hm=>ha ((mem_powersetCard.1 h2).1 hm)
   have:=congrArg (λ X↦ X.erase a) a5
   simpa [ZT eo,ZT ge] using this
  ·rw[Qm]
   intro T dw fz;rcases mem_image.1 fz with ⟨U,_,rfl⟩;exact ha ((mem_powersetCard.1 dw).1 (Qy a U))
lemma vZ {S:E} {f:ℕ→ R} (hf:∀ p∈S,0≤ f p) :
  6*∑ T∈S.powersetCard 3,∏ p∈T,f p≤(∑ p∈S,f p)^3:=by
 induction S using Finset.induction_on with
 | empty =>
  have h:(∅ : E).powersetCard 3=∅:=by decide
  simp[h]
 | @insert a s ha ih =>
  have ds:0≤ f a:=hf a (Qy a s);have dr:∀ p∈s,0≤ f p:=fun p hp=>hf p (Qu hp);have h0:0≤∑ p∈s,f p:=ZC dr;rw[powersetCard_succ_insert ha,sum_union,sum_image,QB ha]
  ·have h2:∑ T∈s.powersetCard 2,∏ p∈insert a T,f p=f a*∑ T∈s.powersetCard 2,∏ p∈T,f p:=by
    rw[Z8];refine Qs rfl λ T hT↦ ?_;rw[Q9 (λ hm↦ ha ((mem_powersetCard.1 hT).1 hm))]
   rw[h2];have yw:=wQ dr;have yv:=ih dr;nlinarith [Z6 (f a),Qh (Z6 (f a)) h0]
  ·intro T1 h1 T2 h2 a5
   have eo:a ∉ T1:=fun hm=>ha ((mem_powersetCard.1 h1).1 hm);have ge:a ∉ T2:=fun hm=>ha ((mem_powersetCard.1 h2).1 hm)
   have:=congrArg (λ X↦ X.erase a) a5
   simpa [ZT eo,ZT ge] using this
  ·rw[Qm]
   intro T dw fz;rcases mem_image.1 fz with ⟨U,_,rfl⟩;exact ha ((mem_powersetCard.1 dw).1 (Qy a U))
lemma uX {S T:E} (hS:∀ p∈S,p.Prime) (m2:T ⊆ S) :
  z4 S (λ r↦ ∀ p∈T,p^2 ∣ r)=∏ p∈T,(1:R)/((p:R)^2):=by
 have h0:S=T ∪ (S \ T):=(QT m2).symm;have h1:Disjoint T (S \ T):=ZH;rw[h0,zQ (λ p hp↦ hS p (m2 hp)) (λ p hp↦ hS p (mem_sdiff.1 hp).1) h1
  (P1:=fun s1=>∀ p∈T,p^2 ∣ s1) (P2:=fun _=>True)]
 ·rw[xQ (λ p hp↦ hS p (mem_sdiff.1 hp).1),mul_one]
  clear h0 h1
  induction T using Finset.induction_on with
  | empty=>simp[rJ]
  | @insert a t ha ih =>
   have o2:=hS a (m2 (Qy a t));have cu:∀ p∈t,p.Prime:=fun p hp=>hS p (m2 (Qu hp));have k4:insert a t={a} ∪ t:=by ext x;simp
   have hd:Disjoint ({a}:E) t:=Qv.2 ha
   conv_lhs=>rw[k4]
   rw[zQ (λ p hp↦ by rw[mem_singleton.1 hp];exact o2) cu hd
    (P1:=fun s1=>a^2 ∣ s1) (P2:=fun s2=>∀ p∈t,p^2 ∣ s2)]
   ·rw[y9 o2 2,ih (λ p hp↦ m2 (Qu hp)),Q9 ha]
   ·intro s1 s2 b8 b7
    have h3:Nat.Coprime (a^2) s2:=Qk 2
     (o2.coprime_iff_not_dvd.2 λ a7↦ ha (b7.2 a o2 a7))
    constructor
    ·intro d4
     refine ⟨h3.dvd_of_dvd_mul_right (d4 a (Qy a t)),λ p hp↦ ?_⟩;have fj:p≠a:=fun a5=>ha (a5 ▸ hp);have h2:Nat.Coprime (p^2) s1:=Qk 2
      ((cu p hp).coprime_iff_not_dvd.2 λ a7↦ fj (mem_singleton.1 (b8.2 p (cu p hp) a7)))
     exact h2.dvd_of_dvd_mul_left (d4 p (Qu hp))
    ·rintro ⟨n1,kw⟩ p hp
     rcases mem_insert.1 hp with rfl | m0
     ·exact Qw n1 s2
     ·exact QK (kw p m0) s1
 ·intro s1 s2 _ b7
  simp only[XL];refine ⟨λ h p hp↦ ?_,λ h p hp↦ Qw (h p hp) s2⟩;have aw:=hS p (m2 hp);have h4:Nat.Coprime (p^2) s2:=Qk 2
   (aw.coprime_iff_not_dvd.2 λ a7↦ (mem_sdiff.1 (b7.2 p aw a7)).2 hp)
  exact h4.dvd_of_dvd_mul_right (h p hp)
lemma tN {S:E} (hS:∀ p∈S,p.Prime) :
  z4 S (λ r↦ 3≤(S.filter (λ p↦ p^2 ∣ r)).card) ≤
   (∑ p∈S,(1:R)/((p:R)^2))^3/6:=by
 have h0:z4 S (λ r↦ 3≤(S.filter (λ p↦ p^2 ∣ r)).card) ≤
   z4 S (λ r↦ ∃ T∈S.powersetCard 3,∀ p∈T,p^2 ∣ r):=by
  refine zI hS λ r _ ci↦ ?_;obtain ⟨T,iu,nv⟩:=Finset.exists_subset_card_eq ci;exact ⟨T,mem_powersetCard.2 ⟨iu.trans (QM _ _),nv⟩,
   λ p hp↦ (mem_filter.1 (iu hp)).2⟩
 have c0:=h0.trans (yK hS (S.powersetCard 3) (λ T r↦ ∀ p∈T,p^2 ∣ r));have a5:∑ T∈S.powersetCard 3,z4 S (λ r↦ ∀ p∈T,p^2 ∣ r) =
   ∑ T∈S.powersetCard 3,∏ p∈T,(1:R)/((p:R)^2) :=
  Qs rfl λ T hT↦ uX hS (mem_powersetCard.1 hT).1
 rw[a5] at c0;have h6:=vZ (S:=S) (f:=fun p=>(1:R)/((p:R)^2)) (λ _ _↦ by positivity)
 linarith
lemma sN (prMin:ℕ) (st:List (ℕ × ℕ × ℕ)) :
  let res:=wV prMin st
  (∀ F:ℕ→ ℕ→ R,(∀ n u,0≤F n u) →
   (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum ≤
    (st.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum) ∧
  (∀ (F:ℕ→ ℕ→ R) (B:R),(∀ n u,0≤F n u∧F n u≤B) →
   (st.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum ≤
    (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum+((res.2:R)/sR)*B):=by
 have m3:∀ (l acc:List (ℕ × ℕ × ℕ)) (drop:ℕ),
   let res:=wV.go prMin l acc drop
   (∀ F:ℕ→ ℕ→ R,(∀ n u,0≤F n u) →
    (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum ≤
     (acc.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum +
     (l.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum) ∧
   (∀ (F:ℕ→ ℕ→ R) (B:R),(∀ n u,0≤F n u∧F n u≤B) →
    (acc.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum +
    (l.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum+((drop:R)/sR)*B ≤
     (res.1.map (λ (n,u,pr)↦ ((pr:R)/sR)*F n u)).sum+((res.2:R)/sR)*B):=by
  intro l
  induction l with
  | nil=>intro acc drop;simp[wV.go]
  | cons x rest ih =>
   intro acc drop;rcases x with ⟨n,u,pr⟩;simp only[wV.go,List.map_cons,List.sum_cons]
   by_cases b4:pr≥ prMin
   ·rw[Qf b4]
    have h:=ih ((n,u,pr) :: acc) drop;refine ⟨λ F hF↦ ?_,λ F B el↦ ?_⟩
    ·have h1:=h.1 F hF;simp only[List.map_cons,List.sum_cons] at h1;linarith
    ·have h2:=h.2 F B el;simp only[List.map_cons,List.sum_cons] at h2;linarith
   ·rw[Qe b4]
    have h:=ih acc (drop+pr);refine ⟨λ F hF↦ ?_,λ F B el↦ ?_⟩
    ·have h1:=h.1 F hF
     have dm:0≤((pr:R)/sR)*F n u:=Qh (by positivity) (hF n u)
     linarith
    ·have h2:=h.2 F B el
     rw[Nat.cast_add,add_div,Xj] at h2;have c0:((pr:R)/sR)*F n u≤((pr:R)/sR)*B :=
      Qa (el n u).2 (by positivity)
     linarith
 have h0:=m3 st [] 0;dsimp only[wV];refine ⟨λ F hF↦ by simpa using h0.1 F hF,λ F B el↦ by simpa using h0.2 F B el⟩
lemma u9 {y:ℕ} (hy:13≤ y) :
  vM y=∑' s:ℕ,z5 (zA 13) s *
   z4 (z0 13 y) (λ r↦ 1≤ nu s*g r+gU s*nu r):=by
 have dx:∀ p∈zA 13,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have ef:∀ p∈z0 13 y,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have h0:Disjoint (zA 13) (z0 13 y):=Qm.2 λ p h1 h2↦ by
  have a:=mem_range.1 (mem_filter.1 h1).1;have b:=(mem_Ioc.1 (mem_filter.1 h2).1).1;omega
 have h3:zA y=zA 13 ∪ z0 13 y:=by
  ext p;simp only[zA,z0,mem_union,mem_filter,mem_range,mem_Ioc];constructor
  ·rintro ⟨h2,hp⟩
   by_cases c0:p≤13
   ·left;exact ⟨by omega,hp⟩
   ·right;exact ⟨⟨by omega,by omega⟩,hp⟩
  ·rintro (⟨h1,hp⟩ | ⟨⟨h1,h2⟩,hp⟩) <;> exact ⟨by omega,hp⟩
 have hd:vM y=z4 (zA y) (λ m↦ 1≤ nu m):=by
  unfold vM z4 mu;congr 1;ext m;split_ifs <;> ring
 rw[hd,h3,yR dx ef h0]
 congr 1;ext s
 by_cases hs:z3 (zA 13) s
 ·congr 1
  refine zM ef λ r hr↦ ?_;rw[xR (zV h0 hs hr)]
 ·simp[z5,hs]
noncomputable def y8 (d:ℕ) (ubTree:z1) (ubLast:ℕ) (acc:ℕ × ℕ × z1):R :=
 (acc.1:R)/sR+((acc.2.1:R)/sR)*((ubLast:R)/sR) +
  ∑ k∈range (2^d),((z1.get d acc.2.2 k:R)/sR)*((z1.get d ubTree k:R)/sR)
noncomputable def zN (y nu:ℕ):R :=
 if nu≥D_sc then 1 else z4 (z0 13 y) (λ r↦ Squarefree r∧1≤((nu:R)/dR)*g r)
lemma vX {d:ℕ} (az:d≤12) {acc:ℕ × ℕ × z1} (f9:z1.wf d acc.2.2) (nu w:ℕ) :
  z1.wf d (zU d acc nu w).2.2:=by
 unfold zU;dsimp only;split_ifs <;> first | exact f9 | exact z1.add_wf az f9 _ _
lemma xM {d:ℕ} (az:d≤12) {α : Type} (l:List α) (fNu fW : α→ ℕ)
  (acc:ℕ × ℕ × z1) (f9:z1.wf d acc.2.2) :
  z1.wf d (l.foldl (λ a x↦ zU d a (fNu x) (fW x)) acc).2.2:=by
 induction l generalizing acc with
 | nil=>exact f9
 | cons x xs ih=>exact ih _ (vX az f9 _ _)
lemma vP (st1:List (ℕ × ℕ × ℕ)) (acc:ℕ × ℕ × z1) (q1 q2m wp:ℕ)
  (f9:z1.wf 12 acc.2.2):z1.wf 12 (xH st1 acc q1 q2m wp).2.2 :=
 xM (Qp 12) st1 _ _ acc f9
lemma tH (s2_0:ℕ) (ps13_2200:List ℕ) (res:ℕ × ℕ × z1)
  (gj:yX s2_0 ps13_2200=res) :
  z1.wf 12 res.2.2:=by
 subst gj;unfold yX;dsimp only;generalize wF true=bs;generalize wV 500000 bs.1=sp;have h0:z1.wf 12 (bs.1.foldl (λ acc (nu,_,pr)↦ zU 12 acc nu pr)
   (bs.2,0,z1.zero 12)).2.2 :=
  xM (Qp 12) bs.1 (λ (nu,_,_)↦ nu) (λ (_,_,pr)↦ pr) _ (z1.zero_wf 12)
 generalize bs.1.foldl (λ acc (nu,_,pr)↦ zU 12 acc nu pr) (bs.2,0,z1.zero 12)=acc0 at h0 ⊢;have h1:∀ (qs:List ℕ) (acc:ℕ × ℕ × z1),z1.wf 12 acc.2.2 →
   z1.wf 12 (qs.foldl (λ acc q ↦
    sp.1.foldl (λ a (nu,sg,pr) ↦
     let nu2:=z2 (nu*(q*q+q+1)+sg*q) (q*q)
     let pe2:=z2 (pr*(q-1)) (q*q*q)
     let w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1)
     let a1:=zU 12 a nu2 w2
     if q≤31 then
      let nu3:=z2 (nu*q+sg) (q-1)
      let pe3:=z2 pr (q*q*q)
      let w3:=if nu3≥D_sc then pe3 else z2 (pe3*q*q) (q*q-1)
      zU 12 a1 nu3 w3
     else a1) acc) acc).2.2:=by
  intro qs;induction qs with
  | nil=>intro acc h;exact h
  | cons q rest ih =>
   intro acc h;refine ih _ ?_;have ef:∀ (l:List (ℕ × ℕ × ℕ)) (a:ℕ × ℕ × z1),z1.wf 12 a.2.2 →
     z1.wf 12 (l.foldl (λ a (nu,sg,pr) ↦
      let nu2:=z2 (nu*(q*q+q+1)+sg*q) (q*q)
      let pe2:=z2 (pr*(q-1)) (q*q*q)
      let w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1)
      let a1:=zU 12 a nu2 w2
      if q≤31 then
       let nu3:=z2 (nu*q+sg) (q-1)
       let pe3:=z2 pr (q*q*q)
       let w3:=if nu3≥D_sc then pe3 else z2 (pe3*q*q) (q*q-1)
       zU 12 a1 nu3 w3
      else a1) a).2.2:=by
    intro l;induction l with
    | nil=>intro a ha;exact ha
    | cons x xs ih2 =>
     intro a ha;rcases x with ⟨nu,sg,pr⟩;refine ih2 _ ?_
     let nu2:=z2 (nu*(q*q+q+1)+sg*q) (q*q)
     let pe2:=z2 (pr*(q-1)) (q*q*q)
     let w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1)
     have h1:=vX (Qp 12) ha nu2 w2;split_ifs;exact vX (Qp 12) h1 _ _;exact h1
   exact ef sp.1 acc h
 have qr:=h1 (ps13_2200.filter (·≤100)) acc0 h0;generalize (ps13_2200.filter (·≤100)).foldl _ acc0=acc1 at qr ⊢;have h2:=xM (Qp 12) sp.1
  (λ (nu,sg,_)↦ z2 (nu*37+sg) 36)
  (λ (nu,sg,pr) ↦
   let nuU:=z2 (nu*37+sg) 36
   let pt:=z2 (pr*w8 ((ps13_2200.filter (·≤100)).filter (·≥37))) S_sc
   if nuU≥D_sc then pt else z2 (pt*37*37) (37*37-1)) acc1 qr
 generalize sp.1.foldl _ acc1=acc1e3 at h2 ⊢;have h3:=xM (Qp 12) sp.1
  (λ (nu,sg,_)↦ z2 (nu*101+sg) 100)
  (λ (nu,sg,pr) ↦
   let nuU:=z2 (nu*101+sg) 100
   let pt:=z2 (pr*(zB (ps13_2200.filter (· > 100))+s2_0)) S_sc
   if nuU≥D_sc then pt else z2 (pt*101*101) (101*101-1)) acc1e3 h2
 generalize sp.1.foldl _ acc1e3=acc1t at h3 ⊢;exact vP _ _ _ _ _ (vP _ _ _ _ _ (vP _ _ _ _ _ (vP _ _ _ _ _ h3)))
lemma v2 {d y:ℕ} (hd:2460<2^d) (az:d≤12) (hy:2200≤ y) {ubTree:z1} {ubLast:ℕ}
  (f4:∀ k:ℕ,k≤2460→ z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
   (z1.get d ubTree k:R)/sR)
  (d6:z4 (z0 13 y) (λ r↦ Squarefree r∧(100:R)/81≤ g r)≤(ubLast:R)/sR)
  (a9:z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((2460:R)/12000)≤ g r)≤(ubLast:R)/sR)
  (acc:ℕ × ℕ × z1) (f9:z1.wf d acc.2.2) (nu w:ℕ) :
  let acc':=zU d acc nu w
  z1.wf d acc'.2.2 ∧
  y8 d ubTree ubLast acc +
   ((w:R)/sR)*zN y nu ≤
   y8 d ubTree ubLast acc':=by
 have pj:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h4:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 have iv:∀ p∈z0 13 y,p.Prime:=fun p hp=>(mem_filter.1 hp).2;dsimp only;unfold zU;dsimp only
 by_cases b4:nu≥D_sc
 ·rw[Qf b4]
  refine ⟨f9,?_⟩;unfold y8 zN;rw[if_pos b4];simp only[Nat.cast_add,add_div,mul_one];linarith
 ·rw[Qe     b4]
  have hc:zN y nu=z4 (z0 13 y) (λ r↦ Squarefree r∧1≤((nu:R)/dR)*g r):=by
   unfold zN;rw[if_neg b4]
  rw[hc]
  by_cases h0:(nu == 0)=true
  ·rw[Qf h0]
   have he:nu=0:=by simpa using h0
   subst he;refine ⟨f9,?_⟩;have b0:z4 (z0 13 y) (λ r↦ Squarefree r∧1≤((0:ℕ):R)/dR*g r)=0:=by
    rw[zM iv (Q:=fun _=>False) (λ r _↦ by norm_num),x6]
   rw[b0,mul_zero,add_zero]
  ·rw[Qe     h0]
   have h2:0< nu:=Q8 (by simpa using h0)
   have ha:(0:R)<(nu:R):=by exact_mod_cast h2
   have h6:nu<D_sc:=by omega
   by_cases en:nu<81000000
   ·rw[Qf en]
    refine ⟨f9,?_⟩;unfold y8;simp only[Nat.cast_add,add_div,add_mul];have h9:z4 (z0 13 y) (λ r↦ Squarefree r∧1≤((nu:R)/dR)*g r)≤(ubLast:R)/sR:=by
     refine (zI iv λ r _ ⟨b3,hg⟩↦ ⟨b3,?_⟩).trans d6;have xo:(nu:R)/dR≤81/100:=by
      unfold dR D_sc;rw[div_le_div_iff₀ (by norm_num) (by norm_num)]
      have:(nu:R)≤81000000:=by exact_mod_cast en.le
      push_cast;linarith
     have cz:=yQ r;nlinarith
    have hb:=Qa h9 (by positivity:(0:R)≤(w:R)/sR)
    linarith
   ·rw[Qe     en]
    have ax:=uE h2 h6 (by norm_num:0<12000)
    have h5:exp ((wR nu 12000:R)/12000)≤ dR/(nu:R):=by
     calc exp ((wR nu 12000:R)/12000)
         ≤ exp (-log ((nu:R)/dR)):=Q2.2 ax
       _=((nu:R)/dR)⁻¹:=by rw[ZA,Zx (Zm ha h4)]
       _=dR/(nu:R):=by rw[inv_div]
    have h1:z4 (z0 13 y) (λ r↦ Squarefree r∧1≤((nu:R)/dR)*g r) ≤
      z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((wR nu 12000:R)/12000)≤ g r):=by
     refine zI iv λ r _ ⟨b3,hg⟩↦ ⟨b3,h5.trans ?_⟩;rw[div_le_iff₀ ha]
     have:dR≤(nu:R)*g r:=by
      have:=Qa hg h4.le
      have a5:dR*(((nu:R)/dR)*g r)=(nu:R)*g r:=by field_simp[h4.ne']
      linarith
     linarith
    by_cases h8:wR nu 12000≤2460
    ·rw[Qf h8]
     refine ⟨z1.add_wf az f9 _ _,?_⟩;have hf:wR nu 12000∈range (2^d):=mem_range.2 (by omega)
     have h3:∑ k∈range (2^d),((z1.get d (z1.add d acc.2.2 (wR nu 12000) w) k:R)/sR) *
        ((z1.get d ubTree k:R)/sR) =
       (∑ k∈range (2^d),((z1.get d acc.2.2 k:R)/sR)*((z1.get d ubTree k:R)/sR)) +
       ((w:R)/sR)*((z1.get d ubTree (wR nu 12000):R)/sR):=by
      have h7:∀ k∈range (2^d),
        ((z1.get d (z1.add d acc.2.2 (wR nu 12000) w) k:R)/sR)*((z1.get d ubTree k:R)/sR) =
        ((z1.get d acc.2.2 k:R)/sR)*((z1.get d ubTree k:R)/sR) +
        if k=wR nu 12000 then ((w:R)/sR)*((z1.get d ubTree k:R)/sR) else 0:=by
       intro k hk;rw[z1.get_add az f9 (by omega) (mem_range.1 hk) w]
       split_ifs <;> simp[Nat.cast_add,add_div,Xj]
      rw[Qs rfl h7,sum_add_distrib,ZO _ _ _];rw[Qf hf]
     unfold y8;simp only[h3];have c0:=h1.trans (f4 (wR nu 12000) h8);have hb:=Qa c0 (by positivity:(0:R)≤(w:R)/sR)
     linarith
    ·rw[Qe h8]
     refine ⟨f9,?_⟩;unfold y8;simp only[Nat.cast_add,add_div,add_mul];have c0:z4 (z0 13 y) (λ r↦ Squarefree r∧1≤((nu:R)/dR)*g r)≤(ubLast:R)/sR:=by
      refine (h1.trans ?_).trans a9;refine zI iv λ r _ ⟨b3,hg⟩↦ ⟨b3,Zg ?_ hg⟩;exact Q2.2 (Qb (by exact_mod_cast (by omega:2460≤ wR nu 12000)) (by norm_num))
     have hb:=Qa c0 (by positivity:(0:R)≤(w:R)/sR)
     linarith
lemma q6 {a:ℕ} (ha:a.Prime) (h1:13< a) (h2:a≠17) (h3:a≠19) (h4:a≠23):23< a:=by
 by_contra h;push Not at h;interval_cases a <;> (try contradiction) <;> norm_num at ha
lemma uQ {y q n u pr:ℕ} (hy:2200≤ y) (f7:q∈z0 13 y) :
  let S:=z0 13 y
  let nu2:=z2 (n*(q*q+q+1)+u*q) (q*q)
  let pe2:=z2 (pr*(q-1)) (q*q*q)
  let w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1)
  ((pr:R)/sR) *
   z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧¬ q^3 ∣ r ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   ((w2:R)/sR)*zN y nu2:=by
 have h3:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h4:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 set S:=z0 13 y;have hS:∀ p∈S,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have hq:q.Prime:=hS q f7;have bf:(2:R)≤(q:R):=by exact_mod_cast hq.two_le
 have c7:(0:R)<(q:R):=by linarith
 have h5:0< q*q:=Qz hq.pos hq.pos;have hb:0< q*q*q:=Qz h5 hq.pos;have hj:0< q*q-1:=Zh (by have:=hq.two_le;nlinarith)
 have hS' : ∀ p∈S.erase q,p.Prime:=fun p hp=>hS p (Qr hp);have ha:S={q} ∪ S.erase q:=by
  ext p;simp only[mem_union,mem_singleton,mem_erase]
  by_cases h:p=q <;> simp[h,f7]
 have hn:Disjoint ({q}:E) (S.erase q):=Qv.2 (notMem_erase q S);dsimp only;set nu2:=z2 (n*(q*q+q+1)+u*q) (q*q);set pe2:=z2 (pr*(q-1)) (q*q*q);set w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1);have h7:z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧¬ q^3 ∣ r ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   ((1-1/(q:R))/(q:R)^2) *
    z4 (S.erase q) (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s):=by
  have ho:z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧¬ q^3 ∣ r ∧
     1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
    z4 ({q} ∪ S.erase q) (λ r↦ (q^2 ∣ r∧¬ q^3 ∣ r) ∧
     (∀ p∈S.erase q,¬ p^2 ∣ r)∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
   rw[<-ha];refine zI hS λ r _ ⟨m4,es,c6⟩↦ ?_;have g3:q^2 ∣ r:=by
    have hm:q∈S.filter (λ p↦ p^2 ∣ r):=by rw[m4];simp
    exact (mem_filter.1 hm).2
   refine ⟨⟨g3,es⟩,λ p hp hd↦ ?_,c6⟩;have hm:p∈S.filter (λ p↦ p^2 ∣ r):=mem_filter.2 ⟨Qr hp,hd⟩;rw[m4,mem_singleton] at hm;exact (mem_erase.1 hp).1 hm
  refine ho.trans ?_;rw[yR (λ p hp↦ by rw[mem_singleton.1 hp];exact hq) hS' hn,
   zP q hq]
  have hi:∀ e:ℕ,e ∉ ({2}:E) →
    (1-1/(q:R))/(q:R)^e *
     z4 (S.erase q) (λ s↦ (q^2 ∣ q^e*s∧¬ q^3 ∣ q^e*s) ∧
      (∀ p∈S.erase q,¬ p^2 ∣ q^e*s) ∧
      1≤((n:R)/dR)*g (q^e*s)+((u:R)/dR)*nu (q^e*s))=0:=by
   intro e he;have a6:e≠2:=by simpa using he
   suffices h0:z4 (S.erase q) (λ s↦ (q^2 ∣ q^e*s∧¬ q^3 ∣ q^e*s) ∧
      (∀ p∈S.erase q,¬ p^2 ∣ q^e*s) ∧
      1≤((n:R)/dR)*g (q^e*s)+((u:R)/dR)*nu (q^e*s))=0 by
    rw[h0,mul_zero]
   refine (zM hS' (Q:=fun _=>False) (λ s hs↦ ?_)).trans (x6 _);simp only[iff_false,not_and];rintro ⟨ar,gr⟩ _ _;have h9:Nat.Coprime q s:=hq.coprime_iff_not_dvd.2 λ hd↦ notMem_erase q S (hs.2 q hq hd);have h2:q^2 ∣ q^e:=(h9.pow_left 2).dvd_of_dvd_mul_right ar;have db:2≤ e:=(QJ hq.one_lt).1 h2;have da:3≤ e:=by omega
   exact gr (Qw (ZI q da) s)
  rw[ZF hi,sum_singleton];have hv:0≤1-1/(q:R):=by
   have:1/(q:R)≤1:=by rw[Q7 c7];linarith
   linarith
  refine Qa ?_ (Ql hv (QI c7.le 2));refine zI hS' λ s hs ⟨_,gq,c6⟩↦ ?_;have b3:Squarefree s:=by
   rw[Q6];intro p hp hd;rw[<-sq] at hd;have d8 : p∈S.erase q:=hs.2 p hp (Zs (QY p (by norm_num)) hd)
   exact gq p d8 (QK hd _)
  have h9:Nat.Coprime (q^2) s:=Qk 2
   (hq.coprime_iff_not_dvd.2 λ hd↦ notMem_erase q S (hs.2 q hq hd))
  have ht:nu s=0:=yO b3;rw[v6 h9,xR h9,ht,mul_zero,add_zero] at c6;have cd:g (q^2)=((q:R)^2+(q:R)+1)/(q:R)^2:=by
   rw[zW hq 2];have e9:(q:R)-1≠0:=by linarith
   field_simp[e9,c7.ne'];ring
  have hu:nu (q^2)=(q:R)/(q:R)^2:=by
   rw[zX hq (by norm_num)]
   have e9:(q:R)-1≠0:=by linarith
   field_simp[e9,c7.ne']
  have hg:((n:R)/dR)*g (q^2)+((u:R)/dR)*nu (q^2)≤(nu2:R)/dR:=by
   rw[cd,hu];have hc:=z8 (a:=n*(q*q+q+1)+u*q) h5;have a5:((n:R)/dR)*(((q:R)^2+(q:R)+1)/(q:R)^2) +
     ((u:R)/dR)*((q:R)/(q:R)^2) =
     (((n*(q*q+q+1)+u*q:ℕ):R)/((q*q:ℕ):R))/dR:=by
    push_cast;field_simp[c7.ne',h4.ne']
   rw[a5];exact Qb hc h4.le
  refine ⟨b3,c6.trans ?_⟩
  have:=Qc hg (yQ s)
  linarith [show (((n:R)/dR)*g (q^2)+((u:R)/dR)*nu (q^2))*g s =
   ((n:R)/dR)*(g (q^2)*g s)+((u:R)/dR)*(nu (q^2)*g s) by ring]
 have hr:((pr:R)/sR)*((1-1/(q:R))/(q:R)^2)≤(pe2:R)/sR:=by
  have hc:=z8 (a:=pr*(q-1)) hb;have a5:((pr:R)/sR)*((1-1/(q:R))/(q:R)^2) =
    (((pr*(q-1):ℕ):R)/((q*q*q:ℕ):R))/sR:=by
   rw[Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,Qj hq.one_le];push_cast;field_simp[c7.ne',h3.ne']
  rw[a5];exact Qb hc h3.le
 have hl:=Qa h7 (by positivity:(0:R)≤(pr:R)/sR)
 have h6:=zF hS' (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s);have hk:((pr:R)/sR)*(((1-1/(q:R))/(q:R)^2) *
   z4 (S.erase q) (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s)) ≤
   ((pe2:R)/sR)*z4 (S.erase q) (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s):=by
  rw[<-mul_assoc];exact Qc hr h6
 refine (hl.trans hk).trans ?_
 by_cases b4:nu2≥D_sc
 ·unfold zN;rw[if_pos b4,mul_one]
  have kn:w2=pe2:=by dsimp only[w2];rw[Qf b4]
  rw[kn];have c5:=yS hS' (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s);nlinarith [show (0:R)≤(pe2:R)/sR by positivity]
 ·unfold zN;rw[if_neg b4]
  have kn:w2=z2 (pe2*q*q) (q*q-1):=by dsimp only[w2];rw[Qe b4]
  rw[kn];have h8:0< nu2∨nu2=0:=by
   rcases Xm nu2 with h0 | hp;right;exact h0;left;exact hp
  rcases h8 with n7 | h0
  ·have hf:z4 (S.erase q) (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s) ≤
     ((q:R)^2/((q:R)^2-1))*z4 S (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s):=by
    have h1:z4 (S.erase q) (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s) =
      z4 (S.erase q) (λ s↦ Squarefree s∧(dR/(nu2:R))≤ g s):=by
     refine zM hS' λ s _↦ Z3 λ _↦ ?_;rw[div_le_iff₀ (by exact_mod_cast n7:(0:R)<(nu2:R))]
     have:dR≤ g s*(nu2:R)↔ 1≤((nu2:R)/dR)*g s:=by
      rw[Zn,Zb h4,QX]
     exact this.symm
    have h2:z4 S (λ s↦ Squarefree s∧1≤((nu2:R)/dR)*g s) =
      z4 S (λ s↦ Squarefree s∧(dR/(nu2:R))≤ g s):=by
     refine zM hS λ s _↦ Z3 λ _↦ ?_;rw[div_le_iff₀ (by exact_mod_cast n7:(0:R)<(nu2:R))]
     have:dR≤ g s*(nu2:R)↔ 1≤((nu2:R)/dR)*g s:=by
      rw[Zn,Zb h4,QX]
     exact this.symm
    rw[h1,h2];exact xI hS f7 _
   have hh:((pe2:R)/sR)*((q:R)^2/((q:R)^2-1)) ≤
     (z2 (pe2*q*q) (q*q-1):R)/sR:=by
    have hc:=z8 (a:=pe2*q*q) hj;have a5:((pe2:R)/sR)*((q:R)^2/((q:R)^2-1)) =
      (((pe2*q*q:ℕ):R)/((q*q-1:ℕ):R))/sR:=by
     rw[Nat.cast_mul,Nat.cast_mul,Qj (by have:=hq.two_le;nlinarith:1≤ q*q),Nat.cast_mul]
     push_cast;have a6:(q:R)^2-1≠0:=by nlinarith
     field_simp[a6,h3.ne']
    rw[a5];exact Qb hc h3.le
   calc ((pe2:R)/sR)*z4 (S.erase q) _
       ≤ ((pe2:R)/sR)*(((q:R)^2/((q:R)^2-1))*z4 S _) :=
         Qa hf (by positivity)
     _=(((pe2:R)/sR)*((q:R)^2/((q:R)^2-1)))*z4 S _:=by ring
     _≤_:=Qc hh (zF hS _)
  ·rw[h0]
   have hz:z4 (S.erase q) (λ s↦ Squarefree s∧1≤((0:ℕ):R)/dR*g s)=0:=by
    rw[zM hS' (Q:=fun _=>False) (λ _ _↦ by norm_num),x6]
   rw[hz,mul_zero];positivity [zF hS (λ r↦ Squarefree r∧1≤((0:ℕ):R)/dR*g r)]
lemma xW {y q k c n u:ℕ} (hy:2200≤ y) (f7:q∈z0 13 y)
  (hk:2≤ k) (ir:2≤ c) (vp:c≤ q) :
  let S:=z0 13 y
  let nuU:=z2 (n*c+u) (c-1)
  z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^k ∣ r ∧
   1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   (1/(q:R)^k)*(if nuU≥D_sc then 1 else ((c:R)^2/((c:R)^2-1))*zN y nuU):=by
 have h5:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 set S:=z0 13 y;have hS:∀ p∈S,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have hq:q.Prime:=hS q f7;have bf:(2:R)≤(q:R):=by exact_mod_cast hq.two_le
 have zz:(2:R)≤(c:R):=by exact_mod_cast ir
 have zh:(c:R)≤(q:R):=by exact_mod_cast vp
 have c7:(0:R)<(q:R):=by linarith
 have p5:(0:R)<(c:R)-1:=by linarith
 have e9:(0:R)<(q:R)-1:=by linarith
 have hS' : ∀ p∈S.erase q,p.Prime:=fun p hp=>hS p (Qr hp);have h4:S={q} ∪ S.erase q:=by
  ext p;simp only[mem_union,mem_singleton,mem_erase]
  by_cases h:p=q <;> simp[h,f7]
 have hj:Disjoint ({q}:E) (S.erase q):=Qv.2 (notMem_erase q S);dsimp only;set nuU:=z2 (n*c+u) (c-1);have hl:z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^k ∣ r ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   z4 ({q} ∪ S.erase q) (λ r↦ q^k ∣ r ∧
    (∀ p∈S.erase q,¬ p^2 ∣ r)∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
  rw[<-h4];refine zI hS λ r _ ⟨m4,mc,c6⟩↦ ⟨mc,λ p hp hd↦ ?_,c6⟩;have hm:p∈S.filter (λ p↦ p^2 ∣ r):=mem_filter.2 ⟨Qr hp,hd⟩;rw[m4,mem_singleton] at hm;exact (mem_erase.1 hp).1 hm
 have h9:z4 ({q} ∪ S.erase q) (λ r↦ q^k ∣ r ∧
    (∀ p∈S.erase q,¬ p^2 ∣ r)∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   (1/(q:R)^k)*z4 (S.erase q) (λ s↦ Squarefree s∧1≤((nuU:R)/dR)*g s):=by
  have ho:z4 ({q} ∪ S.erase q) (λ r↦ q^k ∣ r ∧
     (∀ p∈S.erase q,¬ p^2 ∣ r)∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
    z4 ({q} ∪ S.erase q) (λ r↦ q^k ∣ r ∧
     (Squarefree (zH (S.erase q) r)∧1≤((nuU:R)/dR)*g (zH (S.erase q) r))):=by
   refine zI (λ p hp↦ by rw[<-h4] at hp;exact hS p hp) λ r hr ⟨mc,gq,c6⟩↦ ?_
   set s:=zH (S.erase q) r;set e:=r.factorization q;have h3:0< s:=zC hS' r;have h8:z3 (S.erase q) s:=⟨h3,λ p hp hd↦ by
    have hf:0< s.factorization p:=(hp.dvd_iff_one_le_factorization h3.ne').1 hd;rw[z6 hS'] at hf;split_ifs at hf with h;exact h;omega⟩
   have h6:r=q^e*s:=by
    apply Qi hr.1.ne' (Qz (Q3 hq.pos e) h3).ne';intro p;rw[Qn (Q3 hq.pos e).ne' h3.ne',Finsupp.add_apply,
     Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,hq.factorization,
     Finsupp.single_apply,z6 hS']
    by_cases c2:q=p
    ·subst c2;simp[notMem_erase,e]
    ·simp only[c2,ite_false,mul_zero,zero_add]
     by_cases d8 : p∈S.erase q
     ·simp[d8]
     ·simp only[d8,ite_false];by_contra a6
      have c4:p∈r.primeFactors:=by rw[<-Qd];exact Qg.2 a6
      have hm:=hr.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4);rw[<-h4] at hm;exact d8 (mem_erase.2 ⟨Ne.symm c2,hm⟩)
   have b3:Squarefree s:=by
    rw[Q6];intro p hp hd;rw[<-sq] at hd;have d8 : p∈S.erase q:=h8.2 p hp (Zs (QY p (by norm_num)) hd)
    exact gq p d8 (h6 ▸ QK hd _)
   have h7:Nat.Coprime (q^e) s:=Qk e
    (hq.coprime_iff_not_dvd.2 λ hd↦ notMem_erase q S (h8.2 q hq hd))
   have hn:nu s=0:=yO b3;rw[h6,v6 h7,xR h7,hn,mul_zero,add_zero] at c6;have hi:g (q^e)≤(c:R)/((c:R)-1):=by
    refine (wD hq).le.trans ?_;rw[div_le_div_iff₀ e9 p5];nlinarith
   have hg:nu (q^e)≤1/((c:R)-1):=by
    refine (uY hq).trans ?_;rw[div_le_div_iff₀ e9 p5];linarith
   have hh:((n:R)/dR)*g (q^e)+((u:R)/dR)*nu (q^e)≤(nuU:R)/dR:=by
    have ha:=Qa hi (by positivity:(0:R)≤(n:R)/dR)
    have hb:=Qa hg (by positivity:(0:R)≤(u:R)/dR)
    have hc:=z8 (a:=n*c+u) (by omega:0< c-1)
    have a5:((n:R)/dR)*((c:R)/((c:R)-1))+((u:R)/dR)*(1/((c:R)-1)) =
      (((n*c+u:ℕ):R)/((c-1:ℕ):R))/dR:=by
     rw[Nat.cast_add,Nat.cast_mul,Qj (by omega:1≤ c)];push_cast
     field_simp[p5.ne',h5.ne']
    have h1:((n:R)/dR)*g (q^e)+((u:R)/dR)*nu (q^e) ≤
      (((n*c+u:ℕ):R)/((c-1:ℕ):R))/dR:=by linarith
    exact h1.trans (Qb hc h5.le)
   refine ⟨mc,b3,c6.trans ?_⟩
   have:=Qc hh (yQ s)
   linarith [show (((n:R)/dR)*g (q^e)+((u:R)/dR)*nu (q^e))*g s =
    ((n:R)/dR)*(g (q^e)*g s)+((u:R)/dR)*(nu (q^e)*g s) by ring]
  refine ho.trans ?_;rw[zQ (λ p hp↦ by rw[mem_singleton.1 hp];exact hq) hS' hj
   (P1:=fun a=>q^k ∣ a) (P2:=fun s=>Squarefree s∧1≤((nuU:R)/dR)*g s)]
  ·rw[y9 hq k]
  ·intro a s ha hs
   have h7:Nat.Coprime (q^k) s:=Qk k
    (hq.coprime_iff_not_dvd.2 λ hd↦ notMem_erase q S (hs.2 q hq hd))
   have he:zH (S.erase q) (a*s)=s:=by
    apply Qi (zC hS' (a*s)).ne' hs.1.ne';intro p;rw[z6 hS',Qn ha.1.ne' hs.1.ne',Finsupp.add_apply]
    by_cases d8 : p∈S.erase q
    ·rw[Qf d8]
     have c2:p≠q:=(mem_erase.1 d8).1;have ds:a.factorization p=0:=by
      by_contra a6;have c4:p∈a.primeFactors:=by rw[<-Qd];exact Qg.2 a6
      exact c2 (mem_singleton.1 (ha.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4)))
     rw[ds,zero_add]
    ·rw[Qe d8];by_contra a6
     have c4:p∈s.primeFactors:=by rw[<-Qd];exact Qg.2 (Ne.symm a6)
     exact d8 (hs.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4))
   rw[h7.dvd_mul_right,he]
 refine (hl.trans h9).trans ?_;refine Qa ?_ (by positivity)
 by_cases b4:nuU≥D_sc
 ·rw[Qf b4];exact yS hS' _
 ·rw[Qe b4];unfold zN;rw[if_neg b4]
  rcases Xm nuU with h0 | hf
  ·rw[h0]
   have hz:z4 (S.erase q) (λ s↦ Squarefree s∧1≤((0:ℕ):R)/dR*g s)=0:=by
    rw[zM hS' (Q:=fun _=>False) (λ _ _↦ by norm_num),x6]
   rw[hz];exact Qh (Ql (Z6 _) (by nlinarith)) (zF hS _)
  ·have h1:z4 (S.erase q) (λ s↦ Squarefree s∧1≤((nuU:R)/dR)*g s) =
     z4 (S.erase q) (λ s↦ Squarefree s∧(dR/(nuU:R))≤ g s):=by
    refine zM hS' λ s _↦ Z3 λ _↦ ?_;rw[div_le_iff₀ (by positivity:(0:R)<(nuU:R))]
    have:dR≤ g s*(nuU:R)↔ 1≤((nuU:R)/dR)*g s:=by
     rw[Zn,Zb h5,QX]
    exact this.symm
   have h2:z4 S (λ s↦ Squarefree s∧1≤((nuU:R)/dR)*g s) =
     z4 S (λ s↦ Squarefree s∧(dR/(nuU:R))≤ g s):=by
    refine zM hS λ s _↦ Z3 λ _↦ ?_;rw[div_le_iff₀ (by positivity:(0:R)<(nuU:R))]
    have:dR≤ g s*(nuU:R)↔ 1≤((nuU:R)/dR)*g s:=by
     rw[Zn,Zb h5,QX]
    exact this.symm
   rw[h1,h2];refine (xI hS f7 _).trans ?_;refine Qc ?_ (zF hS _);rw[div_le_div_iff₀ (by nlinarith) (by nlinarith)];nlinarith
lemma rL {y q1 q2 a1 a2 n u:ℕ} (hy:2200≤ y)
  (gm:q1∈z0 13 y) (gl:q2∈z0 13 y) (a6:q1≠q2)
  (cl:2≤ a1) (n1:2≤ a2) (h1:a1≤ q1) (h2:a2≤ q2) :
  let S:=z0 13 y
  let fNum:=a1*a2
  let fDen:=(a1-1)*(a2-1)
  let nuU:=z2 (n*fNum+u*(fNum-fDen)) fDen
  z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q1,q2} ∧
   1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   (1/((q1:R)^2*(q2:R)^2)) *
    (if nuU≥D_sc then 1
     else (((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1)))*zN y nuU):=by
 have hi:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 set S:=z0 13 y;have hS:∀ p∈S,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have e9:=hS q1 gm;have g3:=hS q2 gl;have rz:(2:R)≤(a1:R):=by exact_mod_cast cl
 have ry:(2:R)≤(a2:R):=by exact_mod_cast n1
 have ym:(a1:R)≤(q1:R):=by exact_mod_cast h1
 have yl:(a2:R)≤(q2:R):=by exact_mod_cast h2
 set T:E:={q1,q2};set S':=S \ T;have m2:T ⊆ S:=by intro p hp;simp only[T,mem_insert,mem_singleton] at hp;rcases hp with rfl | rfl;exact gm;exact gl
 have hT:∀ p∈T,p.Prime:=fun p hp=>hS p (m2 hp);have hS' : ∀ p∈S',p.Prime:=fun p hp=>hS p (mem_sdiff.1 hp).1;have h8:S=T ∪ S':=(QT m2).symm;have h6:Disjoint T S':=ZH;dsimp only;set fNum:=a1*a2;set fDen:=(a1-1)*(a2-1);set nuU:=z2 (n*fNum+u*(fNum-fDen)) fDen;have h4:0< fDen:=Qz (by omega) (by omega)
 have he:fDen≤ fNum:=Nat.mul_le_mul (by omega) (by omega)
 have ho:(0:R)<(fDen:R):=by exact_mod_cast h4
 have hj:z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)=T ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   (1/((q1:R)^2*(q2:R)^2)) *
    z4 S' (λ s↦ Squarefree s∧1≤((nuU:R)/dR)*g s):=by
  have hv:z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)=T ∧
     1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
    z4 (T ∪ S') (λ r↦ (q1^2 ∣ r∧q2^2 ∣ r) ∧
     (Squarefree (zH S' r)∧1≤((nuU:R)/dR)*g (zH S' r))):=by
   rw[<-h8];refine zI hS λ r hr ⟨m4,c6⟩↦ ?_;have hF:q1^2 ∣ r:=(mem_filter.1 (show q1∈S.filter (λ p↦ p^2 ∣ r) by rw[m4];simp[T])).2
   have hD:q2^2 ∣ r:=(mem_filter.1 (show q2∈S.filter (λ p↦ p^2 ∣ r) by rw[m4];simp[T])).2
   set m:=zH T r;set s:=zH S' r;have h3:=zC hT r;have h5:=zC hS' r;have hg:z3 T m:=⟨h3,λ p hp hd↦ by
    have h7:=(hp.dvd_iff_one_le_factorization h3.ne').1 hd;rw[z6 hT] at h7;split_ifs at h7 with h;exact h;omega⟩
   have hf:z3 S' s:=⟨h5,λ p hp hd↦ by
    have h7:=(hp.dvd_iff_one_le_factorization h5.ne').1 hd;rw[z6 hS'] at h7;split_ifs at h7 with h;exact h;omega⟩
   have h9:r=m*s:=by
    apply Qi hr.1.ne' (Qz h3 h5).ne';intro p;rw[Qn h3.ne' h5.ne',Finsupp.add_apply,
     z6 hT,z6 hS']
    by_cases ee:p∈T
    ·have d8 : p ∉ S':=Qm.1 h6 ee;simp[ee,d8]
    ·by_cases d8 : p∈S'
     ·simp[ee,d8]
     ·simp only[ee,d8,ite_false,add_zero];by_contra a6
      have c4:p∈r.primeFactors:=by rw[<-Qd];exact Qg.2 a6
      have il:=hr.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4);rw[h8,mem_union] at il;tauto
   have b3:Squarefree s:=by
    rw[Q6];intro p hp hd;rw[<-sq] at hd;have d8 : p∈S':=hf.2 p hp (Zs (QY p (by norm_num)) hd)
    have hw:p∈S.filter (λ p↦ p^2 ∣ r) :=
     mem_filter.2 ⟨(mem_sdiff.1 d8).1,h9 ▸ QK hd m⟩
    rw[m4] at hw;exact (mem_sdiff.1 d8).2 hw
   have hC:=zV h6 hg hf;have hH:=yO b3;rw[h9,v6 hC,xR hC,hH,mul_zero,add_zero] at c6;have hx:m=q1^(m.factorization q1)*q2^(m.factorization q2):=by
    apply Qi h3.ne' (Qz (Q3 e9.pos _) (Q3 g3.pos _)).ne';intro p;rw[Qn (Q3 e9.pos _).ne' (Q3 g3.pos _).ne',Finsupp.add_apply,
     Nat.factorization_pow,Nat.factorization_pow,Finsupp.smul_apply,Finsupp.smul_apply,
     smul_eq_mul,smul_eq_mul,e9.factorization,g3.factorization,
     Finsupp.single_apply,Finsupp.single_apply]
    by_cases og:q1=p
    ·rw[<-og];simp[a6.symm,m]
    ·by_cases iw:q2=p
     ·rw[<-iw];simp[a6,m]
     ·simp only[og,iw,ite_false,mul_zero,add_zero];by_contra bo
      have c4:p∈m.primeFactors:=by rw[<-Qd];exact Qg.2 bo
      have il:=hg.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4);simp only[T,mem_insert,mem_singleton] at il;rcases il with rfl | rfl;exact og rfl;exact iw rfl
   have hq:Nat.Coprime (q1^(m.factorization q1)) (q2^(m.factorization q2)) :=
    ((QC e9 g3).2 a6).pow _ _
   have hI:g m≤(fNum:R)/(fDen:R):=by
    rw[hx,v6 hq];have o0:g (q1^m.factorization q1)≤(a1:R)/((a1:R)-1) :=
     (wD e9).le.trans (by rw[div_le_div_iff₀ (by linarith) (by linarith)];nlinarith)
    have cd:g (q2^m.factorization q2)≤(a2:R)/((a2:R)-1) :=
     (wD g3).le.trans (by rw[div_le_div_iff₀ (by linarith) (by linarith)];nlinarith)
    calc g (q1^m.factorization q1)*g (q2^m.factorization q2)
        ≤ ((a1:R)/((a1:R)-1))*((a2:R)/((a2:R)-1)) :=
          QV o0 cd (yQ _) (Ql (by positivity) (by linarith))
      _=(fNum:R)/(fDen:R):=by
          dsimp only[fNum,fDen];rw[Nat.cast_mul,Nat.cast_mul,Qj (by omega:1≤ a1),
            Qj (by omega:1≤ a2),Nat.cast_one,Wd]
   have hu:nu m≤((fNum-fDen:ℕ):R)/(fDen:R):=by
    rw[wC,Qj he,sub_div,QR ho.ne']
    have:=rX h3;linarith
   have ht:((n:R)/dR)*g m+((u:R)/dR)*nu m≤(nuU:R)/dR:=by
    have ha:=Qa hI (by positivity:(0:R)≤(n:R)/dR)
    have hb:=Qa hu (by positivity:(0:R)≤(u:R)/dR)
    have hc:=z8 (a:=n*fNum+u*(fNum-fDen)) h4;have a5:((n:R)/dR)*((fNum:R)/(fDen:R)) +
      ((u:R)/dR)*(((fNum-fDen:ℕ):R)/(fDen:R)) =
      (((n*fNum+u*(fNum-fDen):ℕ):R)/(fDen:R))/dR:=by
     rw[Nat.cast_add,Nat.cast_mul n fNum,Nat.cast_mul u (fNum-fDen)];ring
    have c0:((n:R)/dR)*g m+((u:R)/dR)*nu m ≤
      (((n*fNum+u*(fNum-fDen):ℕ):R)/(fDen:R))/dR:=by linarith
    exact c0.trans (Qb hc hi.le)
   refine ⟨⟨hF,hD⟩,b3,c6.trans ?_⟩
   have:=Qc ht (yQ s)
   linarith [show (((n:R)/dR)*g m+((u:R)/dR)*nu m)*g s =
    ((n:R)/dR)*(g m*g s)+((u:R)/dR)*(nu m*g s) by ring]
  refine hv.trans ?_;rw[zQ hT hS' h6
   (P1:=fun m=>q1^2 ∣ m∧q2^2 ∣ m)
   (P2:=fun s=>Squarefree s∧1≤((nuU:R)/dR)*g s)]
  ·have ee:z4 T (λ m↦ q1^2 ∣ m∧q2^2 ∣ m)=1/((q1:R)^2*(q2:R)^2):=by
    have h1:z4 T (λ m↦ q1^2 ∣ m∧q2^2 ∣ m)=z4 T (λ m↦ ∀ p∈T,p^2 ∣ m) :=
     zM hT λ m _↦ by simp[T]
    rw[h1,uX hT (Subset.refl T),prod_pair a6];ring
   rw[ee]
  ·intro m s hm hs
   have hB:Nat.Coprime (q1^2) s:=Qk 2
    (e9.coprime_iff_not_dvd.2 λ hd↦ (mem_sdiff.1 (hs.2 q1 e9 hd)).2 (by simp[T]))
   have hA:Nat.Coprime (q2^2) s:=Qk 2
    (g3.coprime_iff_not_dvd.2 λ hd↦ (mem_sdiff.1 (hs.2 q2 g3 hd)).2 (by simp[T]))
   have hk:zH S' (m*s)=s:=by
    apply Qi (zC hS' (m*s)).ne' hs.1.ne';intro p;rw[z6 hS',Qn hm.1.ne' hs.1.ne',Finsupp.add_apply]
    by_cases d8 : p∈S'
    ·rw[Qf d8]
     have vl:m.factorization p=0:=by
      by_contra bo;have c4:p∈m.primeFactors:=by rw[<-Qd];exact Qg.2 bo
      exact Qm.1 h6 (hm.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4)) d8
     rw[vl,zero_add]
    ·rw[Qe d8];by_contra bo
     have c4:p∈s.primeFactors:=by rw[<-Qd];exact Qg.2 (Ne.symm bo)
     exact d8 (hs.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4))
   rw[hB.dvd_mul_right,hA.dvd_mul_right,hk]
 refine hj.trans ?_;refine Qa ?_ (by positivity)
 by_cases b4:nuU≥D_sc
 ·rw[Qf b4];exact yS hS' _
 ·rw[Qe     b4];unfold zN;rw[if_neg b4]
  rcases Xm nuU with h0 | h7
  ·rw[h0]
   have hz:z4 S' (λ s↦ Squarefree s∧1≤((0:ℕ):R)/dR*g s)=0:=by
    rw[zM hS' (Q:=fun _=>False) (λ _ _↦ by norm_num),x6]
   rw[hz];exact Qh (Ql (by positivity) (Qh (by nlinarith) (by nlinarith))) (zF hS _)
  ·have nw:S'=(S.erase     q1).erase q2:=by
    ext p;simp only[S',T,mem_sdiff,mem_insert,mem_singleton,mem_erase];tauto
   have hl:q2∈S.erase q1:=mem_erase.2 ⟨a6.symm,gl⟩;have c9:∀ p∈S.erase q1,p.Prime:=fun p hp=>hS p (Qr hp);have hh:∀ (U:E) (hU:∀ p∈U,p.Prime),
     z4 U (λ s↦ Squarefree s∧1≤((nuU:R)/dR)*g s) =
     z4 U (λ s↦ Squarefree s∧(dR/(nuU:R))≤ g s):=fun U hU =>
    zM hU λ s _↦ Z3 λ _↦ by
     rw[div_le_iff₀ (by positivity:(0:R)<(nuU:R))]
     have:dR≤ g s*(nuU:R)↔ 1≤((nuU:R)/dR)*g s:=by
      rw[Zn,Zb hi,QX]
     exact this.symm
   rw[hh S' hS',hh S hS,nw];have m7:=xI c9 hl (dR/(nuU:R));have db:=xI hS gm (dR/(nuU:R));have hG:(q1:R)^2/((q1:R)^2-1)≤(a1:R)^2/((a1:R)^2-1):=by
    rw[div_le_div_iff₀ (by nlinarith) (by nlinarith)];nlinarith
   have hE:(q2:R)^2/((q2:R)^2-1)≤(a2:R)^2/((a2:R)^2-1):=by
    rw[div_le_div_iff₀ (by nlinarith) (by nlinarith)];nlinarith
   have hn:((q2:R)^2/((q2:R)^2-1))*((q1:R)^2/((q1:R)^2-1)) ≤
     ((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1)):=by
    have h1:=QV hE hG (Ql (Z6 _) (by nlinarith)) (Ql (Z6 _) (by nlinarith))
    have a5:((a2:R)^2/((a2:R)^2-1))*((a1:R)^2/((a1:R)^2-1)) =
      ((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1)):=by
     rw[Wd,QX ((a2:R)^2),QX ((a2:R)^2-1)]
    linarith
   calc z4 ((S.erase q1).erase q2) _
       ≤ ((q2:R)^2/((q2:R)^2-1))*z4 (S.erase q1) _:=m7
     _≤((q2:R)^2/((q2:R)^2-1))*(((q1:R)^2/((q1:R)^2-1))*z4 S _) :=
         Qa db (Ql (Z6 _) (by nlinarith))
     _=(((q2:R)^2/((q2:R)^2-1))*((q1:R)^2/((q1:R)^2-1)))*z4 S _:=by ring
     _≤_:=Qc hn (zF hS _)
lemma xZ {d y:ℕ} (hd:2460<2^d) (az:d≤12) (hy:2200≤ y) {ubTree:z1} {ubLast:ℕ}
  (f4:∀ k:ℕ,k≤2460→ z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
   (z1.get d ubTree k:R)/sR)
  (d6:z4 (z0 13 y) (λ r↦ Squarefree r∧(100:R)/81≤ g r)≤(ubLast:R)/sR)
  (a9:z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((2460:R)/12000)≤ g r)≤(ubLast:R)/sR)
  {α : Type} (l:List α) (fNu fW : α→ ℕ) (fProb : α→ R)
  (eq:∀ x∈l,fProb x≤((fW x:R)/sR)*zN y (fNu x))
  (acc:ℕ × ℕ × z1) (f9:z1.wf d acc.2.2) :
  let res:=l.foldl (λ a x↦ zU d a (fNu x) (fW x)) acc
  z1.wf d res.2.2 ∧
  y8 d ubTree ubLast acc+(l.map fProb).sum≤ y8 d ubTree ubLast res:=by
 dsimp only
 induction l generalizing acc with
 | nil=>simp[f9]
 | cons x rest ih =>
  simp only[QQ,List.map_cons,List.sum_cons];have h1:=v2 hd az hy f4 d6 a9 acc f9 (fNu x) (fW x);dsimp only at h1;have h2:=ih (λ z hz↦ eq z (by simp[hz])) (zU d acc (fNu x) (fW x)) h1.1
  have hx:=eq x (by simp)
  exact ⟨h2.1,by linarith [h1.2,h2.2]⟩
lemma r4 {y a1 a2 wp:ℕ} (hy:2200≤ y) (cl:2≤ a1) (n1:2≤ a2)
  (Tset:Finset (E))
  (ex:∀ T∈Tset,∃ q1 q2,T={q1,q2}∧q1∈z0 13 y∧q2∈z0 13 y ∧
   q1≠q2∧a1≤ q1∧a2≤ q2)
  (kl:∑ T∈Tset,(∏ q∈T,(1:R)/((q:R)^2))≤(wp:R)/sR)
  (n u pr:ℕ) :
  let S:=z0 13 y
  let fNum:=a1*a2;let fDen:=(a1-1)*(a2-1)
  let cNum:=a1*a1*a2*a2;let cDen:=(a1*a1-1)*(a2*a2-1)
  let nuU:=z2 (n*fNum+u*(fNum-fDen)) fDen
  let pt:=z2 (pr*wp) S_sc
  let w:=if nuU≥D_sc then pt else z2 (pt*cNum) cDen
  ((pr:R)/sR) *
   z4 S (λ r↦ (S.filter (λ p↦ p^2 ∣ r))∈Tset ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   ((w:R)/sR)*zN y nuU:=by
 have h5:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have ha:0<S_sc:=by unfold S_sc;norm_num
 set S:=z0 13 y;have hS:∀ p∈S,p.Prime:=fun p hp=>(mem_filter.1 hp).2;dsimp only;set fNum:=a1*a2;set fDen:=(a1-1)*(a2-1);set cNum:=a1*a1*a2*a2;set cDen:=(a1*a1-1)*(a2*a2-1);set nuU:=z2 (n*fNum+u*(fNum-fDen)) fDen;set pt:=z2 (pr*wp) S_sc;set w:=if nuU≥D_sc then pt else z2 (pt*cNum) cDen;have rz:(2:R)≤(a1:R):=by exact_mod_cast cl
 have ry:(2:R)≤(a2:R):=by exact_mod_cast n1
 have h3:0< cDen:=Qz (Zh (by nlinarith)) (Zh (by nlinarith))
 have h4:0≤ zN y nuU:=by
  unfold zN;split_ifs;exact Q4;exact zF hS _
 have h0:0≤(if nuU≥D_sc then (1:R)
   else (((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1)))*zN y nuU):=by
  split_ifs
  ·exact Q4
  ·exact Qh (Ql (by positivity) (Qh (by nlinarith) (by nlinarith))) h4
 have h9:z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)∈Tset ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   ((wp:R)/sR)*(if nuU≥D_sc then 1
    else (((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1)))*zN y nuU):=by
  have h1:z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)∈Tset ∧
     1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
    z4 S (λ r↦ ∃ T∈Tset,S.filter (λ p↦ p^2 ∣ r)=T ∧
     1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) :=
   zI hS λ r _ ⟨hT,c6⟩↦ ⟨_,hT,rfl,c6⟩
  refine (h1.trans (yK hS Tset _)).trans ?_;have hb:∑ T∈Tset,z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)=T ∧
     1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
    ∑ T∈Tset,(∏ q∈T,(1:R)/((q:R)^2))*(if nuU≥D_sc then 1
     else (((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1)))*zN y nuU):=by
   refine QE λ T hT↦ ?_;obtain ⟨q1,q2,rfl,e9,g3,a6,h1,h2⟩:=ex T hT;have hp:=rL hy e9 g3 a6 cl n1 h1 h2 (n:=n) (u:=u);dsimp only at hp;rw[prod_pair a6];have h8:(1:R)/(q1:R)^2*(1/(q2:R)^2)=1/((q1:R)^2*(q2:R)^2):=by ring
   rw[h8];exact hp
  refine hb.trans ?_;rw[<-sum_mul];exact Qc kl h0
 have m0:((pr:R)/sR)*((wp:R)/sR)≤(pt:R)/sR:=by
  have hc:=z8 (a:=pr*wp) ha;have a5:((pr:R)/sR)*((wp:R)/sR)=(((pr*wp:ℕ):R)/sR)/sR:=by
   rw[Nat.cast_mul];ring
  rw[a5];exact Qb hc h5.le
 have h7:((pr:R)/sR) *
   z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)∈Tset ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
   ((pt:R)/sR)*(if nuU≥D_sc then 1
    else (((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1)))*zN y nuU):=by
  calc ((pr:R)/sR)*z4 S _
      ≤ ((pr:R)/sR)*(((wp:R)/sR)*_):=Qa h9 (by positivity)
    _=(((pr:R)/sR)*((wp:R)/sR))*_:=by ring
    _≤((pt:R)/sR)*_:=Qc m0 h0
 refine h7.trans ?_
 by_cases b4:nuU≥D_sc
 ·rw[Qf b4];dsimp only[w];rw[Qf b4];unfold zN;rw[if_pos b4]
 ·rw[Qe b4];dsimp only[w];rw[Qe b4]
  have h6:((pt:R)/sR)*(((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1))) ≤
    (z2 (pt*cNum) cDen:R)/sR:=by
   have hc:=z8 (a:=pt*cNum) h3;have a5:((pt:R)/sR)*(((a1:R)^2*(a2:R)^2)/(((a1:R)^2-1)*((a2:R)^2-1))) =
     (((pt*cNum:ℕ):R)/(cDen:R))/sR:=by
    dsimp only[cNum,cDen];rw[Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,
     Qj (by nlinarith:1≤ a1*a1),Qj (by nlinarith:1≤ a2*a2),
     Nat.cast_mul,Nat.cast_mul]
    push_cast;have h1:(a1:R)^2-1≠0:=by nlinarith
    have h2:(a2:R)^2-1≠0:=by nlinarith
    field_simp[h1,h2,h5.ne']
   rw[a5];exact Qb hc h5.le
  rw[<-mul_assoc];exact Qc h6 h4
lemma v1 {y a1 a2 wp:ℕ} (hy:2200≤ y) (cl:2≤ a1) (n1:2≤ a2)
  {ubTree:z1} {ubLast:ℕ}
  (f4:∀ k:ℕ,k≤2460→ z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
   (z1.get 12 ubTree k:R)/sR)
  (d6:z4 (z0 13 y) (λ r↦ Squarefree r∧(100:R)/81≤ g r)≤(ubLast:R)/sR)
  (a9:z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((2460:R)/12000)≤ g r)≤(ubLast:R)/sR)
  (Tset:Finset (E))
  (ex:∀ T∈Tset,∃ q1 q2,T={q1,q2}∧q1∈z0 13 y∧q2∈z0 13 y ∧
   q1≠q2∧a1≤ q1∧a2≤ q2)
  (kl:∑ T∈Tset,(∏ q∈T,(1:R)/((q:R)^2))≤(wp:R)/sR)
  (st1:List (ℕ × ℕ × ℕ)) (acc:ℕ × ℕ × z1) (f9:z1.wf 12 acc.2.2) :
  z1.wf 12 (xH st1 acc a1 a2 wp).2.2 ∧
  y8 12 ubTree ubLast acc +
   (st1.map (λ (n,u,pr)↦ ((pr:R)/sR) *
    z4 (z0 13 y) (λ r↦ (z0 13 y).filter (λ p↦ p^2 ∣ r)∈Tset ∧
     1≤((n:R)/dR)*g r+((u:R)/dR)*nu r))).sum ≤
   y8 12 ubTree ubLast (xH st1 acc a1 a2 wp):=by
 unfold xH;exact xZ (by norm_num) (Qp 12) hy f4 d6 a9 st1
  (λ (nu,sg,_)↦ z2 (nu*(a1*a2)+sg*(a1*a2-(a1-1)*(a2-1))) ((a1-1)*(a2-1)))
  (λ (nu,sg,pr) ↦
   let nuU:=z2 (nu*(a1*a2)+sg*(a1*a2-(a1-1)*(a2-1))) ((a1-1)*(a2-1))
   let pt:=z2 (pr*wp) S_sc
   if nuU≥D_sc then pt else z2 (pt*(a1*a1*a2*a2)) ((a1*a1-1)*(a2*a2-1)))
  (λ   (n,u,pr)↦ ((pr:R)/sR) *
   z4 (z0 13 y) (λ r↦ (z0 13 y).filter (λ p↦ p^2 ∣ r)∈Tset ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r))
  (λ ⟨n,u,pr⟩ _↦ r4 hy cl n1 Tset ex kl n u pr) acc f9
set_option maxHeartbeats 1000000 in
lemma uK {y s2_0:ℕ} (hy:16000≤ y)
  (xc:∑ p∈z0 2200 y,(1:R)/((p:R)^2)≤(s2_0:R)/sR)
  {ps13_2200:List ℕ} (dj:ps13_2200.Nodup) (g8:ps13_2200.toFinset=z0 13 2200)
  {ubTree:z1} {ubLast:ℕ}
  (f4:∀ k:ℕ,k≤2460→ z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
   (z1.get 12 ubTree k:R)/sR)
  (d6:z4 (z0 13 y) (λ r↦ Squarefree r∧(100:R)/81≤ g r)≤(ubLast:R)/sR)
  (a9:z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((2460:R)/12000)≤ g r)≤(ubLast:R)/sR) :
  let res:=yX s2_0 ps13_2200
  z1.wf 12 res.2.2∧vM y≤ y8 12 ubTree ubLast res:=by
 have hh:2200≤ y:=by omega
 have h7:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have j1:0<S_sc:=by unfold S_sc;norm_num
 have hX:2460<2^12:=by norm_num
 set S:=z0 13 y;have hS:∀ p∈S,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have dx:∀ p∈zA 13,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have hF:∀ c:ℕ,13≤ c→ c≤2200 →
   ∑ p∈z0 c y,(1:R)/((p:R)^2) ≤
    ((zB (ps13_2200.filter (· > c))+s2_0:ℕ):R)/sR:=by
  intro c p5 ir;have k4:z0 c y=z0 c 2200 ∪ z0 2200 y:=by
   ext p;simp only[z0,mem_union,mem_filter,mem_Ioc];constructor
   ·rintro ⟨⟨h1,h2⟩,hp⟩;by_cases h:p≤2200;left;exact ⟨⟨h1,h⟩,hp⟩;right;exact ⟨⟨by omega,h2⟩,hp⟩
   ·rintro (⟨⟨h1,h2⟩,hp⟩ | ⟨⟨h1,h2⟩,hp⟩) <;> exact ⟨⟨by omega,by omega⟩,hp⟩
  have dt:Disjoint (z0 c 2200) (z0 2200 y):=Qm.2 λ p h1 h2↦ by
   have a:=(mem_Ioc.1 (mem_filter.1 h1).1).2;have b:=(mem_Ioc.1 (mem_filter.1 h2).1).1;omega
  have hM:(ps13_2200.filter (· > c)).toFinset=z0 c 2200:=by
   ext p;simp only[List.mem_toFinset,List.mem_filter,QF];rw[<-List.mem_toFinset,g8];simp only[z0,mem_filter,mem_Ioc];constructor
   ·rintro ⟨⟨⟨h1,h2⟩,hp⟩,h3⟩;exact ⟨⟨by omega,by omega⟩,hp⟩
   ·rintro ⟨⟨h1,h2⟩,hp⟩;exact ⟨⟨⟨by omega,by omega⟩,hp⟩,by omega⟩
  have hU:(ps13_2200.filter (· > c)).Nodup:=dj.filter _;have hN:∀ p∈ps13_2200.filter (· > c),0< p:=fun p hp=>by
   have hm:=List.mem_filter.1 hp;simp only[QF] at hm;omega
  have jc:=wN hU hN;rw[hM] at jc;rw[k4,sum_union dt,Nat.cast_add,add_div];linarith
 have hQ:∑ p∈S,(1:R)/((p:R)^2)≤((zB ps13_2200+s2_0:ℕ):R)/sR:=by
  have h1:=wN dj (λ p hp↦ by
   have:p∈z0 13 2200:=by rw[<-g8];exact List.mem_toFinset.2 hp
   exact (mem_filter.1 this).2.pos)
  rw[g8] at h1;have k4:S=z0 13 2200 ∪ z0 2200 y:=by
   ext p;simp only[S,z0,mem_union,mem_filter,mem_Ioc];constructor
   ·rintro ⟨⟨h1,h2⟩,hp⟩;by_cases h:p≤2200;left;exact ⟨⟨h1,h⟩,hp⟩;right;exact ⟨⟨by omega,h2⟩,hp⟩
   ·rintro (⟨⟨h1,h2⟩,hp⟩ | ⟨⟨h1,h2⟩,hp⟩) <;> exact ⟨⟨by omega,by omega⟩,hp⟩
  have dt:Disjoint (z0 13 2200) (z0 2200 y):=Qm.2 λ p h1 h2↦ by
   have a:=(mem_Ioc.1 (mem_filter.1 h1).1).2;have b:=(mem_Ioc.1 (mem_filter.1 h2).1).1;omega
  rw[k4,sum_union dt,Nat.cast_add,add_div];linarith
 let W_le2 (x u:R):R :=
  z4 S (λ r↦ (S.filter (λ p↦ p^2 ∣ r)).card≤2∧1≤ x*g r+u*nu r)
 have j7:∀ x1 x2 u1 u2,x1≤ x2→ u1≤ u2→ W_le2 x1 u1≤W_le2 x2 u2:=fun x1 x2 u1 u2 hx hu =>
  zI hS λ r _ ⟨hc,h1⟩↦ ⟨hc,by have:=yQ r;have:=yT r;nlinarith⟩
 have js:∀ x u,0≤W_le2 x u:=fun _ _=>zF hS _;have jr:∀ x u,W_le2 x u≤1:=fun _ _=>yS hS _;have j5:z4 S (λ r↦ 3≤(S.filter (λ p↦ p^2 ∣ r)).card) ≤
   (z2 ((zB ps13_2200+s2_0)*(zB ps13_2200+s2_0)*(zB ps13_2200+s2_0))
    (6*S_sc*S_sc):R)/sR:=by
  have h1:=tN hS;set s13:=zB ps13_2200+s2_0;have j3:0≤∑ p∈S,(1:R)/((p:R)^2):=ZC λ _ _↦ by positivity
  have xt:(∑ p∈S,(1:R)/((p:R)^2))^3≤((s13:R)/sR)^3 :=
   pow_le_pow_left₀ j3 hQ 3
  have hc:=z8 (a:=s13*s13*s13) (b:=6*S_sc*S_sc) (by positivity)
  have a5:((s13:R)/sR)^3/6=(((s13*s13*s13:ℕ):R)/((6*S_sc*S_sc:ℕ):R))/sR:=by
   push_cast;field_simp[h7.ne']
  have h2:((s13:R)/sR)^3/6 ≤
    (z2 (s13*s13*s13) (6*S_sc*S_sc):R)/sR:=by
   rw[a5];exact Qb hc h7.le
  linarith
 have hW:vM y≤ z4 S (λ r↦ 3≤(S.filter (λ p↦ p^2 ∣ r)).card) +
   ∑' s:ℕ,z5 (zA 13) s*W_le2 (nu s) (gU s):=by
  rw[u9 (by omega:13≤ y)]
  have ji:z4 S (λ r↦ 3≤(S.filter (λ p↦ p^2 ∣ r)).card) =
    ∑' s:ℕ,z5 (zA 13) s*z4 S (λ r↦ 3≤(S.filter (λ p↦ p^2 ∣ r)).card):=by
   rw[tsum_mul_right,xV _ dx,one_mul]
  rw[ji];have dg:=z9 dx
   (f:=fun s=>z4 S (λ r↦ 1≤ nu s*g r+gU s*nu r)) (C:=1)
   (λ _↦ zF hS _) (λ _↦ yS hS _)
  have bu:=(yM _ dx).mul_right (z4 S (λ r↦ 3≤(S.filter (λ p↦ p^2 ∣ r)).card));have po:=z9 dx (f:=fun s=>W_le2 (nu s) (gU s)) (C:=1)
   (λ _↦ js _ _) (λ _↦ jr _ _)
  rw[<-bu.tsum_add po];refine dg.tsum_le_tsum (λ s↦ ?_) (bu.add po);rw[<-mul_add];refine Qa ?_ (zE _ dx s);refine (zI hS λ r _ h1↦ ?_).trans (yU hS _ _)
  by_cases hc:3≤(S.filter (λ p↦ p^2 ∣ r)).card
  ·exact Or.inl hc
  ·exact Or.inr ⟨by omega,h1⟩
 have hE:=tT W_le2 j7 js jr;dsimp only at hE;unfold yX;dsimp only;generalize pg:wF true=bsPair at hE ⊢;set stUB:=bsPair.1;set hL:=bsPair.2
 let W0 (n u:ℕ):R:=z4 S (λ r↦ Squarefree r∧1≤((n:R)/dR)*g r)
 let W12 (n u:ℕ):R:=z4 S (λ r↦ (1≤(S.filter (λ p↦ p^2 ∣ r)).card ∧
  (S.filter (λ p↦ p^2 ∣ r)).card≤2)∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)
 have hZ:∀ n u:ℕ,W_le2 ((n:R)/dR) ((u:R)/dR)≤W0 n u+W12 n u:=by
  intro n u;refine (zI hS λ r hr ⟨hc,h1⟩↦ ?_).trans (yU hS _ _)
  by_cases h0:(S.filter (λ p↦ p^2 ∣ r)).card=0
  ·left
   have b3:Squarefree r:=by
    rw[Q6];intro p hp hd;rw[<-sq] at hd;have aa:p∈S:=hr.2 p hp (Zs (QY p (by norm_num)) hd)
    have jE:p∈S.filter (λ p↦ p^2 ∣ r):=mem_filter.2 ⟨aa,hd⟩
    have:=card_pos.2 ⟨p,jE⟩;omega
   have jD:=yO b3;rw[jD,mul_zero,add_zero] at h1;exact ⟨b3,h1⟩
  ·exact Or.inr ⟨⟨by omega,hc⟩,h1⟩
 have hD:(stUB.map (λ (n,u,pr)↦ ((pr:R)/sR)*W_le2 ((n:R)/dR) ((u:R)/dR))).sum ≤
   (stUB.map (λ (n,u,pr)↦ ((pr:R)/sR)*W0 n u)).sum +
   (stUB.map (λ (n,u,pr)↦ ((pr:R)/sR)*W12 n u)).sum:=by
  induction stUB with
  | nil=>simp
  | cons x rest ih =>
   rcases x with ⟨n,u,pr⟩;simp only[List.map_cons,List.sum_cons];have h1:=Qa (hZ n u) (by positivity:(0:R)≤(pr:R)/sR)
   linarith
 set addD:(ℕ × ℕ × z1)→ ℕ→ ℕ→ ℕ × ℕ × z1:=zU 12;have hI:y8 12 ubTree ubLast (hL,0,z1.zero 12)=(hL:R)/sR:=by
  unfold y8;have hz:∑ k∈range (2^12),((z1.get 12 (z1.zero 12) k:R)/sR)*((z1.get 12 ubTree k:R)/sR)=0 :=
   ZQ λ k _↦ by rw[z1.get_zero 12 k];simp
  rw[hz];simp
 have hA:=xZ hX (Qp 12) hh f4 d6 a9 stUB
  (λ (nu,_,_)↦ nu) (λ (_,_,pr)↦ pr) (λ (n,u,pr)↦ ((pr:R)/sR)*W0 n u)
  (λ ⟨n,u,pr⟩ _↦ Qa (by
   unfold zN W0;split_ifs;exact yS hS _;exact Qp _) (by positivity))
  (hL,0,z1.zero 12) (z1.zero_wf 12)
 dsimp only at hA;rw[hI] at hA;generalize tc:stUB.foldl (λ acc (nu,_,pr)↦ zU 12 acc nu pr) (hL,0,z1.zero 12)=acc0 at hA ⊢;have o6:=sN 500000 stUB;dsimp only at o6;generalize oo:wV 500000 stUB=spPair at o6 ⊢;set st1:=spPair.1;set h9:=spPair.2;have j8:∀ n u,0≤W12 n u∧W12 n u≤((zB ps13_2200+s2_0:ℕ):R)/sR:=by
  intro n u;refine ⟨zF hS _,?_⟩;have h1:W12 n u≤ z4 S (λ r↦ ∃ q∈S,q^2 ∣ r):=zI hS λ r _ ⟨⟨h1,_⟩,_⟩↦ by
   obtain ⟨q,hq⟩:=card_pos.1 (by omega:0<(S.filter (λ p↦ p^2 ∣ r)).card)
   exact ⟨q,(mem_filter.1 hq).1,(mem_filter.1 hq).2⟩
  have h2:=h1.trans (yK hS S (λ q r↦ q^2 ∣ r));have h3:∑ q∈S,z4 S (λ r↦ q^2 ∣ r)=∑ q∈S,(1:R)/((q:R)^2) :=
   Qs rfl λ q hq↦ vI hS hq 2
  rw[h3] at h2;exact h2.trans hQ
 have hv:=o6.2 W12 (((zB ps13_2200+s2_0:ℕ):R)/sR) j8;have hV:((h9:R)/sR)*(((zB ps13_2200+s2_0:ℕ):R)/sR) ≤
   (z2 (h9*(zB ps13_2200+s2_0)) S_sc:R)/sR:=by
  have hc:=z8 (a:=h9*(zB ps13_2200+s2_0)) j1;have a5:((h9:R)/sR)*(((zB ps13_2200+s2_0:ℕ):R)/sR) =
    (((h9*(zB ps13_2200+s2_0):ℕ):R)/sR)/sR:=by
   rw[Nat.cast_mul];ring
  rw[a5];exact Qb hc h7.le
 set h6:=ps13_2200.filter (·≤100);have hg:h6.toFinset=z0 13 100:=by
  ext p;simp only[h6,List.mem_toFinset,List.mem_filter,QF];rw[<-List.mem_toFinset,g8];simp only[z0,mem_filter,mem_Ioc];constructor
  ·rintro ⟨⟨⟨h1,h2⟩,hp⟩,h3⟩;exact ⟨⟨by omega,by omega⟩,hp⟩
  ·rintro ⟨⟨h1,h2⟩,hp⟩;exact ⟨⟨⟨by omega,by omega⟩,hp⟩,by omega⟩
 have hl:h6.Nodup:=dj.filter _
 let T17:Finset (E):=(z0 17 y).image (λ q2↦ ({17,q2}:E))
 let T19:Finset (E):=(z0 19 y).image (λ q2↦ ({19,q2}:E))
 let T23:Finset (E):=(z0 23 y).image (λ q2↦ ({23,q2}:E))
 let T29:Finset (E):=(z0 23 y).powersetCard 2
 have hH:∀ T ⊆ S,T.card=2→ T∈T17∨T∈T19∨T∈T23∨T∈T29:=by
  intro T m2 ci;obtain ⟨a,b,g5,rfl⟩:=card_eq_two.1 ci
  wlog a8:a< b generalizing a b
  ·have rn : b< a:=by omega
   have hw:({a,b}:E)={b,a}:=pair_comm a b;rw[hw];exact this b a g5.symm (by rwa [<-hw]) (card_pair g5.symm) rn
  have qj:a∈S:=m2 (by simp)
  have qh:b∈S:=m2 (by simp)
  have o2:=(mem_filter.1 qj).2;have dv:=(mem_filter.1 qh).2;have fy:=mem_Ioc.1 (mem_filter.1 qj).1;have eh:=mem_Ioc.1 (mem_filter.1 qh).1
  by_cases jq:a=17
  ·subst jq;left;exact mem_image.2 ⟨b,mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,eh.2⟩,dv⟩,rfl⟩
  ·by_cases jp:a=19
   ·subst jp;right;left;exact mem_image.2 ⟨b,mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,eh.2⟩,dv⟩,rfl⟩
   ·by_cases jo:a=23
    ·subst jo;right;right;left;exact mem_image.2 ⟨b,mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,eh.2⟩,dv⟩,rfl⟩
    ·right;right;right
     have j6:23< a:=q6 o2 fy.1 jq jp jo;refine mem_powersetCard.2 ⟨λ p hp↦ ?_,card_pair g5⟩;simp only[mem_insert,mem_singleton] at hp;rcases hp with rfl | rfl
     ·exact mem_filter.2 ⟨mem_Ioc.2 ⟨j6,fy.2⟩,o2⟩
     ·exact mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,eh.2⟩,dv⟩
 let P_c1a (q n u:ℕ):R :=
  z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧¬ q^3 ∣ r ∧
   1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) +
  if q≤31 then z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^3 ∣ r ∧
   1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) else 0
 let P_c1e3 (n u:ℕ):R :=
  ∑ q∈(z0 13 100).filter (·≥37),
   z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^3 ∣ r ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)
 let P_c1t (n u:ℕ):R :=
  ∑ q∈z0 100 y,
   z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^2 ∣ r ∧
    1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)
 let P_T (Tset:Finset (E)) (n u:ℕ):R :=
  z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)∈Tset ∧
   1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)
 have hB:∀ n u,W12 n u ≤
   (∑ q∈z0 13 100,P_c1a q n u)+P_c1e3 n u+P_c1t n u +
   P_T T17 n u+P_T T19 n u+P_T T23 n u+P_T T29 n u:=by
  intro n u;have ix:W12 n u ≤
    z4 S (λ r↦ (S.filter (λ p↦ p^2 ∣ r)).card=1∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) +
    z4 S (λ r↦ (S.filter (λ p↦ p^2 ∣ r)).card=2∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
   refine (zI hS λ r _ ⟨⟨h1,h2⟩,c6⟩↦ ?_).trans (yU hS _ _)
   by_cases p5:(S.filter (λ p↦ p^2 ∣ r)).card=1
   ·exact Or.inl ⟨p5,c6⟩
   ·exact Or.inr ⟨by omega,c6⟩
  have vs:z4 S (λ r↦ (S.filter (λ p↦ p^2 ∣ r)).card=1∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
    (∑ q∈z0 13 100,P_c1a q n u)+P_c1e3 n u+P_c1t n u:=by
   have ha:z4 S (λ r↦ (S.filter (λ p↦ p^2 ∣ r)).card=1∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
     z4 S (λ r↦ ∃ q∈S,S.filter (λ p↦ p^2 ∣ r)={q}∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) :=
    zI hS λ r _ ⟨p5,c6⟩↦ by
     obtain ⟨q,hq⟩:=card_eq_one.1 p5;have f7:q∈S:=(mem_filter.1 (by rw[hq];simp)).1
     exact ⟨q,f7,hq,c6⟩
   refine (ha.trans (yK hS S _)).trans ?_;have jw:S=z0 13 100 ∪ z0 100 y:=by
    ext p;simp only[S,z0,mem_union,mem_filter,mem_Ioc];constructor
    ·rintro ⟨⟨h1,h2⟩,hp⟩;by_cases h:p≤100;left;exact ⟨⟨h1,h⟩,hp⟩;right;exact ⟨⟨by omega,h2⟩,hp⟩
    ·rintro (⟨⟨h1,h2⟩,hp⟩ | ⟨⟨h1,h2⟩,hp⟩) <;> exact ⟨⟨by omega,by omega⟩,hp⟩
   have jx:Disjoint (z0 13 100) (z0 100 y):=Qm.2 λ p h1 h2↦ by
    have a:=(mem_Ioc.1 (mem_filter.1 h1).1).2;have b:=(mem_Ioc.1 (mem_filter.1 h2).1).1;omega
   have hK:=sum_union jx (f:=fun q=>z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q} ∧
     1≤((n:R)/dR)*g r+((u:R)/dR)*nu r))
   rw[<-jw] at hK;rw[hK];have om:∑ q∈z0 100 y,z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q} ∧
      1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)≤P_c1t n u :=
    QE         λ   q _↦ zI hS λ   r _ ⟨m4,c6⟩ ↦
     ⟨m4,(mem_filter.1 (show q∈S.filter (λ p↦ p^2 ∣ r) by rw[m4];simp)).2,c6⟩
   have xr:∑ q∈z0 13 100,z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q} ∧
      1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
     (∑ q∈z0 13 100,P_c1a q n u)+P_c1e3 n u:=by
    have wm:P_c1e3 n u=∑ q∈z0 13 100,if 37≤ q then
      z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^3 ∣ r ∧
       1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) else 0:=by
     dsimp only[P_c1e3];rw[ZD]
    rw[wm,<-sum_add_distrib];refine QE λ q hq↦ ?_;have c1:=(mem_filter.1 hq).2;have cv:=mem_Ioc.1 (mem_filter.1 hq).1;have yh:z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
      z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧¬ q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) +
      z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
     refine (zI hS λ r _ ⟨m4,c6⟩↦ ?_).trans (yU hS _ _)
     by_cases qe:q^3 ∣ r;exact Or.inr ⟨m4,qe,c6⟩;exact Or.inl ⟨m4,qe,c6⟩
    dsimp only[P_c1a]
    by_cases n4:q≤31
    ·rw[Qf n4,Qe (by omega)];linarith
    ·have jl:37≤ q:=by
      by_contra a8;push Not at a8
      interval_cases q <;> norm_num at c1
     rw[Qe n4,Qf jl];linarith
   linarith
  have vr:z4 S (λ r↦ (S.filter (λ p↦ p^2 ∣ r)).card=2∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
    P_T T17 n u+P_T T19 n u+P_T T23 n u+P_T T29 n u:=by
   let E17 (r:ℕ):=S.filter (λ p↦ p^2 ∣ r)∈T17∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r
   let E19 (r:ℕ):=S.filter (λ p↦ p^2 ∣ r)∈T19∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r
   let E23 (r:ℕ):=S.filter (λ p↦ p^2 ∣ r)∈T23∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r
   let E29 (r:ℕ):=S.filter (λ p↦ p^2 ∣ r)∈T29∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r
   have h1:z4 S (λ r↦ (S.filter (λ p↦ p^2 ∣ r)).card=2∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
     z4 S (λ r↦ (E17 r∨E19 r)∨(E23 r∨E29 r)):=by
    refine zI hS λ r _ ⟨ir,c6⟩↦ ?_;rcases hH _ (QM _ _) ir with h | h | h | h
    ·exact Or.inl (Or.inl ⟨h,c6⟩)
    ·exact Or.inl (Or.inr ⟨h,c6⟩)
    ·exact Or.inr (Or.inl ⟨h,c6⟩)
    ·exact Or.inr (Or.inr ⟨h,c6⟩)
   have h2:=yU hS (λ r↦ E17 r∨E19 r) (λ r↦ E23 r∨E29 r);have h3:=yU hS E17 E19;have h4:=yU hS E23 E29;dsimp only[P_T,E17,E19,E23,E29] at *;linarith
  linarith
 have jn:∀ (qs:List ℕ) (acc:ℕ × ℕ × z1),
   qs.Nodup→ (∀ q∈qs,q∈S)→ z1.wf 12 acc.2.2 →
   let res:=qs.foldl (λ acc q ↦
    st1.foldl (λ a (nu,sg,pr) ↦
     let nu2:=z2 (nu*(q*q+q+1)+sg*q) (q*q)
     let pe2:=z2 (pr*(q-1)) (q*q*q)
     let w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1)
     let a1:=addD a nu2 w2
     if q≤31 then
      let nu3:=z2 (nu*q+sg) (q-1)
      let pe3:=z2 pr (q*q*q)
      let w3:=if nu3≥D_sc then pe3 else z2 (pe3*q*q) (q*q-1)
      addD a1 nu3 w3
     else a1) acc) acc
   z1.wf 12 res.2.2 ∧
   y8 12 ubTree ubLast acc +
    ∑ q∈qs.toFinset,(st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_c1a q n u)).sum ≤
    y8 12 ubTree ubLast res:=by
  intro qs
  induction qs with
  | nil=>intro acc _ _ f9;simp[f9]
  | cons q rest ih =>
   intro acc f8 f7 f9;rw[Zf] at f8;have hR:q∈S:=f7 q (by simp)
   have c1:=hS  q hR;have jh:∀ (l:List (ℕ × ℕ × ℕ)) (a0:ℕ × ℕ × z1),z1.wf 12 a0.2.2 →
     let r1:=l.foldl (λ a (nu,sg,pr) ↦
      let nu2:=z2 (nu*(q*q+q+1)+sg*q) (q*q)
      let pe2:=z2 (pr*(q-1)) (q*q*q)
      let w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1)
      let a1:=addD a nu2 w2
      if q≤31 then
       let nu3:=z2 (nu*q+sg) (q-1)
       let pe3:=z2 pr (q*q*q)
       let w3:=if nu3≥D_sc then pe3 else z2 (pe3*q*q) (q*q-1)
       addD a1 nu3 w3
      else a1) a0
     z1.wf 12 r1.2.2 ∧
     y8 12 ubTree ubLast a0 +
      (l.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_c1a q n u)).sum ≤
      y8 12 ubTree ubLast r1:=by
    intro l
    induction l with
    | nil=>intro a0 gg;simp[gg]
    | cons x xs ih_l =>
     intro a0 gg;rcases x with ⟨n,u,pr⟩;simp only[QQ,List.map_cons,List.sum_cons];set nu2:=z2 (n*(q*q+q+1)+u*q) (q*q);set pe2:=z2 (pr*(q-1)) (q*q*q);set w2:=if nu2≥D_sc then pe2 else z2 (pe2*q*q) (q*q-1);have h1:=v2 hX (Qp 12) hh f4 d6 a9 a0 gg nu2 w2;dsimp only at h1;have db:=uQ hh hR (n:=n) (u:=u) (pr:=pr);dsimp only at db
     by_cases n4:q≤31
     ·rw[Qf     n4]
      set nu3:=z2 (n*q+u) (q-1);set pe3:=z2 pr (q*q*q);set w3:=if nu3≥D_sc then pe3 else z2 (pe3*q*q) (q*q-1);have h2:=v2 hX (Qp 12) hh f4 d6 a9 (addD a0 nu2 w2) h1.1 nu3 w3;dsimp only at h2;have da:=xW hh hR (k:=3) (c:=q) (by norm_num) c1.two_le (Qp q) (n:=n) (u:=u)
      dsimp only at da;have jC:((pr:R)/sR)*(1/(q:R)^3)≤(pe3:R)/sR:=by
       have hc:=z8 (a:=pr) (b:=q*q*q) (Qz (Qz c1.pos c1.pos) c1.pos);have a5:((pr:R)/sR)*(1/(q:R)^3)=((pr:R)/((q*q*q:ℕ):R))/sR:=by
        push_cast;field_simp[h7.ne',(show (q:R)≠0 by exact_mod_cast c1.ne_zero)]
       rw[a5];exact Qb hc h7.le
      have ti:((pr:R)/sR)*z4     S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^3 ∣ r ∧
         1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
        ((w3:R)/sR)*zN y nu3:=by
       have bf:(2:R)≤(q:R):=by exact_mod_cast c1.two_le
       have hJ:0≤ zN y nu3:=by
        unfold zN;split_ifs;exact Q4;exact zF hS _
       have hG:0≤(if nu3≥D_sc then (1:R) else ((q:R)^2/((q:R)^2-1))*zN y nu3):=by
        split_ifs;exact Q4;exact Qh (Ql (Z6 _) (by nlinarith)) hJ
       have ht:((pr:R)/sR)*z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^3 ∣ r ∧
          1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ≤
         ((pe3:R)/sR)*(if nu3≥D_sc then 1 else ((q:R)^2/((q:R)^2-1))*zN y nu3):=by
        calc ((pr:R)/sR)*z4 S _
            ≤ ((pr:R)/sR)*((1/(q:R)^3)*_):=Qa da (by positivity)
          _=(((pr:R)/sR)*(1/(q:R)^3))*_:=by ring
          _≤((pe3:R)/sR)*_:=Qc jC hG
       refine ht.trans ?_
       by_cases b4:nu3≥D_sc
       ·rw[Qf b4];dsimp only[w3];rw[Qf b4];unfold zN;rw[if_pos b4]
       ·rw[Qe b4];dsimp only[w3];rw[Qe b4]
        have hs:((pe3:R)/sR)*((q:R)^2/((q:R)^2-1)) ≤
          (z2 (pe3*q*q) (q*q-1):R)/sR:=by
         have hc:=z8 (a:=pe3*q*q) (b:=q*q-1) (Zh (by have:=c1.two_le;nlinarith))
         have a5:((pe3:R)/sR)*((q:R)^2/((q:R)^2-1)) =
           (((pe3*q*q:ℕ):R)/((q*q-1:ℕ):R))/sR:=by
          rw[Nat.cast_mul,Nat.cast_mul,Qj (by have:=c1.two_le;nlinarith:1≤ q*q),Nat.cast_mul]
          push_cast;have a6:(q:R)^2-1≠0:=by nlinarith
          field_simp[a6,h7.ne']
         rw[a5];exact Qb hc h7.le
        rw[<-mul_assoc];exact Qc hs hJ
      have b6:=ih_l (addD (addD a0 nu2 w2) nu3 w3) h2.1;have jk:((pr:R)/sR)*P_c1a q n u =
        ((pr:R)/sR)*z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧¬ q^3 ∣ r ∧
         1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) +
        ((pr:R)/sR)*z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧q^3 ∣ r ∧
         1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
       dsimp only[P_c1a];rw[Qf n4,mul_add]
      exact ⟨b6.1,by linarith [h1.2,h2.2,b6.2]⟩
     ·rw[Qe n4]
      have b6:=ih_l (addD a0 nu2 w2) h1.1;have jk:((pr:R)/sR)*P_c1a q n u =
        ((pr:R)/sR)*z4 S (λ r↦ S.filter (λ p↦ p^2 ∣ r)={q}∧¬ q^3 ∣ r ∧
         1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
       dsimp only[P_c1a];rw[Qe n4,add_zero]
      exact ⟨b6.1,by linarith [h1.2,b6.2]⟩
   have h1:=jh st1 acc f9;dsimp only at h1;set jy:=st1.foldl _ acc;have h2:=ih jy f8.2 (λ p hp↦ f7 p (by simp[hp])) h1.1
   simp only[QQ,List.toFinset_cons];rw[QB (by simp[f8.1])]
   exact ⟨h2.1,by linarith [h1.2,h2.2]⟩
 have h8:=jn h6 acc0
  hl (λ q hq↦ by
   have:q∈z0 13 100:=by rw[<-hg];exact List.mem_toFinset.2 hq
   simp only[S,z0,mem_filter,mem_Ioc] at this ⊢;exact ⟨⟨this.1.1,by omega⟩,this.2⟩)
  hA.1
 dsimp only at h8;rw[hg] at h8;generalize ta:h6.foldl _ acc0=acc1 at h8 ⊢;set hf:=w8 (h6.filter (·≥37));have jb:∑ q∈(z0 13 100).filter (·≥37),(1:R)/((q:R)^3)≤(hf:R)/sR:=by
  have jz:(h6.filter (·≥37)).toFinset=(z0 13 100).filter (·≥37):=by
   ext p;simp only[List.mem_toFinset,List.mem_filter,mem_filter,QF];rw[<-List.mem_toFinset,hg]
  have f8:=hl.filter (·≥37);have jB:∀ p∈h6.filter (·≥37),0< p:=fun p hp=>by
   have:=(List.mem_filter.1 hp).2;simp only[QF] at this;omega
  have h:=t9 f8 jB;rwa [jz] at h
 have hj:=xZ hX (Qp 12) hh f4 d6 a9 st1
  (λ (nu,sg,_)↦ z2 (nu*37+sg) 36)
  (λ (nu,sg,pr) ↦
   let nuU:=z2 (nu*37+sg) 36
   let pt:=z2 (pr*hf) S_sc
   if nuU≥D_sc then pt else z2 (pt*37*37) (37*37-1))
  (λ (n,u,pr)↦ ((pr:R)/sR)*P_c1e3 n u)
  (λ   ⟨n,u,pr⟩ _↦ by
   set nuU:=z2 (n*37+u) 36;set pt:=z2 (pr*hf) S_sc;have hk:0≤ zN y nuU:=by unfold zN;split_ifs;exact Q4;exact zF hS _
   have hG:0≤(if nuU≥D_sc then (1:R) else ((37:R)^2/((37:R)^2-1))*zN y nuU):=by
    split_ifs;exact Q4;exact Qh (by norm_num) hk
   have ja:P_c1e3 n u≤((hf:R)/sR) *
     (if nuU≥D_sc then 1 else ((37:R)^2/((37:R)^2-1))*zN y nuU):=by
    have h1:P_c1e3 n u≤∑ q∈(z0 13 100).filter (·≥37),(1/(q:R)^3) *
      (if nuU≥D_sc then 1 else ((37:R)^2/((37:R)^2-1))*zN y nuU) :=
     QE         λ   q hq↦ by
      have m9:=mem_filter.1 hq;have f7:q∈S:=by
       simp only[S,z0,mem_filter,mem_Ioc] at m9 ⊢;exact ⟨⟨m9.1.1.1,by omega⟩,m9.1.2⟩
      exact xW hh f7 (k:=3) (c:=37) (by norm_num) (by norm_num) m9.2
    rw[<-sum_mul] at h1;exact h1.trans (Qc jb hG)
   have m0:((pr:R)/sR)*((hf:R)/sR)≤(pt:R)/sR:=by
    have hc:=z8 (a:=pr*hf) j1;rw[show ((pr:R)/sR)*((hf:R)/sR)=(((pr*hf:ℕ):R)/sR)/sR by rw[Nat.cast_mul];ring]
    exact Qb hc h7.le
   have ht:((pr:R)/sR)*P_c1e3 n u ≤
     ((pt:R)/sR)*(if nuU≥D_sc then 1 else ((37:R)^2/((37:R)^2-1))*zN y nuU):=by
    calc ((pr:R)/sR)*P_c1e3 n u
        ≤ ((pr:R)/sR)*(((hf:R)/sR)*_):=Qa ja (by positivity)
      _=(((pr:R)/sR)*((hf:R)/sR))*_:=by ring
      _≤((pt:R)/sR)*_:=Qc m0 hG
   refine ht.trans ?_;dsimp only
   by_cases b4:nuU≥D_sc
   ·rw[Qf b4,Qf b4];unfold zN;rw[if_pos b4]
   ·rw[Qe b4,Qe b4,<-mul_assoc]
    have hs:((pt:R)/sR)*((37:R)^2/((37:R)^2-1)) ≤
      (z2 (pt*37*37) (37*37-1):R)/sR:=by
     have hc:=z8 (a:=pt*37*37) (b:=37*37-1) (by norm_num)
     rw[show ((pt:R)/sR)*((37:R)^2/((37:R)^2-1)) =
       (((pt*37*37:ℕ):R)/((37*37-1:ℕ):R))/sR by push_cast;field_simp[h7.ne'];ring]
     exact Qb hc h7.le
    exact Qc hs hk)
  acc1 h8.1
 dsimp only at hj;generalize qi:st1.foldl _ acc1=acc1e3 at hj ⊢;set h5:=zB (ps13_2200.filter (· > 100))+s2_0;have hP:∑ q∈z0 100 y,(1:R)/((q:R)^2)≤(h5:R)/sR :=
  hF 100 (by norm_num) (by norm_num)
 have ho:=xZ hX (Qp 12) hh f4 d6 a9 st1
  (λ (nu,sg,_)↦ z2 (nu*101+sg) 100)
  (λ (nu,sg,pr) ↦
   let nuU:=z2 (nu*101+sg) 100
   let pt:=z2 (pr*h5) S_sc
   if nuU≥D_sc then pt else z2 (pt*101*101) (101*101-1))
  (λ (n,u,pr)↦ ((pr:R)/sR)*P_c1t n u)
  (λ   ⟨n,u,pr⟩ _↦ by
   set nuU:=z2 (n*101+u) 100;set pt:=z2 (pr*h5) S_sc;have hk:0≤ zN y nuU:=by unfold zN;split_ifs;exact Q4;exact zF hS _
   have hG:0≤(if nuU≥D_sc then (1:R) else ((101:R)^2/((101:R)^2-1))*zN y nuU):=by
    split_ifs;exact Q4;exact Qh (by norm_num) hk
   have ja:P_c1t n u≤((h5:R)/sR) *
     (if nuU≥D_sc then 1 else ((101:R)^2/((101:R)^2-1))*zN y nuU):=by
    have h1:P_c1t n u≤∑ q∈z0 100 y,(1/(q:R)^2) *
      (if nuU≥D_sc then 1 else ((101:R)^2/((101:R)^2-1))*zN y nuU) :=
     QE         λ   q hq↦ by
      have cv:=mem_Ioc.1 (mem_filter.1 hq).1;have f7:q∈S:=mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,cv.2⟩,(mem_filter.1 hq).2⟩
      exact xW hh f7 (k:=2) (c:=101) (by norm_num) (by norm_num) (by omega)
    rw[<-sum_mul] at h1;exact h1.trans (Qc hP hG)
   have m0:((pr:R)/sR)*((h5:R)/sR)≤(pt:R)/sR:=by
    have hc:=z8 (a:=pr*h5) j1;rw[show ((pr:R)/sR)*((h5:R)/sR)=(((pr*h5:ℕ):R)/sR)/sR by rw[Nat.cast_mul];ring]
    exact Qb hc h7.le
   have ht:((pr:R)/sR)*P_c1t n u ≤
     ((pt:R)/sR)*(if nuU≥D_sc then 1 else ((101:R)^2/((101:R)^2-1))*zN y nuU):=by
    calc ((pr:R)/sR)*P_c1t n u
        ≤ ((pr:R)/sR)*(((h5:R)/sR)*_):=Qa ja (by positivity)
      _=(((pr:R)/sR)*((h5:R)/sR))*_:=by ring
      _≤((pt:R)/sR)*_:=Qc m0 hG
   refine ht.trans ?_;dsimp only
   by_cases b4:nuU≥D_sc
   ·rw[Qf b4,Qf b4];unfold zN;rw[if_pos b4]
   ·rw[Qe b4,Qe b4,<-mul_assoc]
    have hs:((pt:R)/sR)*((101:R)^2/((101:R)^2-1)) ≤
      (z2 (pt*101*101) (101*101-1):R)/sR:=by
     have hc:=z8 (a:=pt*101*101) (b:=101*101-1) (by norm_num)
     rw[show ((pt:R)/sR)*((101:R)^2/((101:R)^2-1)) =
       (((pt*101*101:ℕ):R)/((101*101-1:ℕ):R))/sR by push_cast;field_simp[h7.ne'];ring]
     exact Qb hc h7.le
    exact Qc hs hk)
  acc1e3 hj.1
 dsimp only at ho;generalize rx:st1.foldl _ acc1e3=acc1t at ho ⊢;set hi:=z2 (h9*(zB ps13_2200+s2_0)) S_sc;set hC:=z2 ((zB ps13_2200+s2_0)*(zB ps13_2200+s2_0)*(zB ps13_2200+s2_0)) (6*S_sc*S_sc);have hn:y8 12 ubTree ubLast (acc1t.1+hi+hC,acc1t.2.1,acc1t.2.2) =
   y8 12 ubTree ubLast acc1t+(hi:R)/sR+(hC:R)/sR:=by
  unfold y8;simp only[Nat.cast_add,add_div];ring
 have he:∀ (a1 a2:ℕ),a1∈S→ 2≤ a1→ 2≤ a2→ a1< a2→ a1≤2200 →
   (∀ q∈z0 a1 y,a2≤ q) →
   let Tset:=(z0 a1 y).image (λ q2↦ ({a1,q2}:E))
   (∀ T∈Tset,∃ q1 q2,T={q1,q2}∧q1∈S∧q2∈S∧q1≠q2∧a1≤ q1∧a2≤ q2) ∧
   ∑ T∈Tset,(∏ q∈T,(1:R)/((q:R)^2)) ≤
    (z2 (zB (ps13_2200.filter (· > a1))+s2_0) (a1*a1):R)/sR:=by
  intro a1 a2 nr cl n1 a8 nq d4;have hY:13≤ a1:=by have:=(mem_Ioc.1 (mem_filter.1 nr).1).1;omega
  refine ⟨λ T hT↦ ?_,?_⟩
  ·rcases mem_image.1 hT with ⟨q2,g3,rfl⟩
   have jA:=mem_Ioc.1 (mem_filter.1 g3).1;exact ⟨a1,q2,rfl,nr,mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,jA.2⟩,(mem_filter.1 g3).2⟩,
    by omega,Qp a1,d4 q2 g3⟩
  ·rw[sum_image (λ x hx y' bt a5↦ by
    have ag:=(mem_Ioc.1 (mem_filter.1 hx).1).1;have ey:=(mem_Ioc.1 (mem_filter.1 bt).1).1;have hm:x∈({a1,y'}:E):=by rw[<-a5];simp
    simp only[mem_insert,mem_singleton] at hm;omega)]
   have jj:∑ q2∈z0 a1 y,∏ q∈({a1,q2}:E),(1:R)/((q:R)^2) =
     (1/(a1:R)^2)*∑ q2∈z0 a1 y,(1:R)/((q2:R)^2):=by
    rw[Z8];refine Qs rfl λ q2 g3↦ ?_;have a6:a1≠q2:=by have:=(mem_Ioc.1 (mem_filter.1 g3).1).1;omega
    rw[prod_pair a6]
   rw[jj];have h1:=Qa (hF a1 hY nq) (by positivity:(0:R)≤1/(a1:R)^2)
   have hc:=z8 (a:=zB (ps13_2200.filter (· > a1))+s2_0) (b:=a1*a1) (by positivity)
   have a5:(1/(a1:R)^2)*(((zB (ps13_2200.filter (· > a1))+s2_0:ℕ):R)/sR) =
     (((zB (ps13_2200.filter (· > a1))+s2_0:ℕ):R)/((a1*a1:ℕ):R))/sR:=by
    push_cast;field_simp[h7.ne',(show (a1:R)≠0 by positivity)]
   rw[a5] at h1;exact h1.trans (Qb hc h7.le)
 have jJ:17∈S:=mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,by omega⟩,by decide⟩
 have jI:19∈S:=mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,by omega⟩,by decide⟩
 have jH:23∈S:=mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,by omega⟩,by decide⟩
 have jv:=he 17 19 jJ (by norm_num) (by norm_num) (by norm_num) (by norm_num) (λ q hq↦ by
  have c1:=(mem_filter.1 hq).2;have h1:=(mem_Ioc.1 (mem_filter.1 hq).1).1;by_contra a8;push Not at a8;interval_cases q <;> norm_num at c1)
 have ju:=he 19 23 jI (by norm_num) (by norm_num) (by norm_num) (by norm_num) (λ q hq↦ by
  have c1:=(mem_filter.1 hq).2;have h1:=(mem_Ioc.1 (mem_filter.1 hq).1).1;by_contra a8;push Not at a8;interval_cases q <;> norm_num at c1)
 have jt:=he 23 29 jH (by norm_num) (by norm_num) (by norm_num) (by norm_num) (λ q hq↦ by
  have c1:=(mem_filter.1 hq).2;have h1:=(mem_Ioc.1 (mem_filter.1 hq).1).1;by_contra a8;push Not at a8;interval_cases q <;> norm_num at c1)
 have j0:∀ T∈T29,∃ q1 q2,T={q1,q2}∧q1∈S∧q2∈S∧q1≠q2∧29≤ q1∧31≤ q2:=by
  intro T hT;rcases mem_powersetCard.1 hT with ⟨aj,ci⟩;obtain ⟨a,b,g5,rfl⟩:=card_eq_two.1 ci;have jm:∀ a b:ℕ,a< b→ ({a,b}:E) ⊆ z0 23 y →
    ∃ q1 q2,({a,b}:E)={q1,q2}∧q1∈S∧q2∈S∧q1≠q2∧29≤ q1∧31≤ q2:=by
   intro a b a8 aj;have ha:a∈z0 23 y:=aj (by simp)
   have hb:b∈z0 23 y:=aj (by simp)
   have o2:=(mem_filter.1 ha).2;have fy:=mem_Ioc.1 (mem_filter.1 ha).1;have dv:=(mem_filter.1 hb).2;have eh:=mem_Ioc.1 (mem_filter.1 hb).1;have cl:=fy.1;have jG:29≤ a:=by by_contra h;push Not at h;interval_cases a <;> norm_num at o2
   have xy:29< b:=by omega
   have jF:31≤ b:=by by_contra h;push Not at h;interval_cases b <;> norm_num at dv
   exact ⟨a,b,rfl,mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,fy.2⟩,o2⟩,
    mem_filter.2 ⟨mem_Ioc.2 ⟨by omega,eh.2⟩,dv⟩,by omega,jG,jF⟩
  rcases lt_or_gt_of_ne g5 with a8 | k6
  ·exact jm a b a8 aj
  ·have hw:({a,b}:E)={b,a}:=pair_comm a b
   rw[hw];exact jm b a k6 (by rwa [<-hw])
 have j9:∑ T∈T29,(∏ q∈T,(1:R)/((q:R)^2)) ≤
   (z2 ((zB (ps13_2200.filter (· > 23))+s2_0)*(zB (ps13_2200.filter (· > 23))+s2_0))
    (2*S_sc):R)/sR:=by
  set s23:=zB (ps13_2200.filter (· > 23))+s2_0;have h2:=wQ (S:=z0 23 y) (f:=fun p=>(1:R)/((p:R)^2)) (λ _ _↦ by positivity)
  have j4:=hF 23 (by norm_num) (by norm_num)
  have b3:=pow_le_pow_left₀ (ZC λ _ _↦ by positivity) j4 2
  have hc:=z8 (a:=s23*s23) (b:=2*S_sc) (by positivity)
  have a5:((s23:R)/sR)^2/2=(((s23*s23:ℕ):R)/((2*S_sc:ℕ):R))/sR:=by
   push_cast;field_simp[h7.ne']
  have h3:((s23:R)/sR)^2/2≤(z2 (s23*s23) (2*S_sc):R)/sR:=by
   rw[a5];exact Qb hc h7.le
  dsimp only[T29];linarith
 set j2:ℕ × ℕ × z1:=(acc1t.1+hi+hC,acc1t.2.1,acc1t.2.2);have jg:=v1 hh (by norm_num) (by norm_num) f4 d6 a9 T17 jv.1 jv.2 st1 j2 ho.1
 generalize ui:xH st1 j2 17 19 (z2 (zB (ps13_2200.filter (· > 17))+s2_0) (17*17))=acc2_1 at jg ⊢;have jf:=v1 hh (by norm_num) (by norm_num) f4 d6 a9 T19 ju.1 ju.2 st1 acc2_1 jg.1
 generalize uh:xH st1 acc2_1 19 23 (z2 (zB (ps13_2200.filter (· > 19))+s2_0) (19*19))=acc2_2 at jf ⊢;have je:=v1 hh (by norm_num) (by norm_num) f4 d6 a9 T23 jt.1 jt.2 st1 acc2_2 jf.1
 generalize ug:xH st1 acc2_2 23 29 (z2 (zB (ps13_2200.filter (· > 23))+s2_0) (23*23))=acc2_3 at je ⊢;have jd:=v1 hh (by norm_num) (by norm_num) f4 d6 a9 T29 j0 j9 st1 acc2_3 je.1
 generalize uf:xH st1 acc2_3 29 31 (z2 ((zB (ps13_2200.filter (· > 23))+s2_0)*(zB (ps13_2200.filter (· > 23))+s2_0)) (2*S_sc))=acc2_4 at jd ⊢;have hO:(st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*W12 n u)).sum ≤
   (∑ q∈z0 13 100,(st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_c1a q n u)).sum) +
   (st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_c1e3 n u)).sum +
   (st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_c1t n u)).sum +
   (st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_T T17 n u)).sum +
   (st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_T T19 n u)).sum +
   (st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_T T23 n u)).sum +
   (st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*P_T T29 n u)).sum:=by
  induction st1 with
  | nil=>simp
  | cons x xs ih =>
   rcases x with ⟨n,u,pr⟩;simp only[List.map_cons,List.sum_cons,sum_add_distrib];have h1:=Qa (hB n u) (by positivity:(0:R)≤(pr:R)/sR)
   rw[mul_add,mul_add,mul_add,mul_add,mul_add,mul_add,Z8] at h1;linarith
 exact ⟨jd.1,by
  linarith [hW,j5,hE,hD,hA.2,hv,hV,
   h8.2,hj.2,ho.2,hn,jg.2,jf.2,je.2,jd.2,hO]⟩
lemma vD (d y:ℕ) (hd:2460<2^d) (ubLast:ℕ) (ubTab:List ℕ)
  (gu:∀   k:ℕ,k≤2460 →
   z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
    (ubTab.getD k ubLast:R)/sR) :
  z1.wf d (z1.ofList d ubLast ubTab) ∧
  ∀ k:ℕ,k≤2460 →
   z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
    (z1.get d (z1.ofList d ubLast ubTab) k:R)/sR :=
 ⟨z1.ofList_wf d ubLast ubTab,λ k hk↦ by
  rw[z1.get_ofList d ubLast ubTab (by omega)];exact gu k hk⟩
lemma vQ {dLB dUB q pref:ℕ} (cf:dLB≤12) (ay:dUB≤12)
  {st:ℕ × z1 × z1 × ℕ × ℕ} (hP:z1.wf dLB st.2.1) (hN:z1.wf dUB st.2.2.1) (pe vn:ℕ) :
  z1.wf dLB (xE dLB dUB q pref st pe vn).2.1∧z1.wf dUB (xE dLB dUB q pref st pe vn).2.2.1:=by
 unfold xE;rcases st with ⟨g,pTr,nTr,nl,nt⟩;dsimp only at hP hN ⊢;split_ifs <;> refine ⟨?_,?_⟩ <;> first | exact hP | exact hN | exact z1.add_wf cf hP _ _ | exact z1.add_wf ay hN _ _
lemma tI (st1:List (ℕ × ℕ × ℕ)) (acc:ℕ × z1 × z1 × ℕ × ℕ × ℕ) (q:ℕ)
  (hP:z1.wf 10 acc.2.1) (hN:z1.wf 12 acc.2.2.1) :
  z1.wf 10 (yE st1 acc q).2.1∧z1.wf 12 (yE st1 acc q).2.2.1:=by
 unfold yE;rcases acc with ⟨g1,tp,tn,nlo,ntl,pref⟩;dsimp only at hP hN ⊢;have ef:∀ (l:List (ℕ × ℕ × ℕ)) (s:ℕ × z1 × z1 × ℕ × ℕ),
   z1.wf 10 s.2.1→ z1.wf 12 s.2.2.1 →
   z1.wf 10 (l.foldl (λ st (nu,sg,pr) ↦
    let s1:=xE 10 12 q pref st (pr*(q-1)/(q*q*q)) ((nu*(q*q+q+1)+sg*q)/(q*q))
    if q≤31 then xE 10 12 q pref s1 (pr/q^3) ((nu*(q^3+q^2+q+1)+sg*(q*q+q))/q^3)
    else s1) s).2.1 ∧
   z1.wf 12 (l.foldl (λ st (nu,sg,pr) ↦
    let s1:=xE 10 12 q pref st (pr*(q-1)/(q*q*q)) ((nu*(q*q+q+1)+sg*q)/(q*q))
    if q≤31 then xE 10 12 q pref s1 (pr/q^3) ((nu*(q^3+q^2+q+1)+sg*(q*q+q))/q^3)
    else s1) s).2.2.1:=by
  intro l;induction l with
  | nil=>intro s hp hn;exact ⟨hp,hn⟩
  | cons x xs ih =>
   intro s hp hn;rcases x with ⟨nu,sg,pr⟩;refine ih _ ?_ ?_
   ·have h1:=vQ (q:=q) (pref:=pref) (by omega) (Qp 12) hp hn (pr*(q-1)/(q*q*q)) ((nu*(q*q+q+1)+sg*q)/(q*q))
    split_ifs;exact (vQ (q:=q) (pref:=pref) (by omega) (Qp 12) h1.1 h1.2 _ _).1;exact h1.1
   ·have h1:=vQ (q:=q) (pref:=pref) (by omega) (Qp 12) hp hn (pr*(q-1)/(q*q*q)) ((nu*(q*q+q+1)+sg*q)/(q*q))
    split_ifs;exact (vQ (q:=q) (pref:=pref) (by omega) (Qp 12) h1.1 h1.2 _ _).2;exact h1.2
 exact ef st1 (g1,tp,tn,nlo,ntl) hP hN
lemma tJ (ps13_100:List ℕ) (res:ℕ × ℕ × ℕ × z1 × z1 × ℕ × ℕ)
  (gj:yY ps13_100=res) :
  z1.wf 10 res.2.2.2.1∧z1.wf 12 res.2.2.2.2.1:=by
 subst gj;unfold yY;dsimp only;generalize wF false=bs;generalize wV 100000 bs.1=sp;have h0:∀ (l:List (ℕ × ℕ × ℕ)) (a:ℕ × ℕ × z1),z1.wf 10 a.2.2 →
   z1.wf 10 (l.foldl (λ (a31,a127,tr) (nu,_,pr) ↦
    if nu<81000000 then (a31,a127,tr)
    else
     let kh:=tZ nu 4000
     let tr':=if kh≤820 then z1.add 10 tr kh pr else tr
     let a31':=if nu == 31*D_sc/32 then a31+pr else a31
     let a127':=if nu == 127*D_sc/128 then a127+pr else a127
     (a31',a127',tr')) a).2.2:=by
  intro l;induction l with
  | nil=>intro a ha;exact ha
  | cons x xs ih =>
   intro ⟨a31,a127,tr⟩ ha;rcases x with ⟨nu,sg,pr⟩;refine ih _ ?_;dsimp only;split_ifs <;> first | exact ha | exact z1.add_wf (by omega) ha _ _
 have h2:=h0 bs.1 (0,0,z1.zero 10) (z1.zero_wf 10);have h1:∀ (qs:List ℕ) (st:ℕ × z1 × z1 × ℕ × ℕ × ℕ),
   z1.wf 10 st.2.1→ z1.wf 12 st.2.2.1 →
   z1.wf 10 (qs.foldl (yE sp.1) st).2.1 ∧
   z1.wf 12 (qs.foldl (yE sp.1) st).2.2.1:=by
  intro qs;induction qs with
  | nil=>intro st hp hn;exact ⟨hp,hn⟩
  | cons q rest ih =>
   intro st hp hn;have hs:=tI sp.1 st q hp hn;exact ih _ hs.1 hs.2
 exact h1 ps13_100 _ h2 (z1.zero_wf 12)
lemma rR {y:ℕ}
  (ubTab:List ℕ) (ubTree:z1) (demUB:ℕ × ℕ × z1)
  (lbPair:ℕ × ℕ × ℕ × z1 × z1 × ℕ × ℕ)
  (kf:z1.wf 12 demUB.2.2) (kg:vM y≤ y8 12 ubTree ubTab.getLast! demUB)
  (ff:z1.wf 12 lbPair.2.2.2.2.1) (ai:z1.wf 12 ubTree) :
  vM y≤(sX ubTab demUB (z1.zipDotCeil2 demUB.2.2 lbPair.2.2.2.2.1 ubTree 0 0):R)/sR:=by
 have h0:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h1:0<S_sc:=by unfold S_sc;norm_num
 unfold sX;have h2:=(z1.zipDotCeil2_spec 12 demUB.2.2 lbPair.2.2.2.2.1 ubTree kf ff ai 0 0).1;have im:((demUB.2.1:R)/sR)*((ubTab.getLast! : R)/sR) ≤
   (z2 (demUB.2.1*ubTab.getLast!) S_sc:R)/sR:=by
  have hc:=z8 (a:=demUB.2.1*ubTab.getLast!) h1;rw[show ((demUB.2.1:R)/sR)*((ubTab.getLast! : R)/sR) =
    (((demUB.2.1*ubTab.getLast! : ℕ):R)/sR)/sR by rw[Nat.cast_mul];ring]
  exact Qb hc h0.le
 unfold y8 at kg;simp only[Nat.cast_add,add_div,Nat.cast_zero,zero_div,zero_add] at h2 ⊢;linarith
lemma evalAllFast_ub_sound:d_lim≤(evalAllFast.2:R)/sR:=by
 have h9:∀ y:ℕ,16000≤ y→ vM y≤(evalAllFast.2:R)/sR:=by
  intro y hy;have bj:=xO y;have h2:=vG y;have hc:(zL 13 2200).Pairwise (· < ·):=v5;have h6:(zL 13 2200).toFinset=z0 13 2200:=v4 (by omega) (by omega)
  have hl:=wP (lo:=13) (hi:=2200) (by omega) (by omega)
  have h8:(zL 13 2200).Nodup:=hc.imp (λ h↦ ne_of_lt h);have hg:(zL 13 2200).reverse.Nodup:=Xo.2 h8;have he:(zL 13 2200).reverse.Pairwise (· > ·):=Xe.2 hc;have hf:∀ p∈(zL 13 2200).reverse,p.Prime∧13< p∧p≤2200:=fun p hp=>by
   have hm:=(hl.2 p).1 (Xu.1 hp);exact ⟨hm.1,hm.2.1,hm.2.2⟩
  have h7:=tA hg he hf;have ha:(zL 13 2200).reverse.toFinset=z0 13 2200:=by
   rw[List.toFinset_reverse,h6]
  dsimp only at bj h2 h7;rw[ha] at h7;unfold evalAllFast;dsimp only;generalize pd:y3=cp at bj h2 ⊢;generalize op:xU cp 1 v8 []=qtAll at h2 ⊢;generalize os:zL 13 2200=ps13_2200 at h8 h6 h7 ⊢;generalize ma:ps13_2200.reverse.foldl
   (λ (r,o) p↦ yC (xF p 12000) (p*(p-1)) (p-1) (p*p) (xB p 12000) r o)
   ([S_sc],(0:ℕ))=rHiPair at h7 ⊢
  have h5:(qtAll.take 35).length=35:=by simp[h2.1]
  have hb:∀ d∈Icc (1:ℕ) 35,
    z4 (z0 2200 y) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
     ((qtAll.take 35)[d-1]! : R)/qR:=by
   intro d hd;simp only[mem_Icc] at hd;have a5:(qtAll.take 35)[d-1]! = qtAll[d-1]!:=by
    simp only[List.getElem!_eq_getElem?_getD,List.getElem?_take_of_lt (by omega:d-1<35)]
   rw[a5];exact h2.2 d (mem_Icc.2 ⟨hd.1,by omega⟩)
  have hk:z4 (z0 2200 y) (λ r↦ Squarefree r∧exp ((36:R)/12000)≤ g r) ≤
    (qtAll.getLast! : R)/qR:=by
   rw[wW!_eq (by omega),h2.1]
   exact h2.2 36 (by simp)
  have h0:=uJ (by omega:2200≤ y) h7.1 h7.2.1 h7.2.2 h5 hb hk
  dsimp only at h0;generalize gh:x7 rHiPair.1 rHiPair.2 (qtAll.take 35) qtAll.getLast! = ubTab at h0 ⊢;have h4:=vD 12 y (by norm_num) ubTab.getLast! ubTab h0.2.1
  generalize fc:z1.ofList 12 ubTab.getLast! ubTab=ubTree at h4 ⊢;have h3:z4 (z0 13 y) (λ r↦ Squarefree r∧exp ((2460:R)/12000)≤ g r) ≤
    (ubTab.getLast! : R)/sR:=by
   have h1:=h0.2.1 2460 (Qp 2460)
   by_cases a8:2460< ubTab.length
   ·have a5:ubTab.length=2461:=by omega
    have dq:ubTab.getD 2460 ubTab.getLast! = ubTab.getLast!:=by
     rw[wW!_eq (by omega),a5]
     simp only[List.getD_eq_getElem?_getD,List.getElem!_eq_getElem?_getD,
      List.getElem?_eq_getElem (by omega:2460< ubTab.length)];rfl
    rwa [dq] at h1
   ·have dq:ubTab.getD 2460 ubTab.getLast! = ubTab.getLast!:=by
     rw[List.getD_eq_getElem?_getD,List.getElem?_eq_none (by omega)];rfl
    rwa [dq] at h1
  have hh:=uK hy bj.1 h8 h6 h4.2 h0.2.2 h3;dsimp only at hh;generalize fu:yX cp.1 ps13_2200=demUB at hh ⊢;generalize pa:yY ((ps13_2200.filter (·≤800)).filter (·≤100))=lbPair;have hj:=(tJ _ lbPair pa).2;exact rR ubTab ubTree demUB lbPair hh.1 hh.2 hj h4.1
 unfold d_lim;refine ciSup_le λ y↦ ?_;exact (qG (Q5 y 16000)).trans (h9 (max y 16000) (Q0 y 16000))
lemma tO {d:ℕ} (hd:1≤ d):y7 d ⊆ y7 1:=by
 intro q hq;simp only[y7,mem_filter] at hq ⊢;refine ⟨hq.1,?_⟩;have c0:1*(2*q*q)≤ d*(2*q*q):=Nat.mul_le_mul_right _ hd;omega
lemma tF {mp nu:ℕ}
  (ch:(mp=31∧nu=31*D_sc/32)∨(mp=127∧nu=127*D_sc/128)) :
  (∀ r,zK mp r→ yB r) ∧
  (∀ r,z3 (z0 13 4000) r→ zK mp r→ 1≤((nu:R)/dR)*g r) ∧
  (∀ r,zK mp r→ ¬ xX (tZ nu 4000) r):=by
 have h3:mp∈z0 13 800:=by rcases ch with ⟨rfl,_⟩ | ⟨rfl,_⟩ <;> decide
 have h0:mp.Prime:=(mem_filter.1 h3).2;have sn:x5 mp 4000< tZ nu 4000:=by
  rcases ch with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> decide
 refine ⟨?_,?_,?_⟩
 ·intro r ⟨⟨_,hnd2⟩,d4,_⟩ q d5 hd
  by_cases k9:q=mp
  ·subst k9;exact hnd2 hd
  ·have h6:q∈(z0 13 800).erase mp:=by
    simp only[z0,mem_erase,mem_filter,mem_Ioc] at d5 ⊢;exact ⟨k9,⟨d5.1.1,by omega⟩,d5.2⟩
   exact d4 q h6 (Zs (QY q (by norm_num)) hd)
 ·intro r hr ⟨⟨co,_⟩,_,_⟩
  have hc:1≤ r.factorization mp:=(h0.dvd_iff_one_le_factorization hr.1.ne').1 co;have h8:1+1/(mp:R)≤ g r:=by
   have h1:=xY h0 hc;set S:=z0 13 4000;have hS:∀ p∈S,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have hS' : ∀ p∈S.erase mp,p.Prime:=fun p hp=>hS p (Qr hp);have h5:r=mp^(r.factorization mp)*zH (S.erase mp) r:=by
    have ha:=Q3 h0.pos (r.factorization mp);have hb:=zC hS' r;apply Qi hr.1.ne' (Qz ha hb).ne';intro p;rw[Qn ha.ne' hb.ne',Finsupp.add_apply,Nat.factorization_pow,Finsupp.smul_apply,
     smul_eq_mul,h0.factorization,Finsupp.single_apply,z6 hS']
    by_cases hp:mp=p
    ·subst hp;simp
    ·simp only[hp,ite_false,mul_zero,zero_add,mem_erase,ne_eq,Ne.symm hp,not_false_eq_true,true_and]
     by_cases aa:p∈S
     ·simp[aa]
     ·simp only[aa,ite_false];by_contra a6
      have c4:p∈r.primeFactors:=by rw[<-Qd];exact Qg.2 a6
      exact aa (hr.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4))
   have he:Nat.Coprime (mp^(r.factorization mp)) (zH (S.erase mp) r) :=
    Qk                   _ (h0.coprime_iff_not_dvd.2 λ   hd↦ by
     have h7:=(h0.dvd_iff_one_le_factorization (zC hS' r).ne').1 hd;rw[z6 hS'] at h7;simp at h7)
   have h2:g (mp^(r.factorization mp))≤ g r:=by
    conv_rhs=>rw[h5]
    rw[v6 he];exact ZX (yQ _) (w0 (zC hS' r))
   exact h1.trans h2
  have h9:=Qa h8 (by positivity:(0:R)≤(nu:R)/dR)
  have h1:(1:R)≤((nu:R)/dR)*(1+1/(mp:R)):=by
   rcases ch with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩ <;> (unfold dR D_sc;norm_num)
  exact h1.trans h9
 ·intro r ⟨⟨co,_⟩,d4,hno1⟩ ⟨_,c3⟩
  have h4:zS (z0 13 800) r=x5 mp 4000:=by
   unfold zS;rw[sum_eq_single mp]
   ·rw[Qf co]
   ·intro p hp a6
    rw[Qe (d4 p (mem_erase.2 ⟨a6,hp⟩))]
   ·intro i5;exact False.elim (i5 h3)
  rcases c3 with b4 | ⟨d,ni,_,_,q,de,oq⟩
  ·rw[h4] at b4;omega
  ·have ab:1≤ d:=by simp only[mem_insert,mem_singleton] at ni;omega
   exact hno1 q (tO ab de) oq
noncomputable def x0 (dLB dUB:ℕ) (lbTree ubTree:z1) (ubLast s2_tail:ℕ)
  (st:ℕ × z1 × z1 × ℕ × ℕ):R :=
 (st.1:R)/sR +
  (∑ k∈range (2^dLB),((z1.get dLB st.2.1 k:R)/sR)*((z1.get dLB lbTree k:R)/sR)) -
  (((st.2.2.2.1:R)/sR)*((ubLast:R)/sR) +
   (∑ k∈range (2^dUB),((z1.get dUB st.2.2.1 k:R)/sR)*((z1.get dUB ubTree k:R)/sR)) +
   ((st.2.2.2.2:R)/sR)*((s2_tail:R)/sR))
lemma s8 {T:E} (hT:∀ p∈T,p.Prime) :
  z4 T (λ s↦ ∀ p∈T,¬ p^2 ∣ s)=∏ p∈T,(1-1/((p:R)^2)):=by
 revert hT
 induction T using Finset.induction_on with
 | empty =>
  intro hT;rw[prod_empty];exact (zM hT (λ _ _↦ by simp)).trans (xQ hT)
 | @insert a t ha ih =>
  intro hT;have o2:=hT a (Qy a t);have cu:∀ p∈t,p.Prime:=fun p hp=>hT p (Qu hp);have qv : insert a t={a} ∪ t:=by ext x;simp
  have cg : Disjoint ({a}:E) t:=Qv.2 ha
  conv_lhs=>rw[qv]
  rw[zQ (λ p hp↦ by rw[mem_singleton.1 hp];exact o2) cu cg
   (P1:=fun s1=>¬ a^2 ∣ s1) (P2:=fun s2=>∀ p∈t,¬ p^2 ∣ s2)]
  ·have h3:z4 {a} (λ s1↦ ¬ a^2 ∣ s1)=1-1/((a:R)^2):=by
    have h1:=rK (λ p hp↦ by rw[mem_singleton.1 hp];exact o2) (λ s1↦ a^2 ∣ s1)
    rw[y9 o2 2] at h1;linarith
   rw[h3,ih cu,Q9 ha]
  ·intro s1 s2 b8 b7
   have h2:Nat.Coprime (a^2) s2:=Qk 2
    (o2.coprime_iff_not_dvd.2 λ hd↦ ha (b7.2 a o2 hd))
   constructor
   ·intro d4
    refine ⟨λ hd↦ d4 a (Qy a t) (Qw hd s2),λ p hp hd ↦
     d4 p (Qu hp) (QK hd s1)⟩
   ·rintro ⟨uo,hnt⟩ p hp hd
    rcases mem_insert.1 hp with rfl | m0
    ·exact uo (h2.dvd_of_dvd_mul_right hd)
    ·have fj:p≠a:=fun a5=>ha (a5 ▸ m0)
     have h0:Nat.Coprime (p^2) s1:=Qk 2
      ((cu p m0).coprime_iff_not_dvd.2 λ cg↦ fj (mem_singleton.1 (b8.2 p (cu p m0) cg)))
     exact hnt p m0 (h0.dvd_of_dvd_mul_left hd)
lemma t3 {dLB dUB q pref:ℕ} (zf:820<2^dLB) (ze:2460<2^dUB)
  (cf:dLB≤12) (ay:dUB≤12)
  (d5:q∈z0 13 100)
  (ow:(pref:R)/sR≤∏ p∈z0 13 (q-1),(1-1/((p:R)^2)))
  {lbTree ubTree:z1} {ubLast s2_tail:ℕ}
  (bz:∀ k:ℕ,k≤820→ (z1.get dLB lbTree k:R)/sR≤ z4 (z0 13 4000) (xX k))
  (ca:∀ k r,z3 (z0 13 4000) r→ xX k r→ exp ((k:R)/4000)≤ g r)
  (f4:∀ k:ℕ,k≤2460→ z4 (z0 13 4000) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
   (z1.get dUB ubTree k:R)/sR)
  (a9:z4 (z0 13 4000) (λ r↦ Squarefree r∧exp ((2460:R)/12000)≤ g r)≤(ubLast:R)/sR)
  (al:∑ p∈z0 100 4000,(1:R)/((p:R)^2)≤(s2_tail:R)/sR)
  (st:ℕ × z1 × z1 × ℕ × ℕ) (af:z1.wf dLB st.2.1) (n5:z1.wf dUB st.2.2.1)
  (pe vn:ℕ) :
  let st':=xE dLB dUB q pref st pe vn
  z1.wf dLB st'.2.1∧z1.wf dUB st'.2.2.1 ∧
  x0 dLB dUB lbTree ubTree ubLast s2_tail st' - x0 dLB dUB lbTree ubTree ubLast s2_tail st ≤
   ((pe:R)/sR) *
    z4 ((z0 13 4000).erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s) ∧
     1≤((vn:R)/dR)*g s):=by
 have h4:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h2:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 set S4:=z0 13 4000;have f6:∀ p∈S4,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have cv:=mem_Ioc.1 (mem_filter.1 d5).1;have c1:q.Prime:=(mem_filter.1 d5).2;have yk:q∈S4:=mem_filter.2 ⟨mem_Ioc.2 ⟨cv.1,by omega⟩,c1⟩
 have g7 : ∀ p∈S4.erase q,p.Prime:=fun p hp=>f6 p (Qr hp);have bf:(2:R)≤(q:R):=by exact_mod_cast c1.two_le
 have c7:(0:R)<(q:R):=by linarith
 have e9:(0:R)<(q:R)-1:=by linarith
 have hu:(0:R)<(q:R)^2-1:=by nlinarith
 rcases st with ⟨g1,pTr,nTr,nl,nt⟩;dsimp only at af n5 ⊢;unfold xE;dsimp only
 by_cases b4:vn≥D_sc
 ·rw[Qf b4]
  refine ⟨af,n5,?_⟩;have hx:x0 dLB dUB lbTree ubTree ubLast s2_tail (g1+pe*pref/S_sc,pTr,nTr,nl,nt) -
    x0 dLB dUB lbTree ubTree ubLast s2_tail (g1,pTr,nTr,nl,nt) =
    ((pe*pref/S_sc:ℕ):R)/sR:=by
   unfold x0;simp only[Nat.cast_add,add_div];ring
  rw[hx];have hw:=Qb (zJ (pe*pref) S_sc) h4.le;have hi:(((pe*pref:ℕ):R)/sR)/sR=((pe:R)/sR)*((pref:R)/sR):=by
   rw[Nat.cast_mul];ring
  rw[hi] at hw;have he:z0 13 (q-1) ⊆ S4.erase q:=by
   intro p hp;simp only[S4,z0,mem_erase,mem_filter,mem_Ioc] at hp ⊢;exact ⟨by omega,⟨hp.1.1,by omega⟩,hp.2⟩
  have hf:z4 (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((vn:R)/dR)*g s) =
    ∏ p∈z0 13 (q-1),(1-1/((p:R)^2)):=by
   have h1:z4 (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((vn:R)/dR)*g s) =
     z4 (S4.erase q) (λ s↦ ∀ p∈z0 13 (q-1),¬ p^2 ∣ s):=by
    refine zM g7 λ s hs↦ and_iff_left ?_;have zn:(1:R)≤(vn:R)/dR:=by rw[Zb h2];exact_mod_cast b4
    have o0:1≤ g s:=w0 hs.1;nlinarith
   rw[h1];set T:=z0 13 (q-1);have k4:S4.erase q=T ∪ ((S4.erase q) \ T):=(QT he).symm;have dt:Disjoint T ((S4.erase q) \ T):=ZH;have hT:∀ p∈T,p.Prime:=fun p hp=>g7 p (he hp);have hR:∀ p∈(S4.erase q) \ T,p.Prime:=fun p hp=>g7 p (mem_sdiff.1 hp).1;rw[k4,zQ hT hR dt (P1:=fun s1=>∀ p∈T,¬ p^2 ∣ s1) (P2:=fun _=>True)]
   ·rw[xQ hR,mul_one];exact s8 hT
   ·intro s1 s2 _ b7;simp only[XL]
    refine ⟨λ h p hp hd↦ h p hp (Qw hd s2),λ h p hp hd↦ ?_⟩;have aw:=hT p hp;have hA:Nat.Coprime (p^2) s2:=Qk 2
     (aw.coprime_iff_not_dvd.2 λ cg↦ (mem_sdiff.1 (b7.2 p aw cg)).2 hp)
    exact h p hp (hA.dvd_of_dvd_mul_right hd)
  rw[hf];exact hw.trans (Qa ow (by positivity))
 ·rw[Qe     b4]
  by_cases qq:vn<94000000
  ·rw[Qf qq]
   refine ⟨af,n5,?_⟩;rw[sub_self];exact Qh (by positivity) (zF g7 _)
  ·rw[Qe     qq]
   have h5:0< vn:=by omega
   have hb:vn<D_sc:=by omega
   have h9:(0:R)<(vn:R):=by exact_mod_cast h5
   set kh:=tZ vn 4000;set wPos:=pe*q/(q-1);set pTr':=if kh≤820 then z1.add dLB pTr kh wPos else pTr;set klM:=wR vn 12000-xF q 12000;set wNeg:=z2 (pe*q) (q*q-1);set nt':=nt+z2 pe q;have ia : z1.wf dLB pTr':=by
    dsimp only[pTr'];split_ifs;exact z1.add_wf cf af _ _;exact af
   have xa : z1.wf dUB (if klM≤2460 then z1.add dUB nTr klM wNeg else nTr):=by
    split_ifs;exact z1.add_wf ay n5 _ _;exact n5
   have ox         :
     (∑ k∈range (2^dLB),((z1.get dLB pTr' k:R)/sR)*((z1.get dLB lbTree k:R)/sR)) -
     (∑ k∈range (2^dLB),((z1.get dLB pTr k:R)/sR)*((z1.get dLB lbTree k:R)/sR)) ≤
     ((pe:R)/sR)*((q:R)/((q:R)-1))*z4 S4 (λ r↦ yB r∧(dR/(vn:R))≤ g r):=by
    by_cases m5:kh≤820
    ·have hn:pTr'=z1.add dLB pTr kh wPos:=by dsimp only[pTr'];rw[Qf m5]
     rw[hn];have ho:kh∈range (2^dLB):=mem_range.2 (by omega)
     have h0:∑ k∈range (2^dLB),((z1.get dLB (z1.add dLB pTr kh wPos) k:R)/sR) *
        ((z1.get dLB lbTree k:R)/sR) =
       (∑ k∈range (2^dLB),((z1.get dLB pTr k:R)/sR)*((z1.get dLB lbTree k:R)/sR)) +
       ((wPos:R)/sR)*((z1.get dLB lbTree kh:R)/sR):=by
      have h1:∀ k∈range (2^dLB),
        ((z1.get dLB (z1.add dLB pTr kh wPos) k:R)/sR)*((z1.get dLB lbTree k:R)/sR) =
        ((z1.get dLB pTr k:R)/sR)*((z1.get dLB lbTree k:R)/sR) +
        if k=kh then ((wPos:R)/sR)*((z1.get dLB lbTree k:R)/sR) else 0:=by
       intro k hk;rw[z1.get_add cf af (by omega) (mem_range.1 hk) wPos]
       split_ifs <;> simp[Nat.cast_add,add_div,Xj]
      rw[Qs rfl h1,sum_add_distrib,ZO _ _ _,Qf ho]
     rw[h0,XQ];have ha:(wPos:R)/sR≤((pe:R)/sR)*((q:R)/((q:R)-1)):=by
      have hd:=Qb (zJ (pe*q) (q-1)) h4.le;rw[show ((pe:R)/sR)*((q:R)/((q:R)-1)) =
        (((pe*q:ℕ):R)/((q-1:ℕ):R))/sR by
       rw[Nat.cast_mul,Qj c1.one_le];push_cast;field_simp[e9.ne',h4.ne']]
      exact hd
     have hh:z4 S4 (xX kh)≤ z4 S4 (λ r↦ yB r∧(dR/(vn:R))≤ g r):=by
      refine zI f6 λ r hr cy↦ ⟨cy.1,?_⟩;have hm:=uD h5 hb (by norm_num:0<4000)
      have hq:dR/(vn:R)≤ exp ((kh:R)/4000):=by
       calc dR/(vn:R)=((vn:R)/dR)⁻¹:=(inv_div _ _).symm
         _=exp (-log ((vn:R)/dR)):=by rw[ZA,Zx (Zm h9 h2)]
         _≤ exp ((kh:R)/4000):=Q2.2 hm
      exact hq.trans (ca kh r hr cy)
     exact QV ha ((bz kh m5).trans hh) (by positivity)
      (Qh (by positivity) (Ql c7.le e9.le))
    ·have hn:pTr'=pTr:=by dsimp only[pTr'];rw[Qe m5]
     rw[hn,sub_self];exact Qh (Qh (by positivity) (Ql c7.le e9.le)) (zF f6 _)
   have h3:z4 S4 (λ r↦ Squarefree r∧(dR/(vn:R))/(1+1/(q:R))≤ g r) ≤
     z4 S4 (λ r↦ Squarefree r∧exp ((klM:R)/12000)≤ g r):=by
    refine zI f6 λ r hr ⟨b3,hg⟩↦ ⟨b3,?_⟩
    by_cases hz:xF q 12000≤ wR vn 12000
    ·have ax:=uE h5 hb (by norm_num:0<12000)
     have qb:=tY c1.two_le (by norm_num:0<12000)
     have hj:(klM:R)/12000≤ log ((dR/(vn:R))/(1+1/(q:R))):=by
      have hl:(klM:R)=(wR vn 12000:R)-(xF q 12000:R):=by
       dsimp only[klM];rw[Qj hz]
      have yu : (wR vn 12000:R)/12000≤ log dR-log (vn:R):=by
       rw[XE h9.ne' h2.ne'] at ax;norm_num at ax ⊢;linarith
      have zc : log (1+1/(q:R))≤(xF q 12000:R)/12000:=by
       norm_num at qb ⊢;exact qb
      rw[hl,sub_div,XE (Zm h2 h9).ne' (by positivity),
       XE h2.ne' h9.ne']
      linarith
     have hq:exp ((klM:R)/12000)≤(dR/(vn:R))/(1+1/(q:R)):=by
      calc exp ((klM:R)/12000)
          ≤ exp (log ((dR/(vn:R))/(1+1/(q:R)))):=Q2.2 hj
        _=(dR/(vn:R))/(1+1/(q:R)):=Zx (Zm (Zm h2 h9) (by positivity))
     exact hq.trans hg
    ·have hv:klM=0:=by dsimp only[klM];omega
     rw[hv];simp[w0 hr.1]
   have h6:((pe:R)/sR)*((q:R)/((q:R)^2-1))≤(wNeg:R)/sR:=by
    have hc:=z8 (a:=pe*q) (b:=q*q-1) (Zh (by have:=c1.two_le;nlinarith))
    rw[show ((pe:R)/sR)*((q:R)/((q:R)^2-1)) =
      (((pe*q:ℕ):R)/((q*q-1:ℕ):R))/sR by
     rw[Nat.cast_mul,Qj (by have:=c1.two_le;nlinarith:1≤ q*q),Nat.cast_mul]
     push_cast;field_simp[hu.ne',h4.ne']]
    exact Qb hc h4.le
   have um:((pe:R)/sR)*(1/(q:R))*(∑ p∈z0 100 4000,(1:R)/((p:R)^2)) ≤
     ((z2 pe q:R)/sR)*((s2_tail:R)/sR):=by
    have vq:((pe:R)/sR)*(1/(q:R))≤(z2 pe q:R)/sR:=by
     have hc:=z8 (a:=pe) c1.pos;rw[show ((pe:R)/sR)*(1/(q:R))=((pe:R)/(q:R))/sR by ring]
     exact Qb hc h4.le
    exact QV vq al (ZC λ _ _↦ by positivity) (by positivity)
   have ht:=tC d5 (dR/(vn:R));have h7:z4 (S4.erase q) (λ s↦ (∀ p∈(z0 13 100).erase q,¬ p^2 ∣ s)∧(dR/(vn:R))≤ g s) ≤
     z4 (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((vn:R)/dR)*g s):=by
    refine zI g7 λ s _ ⟨d4,nb⟩↦ ⟨λ p hp↦ d4 p ?_,?_⟩
    ·simp only[z0,mem_erase,mem_filter,mem_Ioc] at hp ⊢
     exact ⟨by omega,⟨hp.1.1,by omega⟩,hp.2⟩
    ·rw[div_le_iff₀ h9] at nb
     rw[Zn,Zb h2,QX];exact nb
   have oz:=Qa (ht.trans h7) (by positivity:(0:R)≤(pe:R)/sR)
   have h8:((pe:R)/sR)*((q:R)/((q:R)^2-1)) *
      z4 S4 (λ r↦ Squarefree r∧(dR/(vn:R))/(1+1/(q:R))≤ g r) ≤
     if klM≤2460 then ((wNeg:R)/sR)*((z1.get dUB ubTree klM:R)/sR)
     else ((wNeg:R)/sR)*((ubLast:R)/sR):=by
    by_cases ax:klM≤2460
    ·rw[Qf ax]
     exact QV h6 (h3.trans (f4 klM ax)) (zF f6 _) (by positivity)
    ·rw[Qe ax]
     have hy:z4 S4 (λ r↦ Squarefree r∧exp ((klM:R)/12000)≤ g r)≤(ubLast:R)/sR:=by
      refine (zI f6 λ r _ ⟨b3,hg⟩↦ ⟨b3,Zg ?_ hg⟩).trans a9;exact Q2.2 (Qb (by exact_mod_cast (by omega:2460≤ klM)) (by norm_num))
     exact QV h6 (h3.trans hy) (zF f6 _) (by positivity)
   by_cases ax:klM≤2460
   ·rw[Qf ax] at h8 ⊢
    refine ⟨ia,z1.add_wf ay n5 _ _,?_⟩;have ho:klM∈range (2^dUB):=mem_range.2 (by omega)
    have h0:∑ k∈range (2^dUB),((z1.get dUB (z1.add dUB nTr klM wNeg) k:R)/sR) *
       ((z1.get dUB ubTree k:R)/sR) =
      (∑ k∈range (2^dUB),((z1.get dUB nTr k:R)/sR)*((z1.get dUB ubTree k:R)/sR)) +
      ((wNeg:R)/sR)*((z1.get dUB ubTree klM:R)/sR):=by
     have h1:∀ k∈range (2^dUB),
       ((z1.get dUB (z1.add dUB nTr klM wNeg) k:R)/sR)*((z1.get dUB ubTree k:R)/sR) =
       ((z1.get dUB nTr k:R)/sR)*((z1.get dUB ubTree k:R)/sR) +
       if k=klM then ((wNeg:R)/sR)*((z1.get dUB ubTree k:R)/sR) else 0:=by
      intro k hk;rw[z1.get_add ay n5 (by omega) (mem_range.1 hk) wNeg]
      split_ifs <;> simp[Nat.cast_add,add_div,Xj]
     rw[Qs rfl h1,sum_add_distrib,ZO _ _ _,Qf ho]
    unfold x0;dsimp only[nt'];rw[h0,Nat.cast_add,add_div,Xj];linarith
   ·rw[Qe ax] at h8 ⊢
    refine ⟨ia,n5,?_⟩;unfold x0;dsimp only[nt'];simp only[Nat.cast_add,add_div,Xj];linarith
lemma q5 {q n u pr:ℕ} (d5:q∈z0 13 100) :
  let S4:=z0 13 4000
  let E_q (r:ℕ):Prop:=q^2 ∣ r∧∀ p∈z0 13 (q-1),¬ p^2 ∣ r
  let nu2:ℕ:=(n*(q*q+q+1)+u*q)/(q*q)
  let pe2:ℕ:=pr*(q-1)/(q*q*q)
  let nu3:ℕ:=(n*(q^3+q^2+q+1)+u*(q*q+q))/(q^3)
  let pe3:ℕ:=pr/(q^3)
  ((pe2:R)/sR)*z4 (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((nu2:R)/dR)*g s) +
   (if q≤31 then ((pe3:R)/sR)*z4 (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((nu3:R)/dR)*g s) else 0) ≤
  ((pr:R)/sR)*z4 S4 (λ r↦ E_q r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
 have hl:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have h9:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 set S4:=z0 13 4000;have f6:∀ p∈S4,p.Prime:=fun p hp=>(mem_filter.1 hp).2;have cv:=mem_Ioc.1 (mem_filter.1 d5).1;have c1:q.Prime:=(mem_filter.1 d5).2;have hx:q∈S4:=mem_filter.2 ⟨mem_Ioc.2 ⟨cv.1,by omega⟩,c1⟩
 have g7 : ∀ p∈S4.erase q,p.Prime:=fun p hp=>f6 p (Qr hp);have he:S4={q} ∪ S4.erase q:=by
  ext p;simp only[mem_union,mem_singleton,mem_erase]
  by_cases h:p=q <;> simp[h,hx]
 have hk:Disjoint ({q}:E) (S4.erase q):=Qv.2 (notMem_erase q S4);have bf:(2:R)≤(q:R):=by exact_mod_cast c1.two_le
 have c7:(0:R)<(q:R):=by linarith
 have e9:(0:R)<(q:R)-1:=by linarith
 dsimp only;set E_q:ℕ→ Prop:=fun r=>q^2 ∣ r∧∀ p∈z0 13 (q-1),¬ p^2 ∣ r;set nu2:=(n*(q*q+q+1)+u*q)/(q*q);set pe2:=pr*(q-1)/(q*q*q);set nu3:=(n*(q^3+q^2+q+1)+u*(q*q+q))/(q^3);set pe3:=pr/(q^3);have hj:z4 S4 (λ r↦ (E_q r∧¬ q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ∨
    (E_q r∧q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)) =
   z4 S4 (λ r↦ E_q r∧¬ q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) +
   z4 S4 (λ r↦ E_q r∧q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) :=
  yJ f6 λ r _ ⟨h1,h2⟩↦ h1.2.1 h2.2.1
 have hf:z4 S4 (λ r↦ (E_q r∧¬ q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ∨
    (E_q r∧q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)) ≤
   z4 S4 (λ r↦ E_q r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) :=
  zI f6 λ r _ h↦ by rcases h with ⟨hE,_,h1⟩ | ⟨hE,_,h1⟩ <;> exact ⟨hE,h1⟩
 have mh:((pe2:R)/sR)*z4     (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((nu2:R)/dR)*g s) ≤
   ((pr:R)/sR)*z4 S4 (λ r↦ E_q r∧¬ q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
  have hz:(pe2:R)/sR≤((pr:R)/sR)*((1-1/(q:R))/(q:R)^2):=by
   have hd:=Qb (zJ (pr*(q-1)) (q*q*q)) hl.le;rw[show ((pr:R)/sR)*((1-1/(q:R))/(q:R)^2) =
     (((pr*(q-1):ℕ):R)/((q*q*q:ℕ):R))/sR by
    rw[Nat.cast_mul,Nat.cast_mul,Nat.cast_mul,Qj c1.one_le];push_cast;field_simp[c7.ne',hl.ne']]
   exact hd
  have ho:((1-1/(q:R))/(q:R)^2) *
     z4 (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((nu2:R)/dR)*g s) ≤
    z4 S4 (λ r↦ E_q r∧¬ q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
   rw[<-w5 c1 2];rw[<-zQ (λ p hp↦ by rw[mem_singleton.1 hp];exact c1) g7 hk
    (P:=fun r=>(q^2 ∣ r∧¬ q^3 ∣ r)∧(∀ p∈z0 13 (q-1),¬ p^2 ∣ r) ∧
     1≤((nu2:R)/dR)*g (zH (S4.erase q) r))]
   ·rw[<-he]
    refine zI f6 λ r hr ⟨⟨g3,es⟩,d4,hnu2⟩↦ ?_;refine ⟨⟨g3,d4⟩,es,?_⟩;set s:=zH (S4.erase q) r;have h0:=zC g7 r;have hg:z3 (S4.erase q) s:=⟨h0,λ p hp hd↦ by
     have hh:=(hp.dvd_iff_one_le_factorization h0.ne').1 hd;rw[z6 g7] at hh;split_ifs at hh with h;exact h;omega⟩
    have hw:r.factorization q=2:=by
     have hB:2≤ r.factorization q:=(c1.pow_dvd_iff_le_factorization hr.1.ne').1 g3;have hA:r.factorization q<3:=by
      by_contra h;push Not at h;exact es ((c1.pow_dvd_iff_le_factorization hr.1.ne').2 h)
     omega
    have h4:r=q^2*s:=by
     apply Qi hr.1.ne' (Qz (Q3 c1.pos 2) h0).ne';intro p;rw[Qn (Q3 c1.pos 2).ne' h0.ne',Finsupp.add_apply,Nat.factorization_pow,
      Finsupp.smul_apply,smul_eq_mul,c1.factorization,Finsupp.single_apply,z6 g7]
     by_cases c2:q=p
     ·subst c2;simp[notMem_erase,hw]
     ·simp only[c2,ite_false,mul_zero,zero_add]
      by_cases m1 : p∈S4.erase q
      ·simp[m1]
      ·simp only[m1,ite_false];by_contra a6
       have c4:p∈r.primeFactors:=by rw[<-Qd];exact Qg.2 a6
       exact m1 (mem_erase.2 ⟨Ne.symm c2,hr.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4)⟩)
    have hc:Nat.Coprime (q^2) s:=Qk 2
     (c1.coprime_iff_not_dvd.2 λ hd↦ notMem_erase q S4 (hg.2 q c1 hd))
    have cd:g (q^2)=((q:R)^2+(q:R)+1)/(q:R)^2:=by
     rw[zW c1 2];field_simp[e9.ne',c7.ne'];ring
    have hu:nu (q^2)=(q:R)/(q:R)^2:=by
     rw[zX c1 (by norm_num)];field_simp[e9.ne',c7.ne']
    have h7:(nu2:R)/dR≤((n:R)/dR)*g (q^2)+((u:R)/dR)*nu (q^2):=by
     rw[cd,hu];have hd:=Qb (zJ (n*(q*q+q+1)+u*q) (q*q)) h9.le;rw[show ((n:R)/dR)*(((q:R)^2+(q:R)+1)/(q:R)^2) +
       ((u:R)/dR)*((q:R)/(q:R)^2) =
       (((n*(q*q+q+1)+u*q:ℕ):R)/((q*q:ℕ):R))/dR by
      push_cast;field_simp[c7.ne',h9.ne']]
     exact hd
    rw[h4,v6 hc,xR hc];have h1:=Qc h7 (yQ s);have h2:0≤((u:R)/dR)*(gU (q^2)*nu s) :=
     Qh (by positivity) (Qh (v9 _) (yT _))
    linarith [show (((n:R)/dR)*g (q^2)+((u:R)/dR)*nu (q^2))*g s =
     ((n:R)/dR)*(g (q^2)*g s)+((u:R)/dR)*(nu (q^2)*g s) by ring]
   ·intro a s ha hs
    have hc:Nat.Coprime a s:=zV hk ha hs;have h8 : ¬ q ∣ s:=fun hd=>notMem_erase q S4 (hs.2 q c1 hd);have hm:Nat.Coprime (q^2) s:=Qk 2 (c1.coprime_iff_not_dvd.2 h8);have h3:Nat.Coprime (q^3) s:=Qk 3 (c1.coprime_iff_not_dvd.2 h8);have h5:zH (S4.erase q) (a*s)=s:=by
     apply Qi (zC g7 (a*s)).ne' hs.1.ne';intro p;rw[z6 g7,Qn ha.1.ne' hs.1.ne',Finsupp.add_apply]
     by_cases m1 : p∈S4.erase q
     ·rw[Qf m1]
      have ds:a.factorization p=0:=by
       by_contra a6;have c4:p∈a.primeFactors:=by rw[<-Qd];exact Qg.2 a6
       exact (mem_erase.1 m1).1 (mem_singleton.1 (ha.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4)))
      rw[ds,zero_add]
     ·rw[Qe m1];by_contra a6
      have c4:p∈s.primeFactors:=by rw[<-Qd];exact Qg.2 (Ne.symm a6)
      exact m1 (hs.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4))
    have h1:(q^2 ∣ a*s∧¬ q^3 ∣ a*s)↔ a=q^2:=by
     rw[hm.dvd_mul_right,h3.dvd_mul_right];constructor
     ·rintro ⟨ar,gr⟩
      have hB:=(c1.pow_dvd_iff_le_factorization ha.1.ne').1 ar;have hA:a.factorization q<3:=by by_contra h;push Not at h;exact gr ((c1.pow_dvd_iff_le_factorization ha.1.ne').2 h)
      apply Qi ha.1.ne' (Q3 c1.pos 2).ne';intro p;rw[Nat.factorization_pow,Finsupp.smul_apply,smul_eq_mul,c1.factorization,Finsupp.single_apply]
      by_cases c2:q=p
      ·subst c2;simp;omega
      ·rw[Qe c2,mul_zero];by_contra a6
       have c4:p∈a.primeFactors:=by rw[<-Qd];exact Qg.2 a6
       exact c2 (mem_singleton.1 (ha.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4))).symm
     ·rintro rfl;refine ⟨X4 _,λ hd↦ ?_⟩
      have:=(QJ c1.one_lt).1 hd;omega
    have h2:(∀ p∈z0 13 (q-1),¬ p^2 ∣ a*s)↔ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s):=by
     refine forall₂_congr λ p hp↦ ?_;have aw:=(mem_filter.1 hp).2;have c2:p≠q:=by have:=(mem_Ioc.1 (mem_filter.1 hp).1).2;omega
     have h6:Nat.Coprime (p^2) a:=Qk 2
      (aw.coprime_iff_not_dvd.2 λ hd↦ c2 (mem_singleton.1 (ha.2 p aw hd)))
     rw[h6.dvd_mul_left]
    rw[h1,h2,h5]
  calc ((pe2:R)/sR)*z4 (S4.erase q) _
      ≤ (((pr:R)/sR)*((1-1/(q:R))/(q:R)^2))*z4 (S4.erase q) _ :=
        Qc hz (zF g7 _)
    _=((pr:R)/sR)*(((1-1/(q:R))/(q:R)^2)*z4 (S4.erase q) _):=by ring
    _≤_:=Qa ho (by positivity)
 have ua:(if     q≤31 then ((pe3:R)/sR) *
    z4 (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((nu3:R)/dR)*g s) else 0) ≤
   ((pr:R)/sR)*z4 S4 (λ r↦ E_q r∧q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
  by_cases n4:q≤31
  ·rw[Qf     n4]
   have hy:(pe3:R)/sR≤((pr:R)/sR)*(1/(q:R)^3):=by
    have hd:=Qb (zJ pr (q^3)) hl.le;rw[show ((pr:R)/sR)*(1/(q:R)^3)=((pr:R)/((q^3:ℕ):R))/sR by
     push_cast;ring]
    exact hd
   have hn:(1/(q:R)^3) *
      z4 (S4.erase q) (λ s↦ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s)∧1≤((nu3:R)/dR)*g s) ≤
     z4 S4 (λ r↦ E_q r∧q^3 ∣ r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r):=by
    rw[<-y9 c1 3];rw[<-zQ (λ p hp↦ by rw[mem_singleton.1 hp];exact c1) g7 hk
     (P:=fun r=>q^3 ∣ r∧(∀ p∈z0 13 (q-1),¬ p^2 ∣ r) ∧
      1≤((nu3:R)/dR)*g (zH (S4.erase q) r))]
    ·rw[<-he]
     refine zI f6 λ r hr ⟨md,d4,yp⟩↦ ?_;have g3:q^2 ∣ r:=Zs (ZI q (by norm_num)) md
     refine ⟨⟨g3,d4⟩,md,?_⟩;set s:=zH (S4.erase q) r;set e:=r.factorization q;have h0:=zC g7 r;have hg:z3 (S4.erase q) s:=⟨h0,λ p hp hd↦ by
      have hh:=(hp.dvd_iff_one_le_factorization h0.ne').1 hd;rw[z6 g7] at hh;split_ifs at hh with h;exact h;omega⟩
     have da:3≤ e:=(c1.pow_dvd_iff_le_factorization hr.1.ne').1 md;have h4:r=q^e*s:=by
      apply Qi hr.1.ne' (Qz (Q3 c1.pos e) h0).ne';intro p;rw[Qn (Q3 c1.pos e).ne' h0.ne',Finsupp.add_apply,Nat.factorization_pow,
       Finsupp.smul_apply,smul_eq_mul,c1.factorization,Finsupp.single_apply,z6 g7]
      by_cases c2:q=p
      ·subst c2;simp[notMem_erase,e]
      ·simp only[c2,ite_false,mul_zero,zero_add]
       by_cases m1 : p∈S4.erase q
       ·simp[m1]
       ·simp only[m1,ite_false];by_contra a6
        have c4:p∈r.primeFactors:=by rw[<-Qd];exact Qg.2 a6
        exact m1 (mem_erase.2 ⟨Ne.symm c2,hr.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4)⟩)
     have hc:Nat.Coprime (q^e) s:=Qk e
      (c1.coprime_iff_not_dvd.2 λ hd↦ notMem_erase q S4 (hg.2 q c1 hd))
     have vj:g (q^3)=((q:R)^3+(q:R)^2+(q:R)+1)/(q:R)^3:=by
      rw[zW c1 3];field_simp[e9.ne',c7.ne'];ring
     have ht:nu (q^3)=((q:R)^2+(q:R))/(q:R)^3:=by
      rw[zX c1 (by norm_num)];field_simp[e9.ne',c7.ne'];ring
     have hv:=uF c1 da;have hq:=u7 c1 (by norm_num) da
     have h7:(nu3:R)/dR≤((n:R)/dR)*g (q^e)+((u:R)/dR)*nu (q^e):=by
      have hd:=Qb (zJ (n*(q^3+q^2+q+1)+u*(q*q+q)) (q^3)) h9.le;have a5:((n:R)/dR)*g (q^3)+((u:R)/dR)*nu (q^3) =
        (((n*(q^3+q^2+q+1)+u*(q*q+q):ℕ):R)/((q^3:ℕ):R))/dR:=by
       rw[vj,ht];push_cast;field_simp[c7.ne',h9.ne']
      have ha:=Qa hv (by positivity:(0:R)≤(n:R)/dR)
      have hb:=Qa hq (by positivity:(0:R)≤(u:R)/dR)
      linarith
     rw[h4,v6 hc,xR hc];have h1:=Qc h7 (yQ s);have h2:0≤((u:R)/dR)*(gU (q^e)*nu s) :=
      Qh (by positivity) (Qh (v9 _) (yT _))
     linarith [show (((n:R)/dR)*g (q^e)+((u:R)/dR)*nu (q^e))*g s =
      ((n:R)/dR)*(g (q^e)*g s)+((u:R)/dR)*(nu (q^e)*g s) by ring]
    ·intro a s ha hs
     have h8 : ¬ q ∣ s:=fun hd=>notMem_erase q S4 (hs.2 q c1 hd);have h3:Nat.Coprime (q^3) s:=Qk 3 (c1.coprime_iff_not_dvd.2 h8);have h5:zH (S4.erase q) (a*s)=s:=by
      apply Qi (zC g7 (a*s)).ne' hs.1.ne';intro p;rw[z6 g7,Qn ha.1.ne' hs.1.ne',Finsupp.add_apply]
      by_cases m1 : p∈S4.erase q
      ·rw[Qf m1]
       have ds:a.factorization p=0:=by
        by_contra a6;have c4:p∈a.primeFactors:=by rw[<-Qd];exact Qg.2 a6
        exact (mem_erase.1 m1).1 (mem_singleton.1 (ha.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4)))
       rw[ds,zero_add]
      ·rw[Qe m1];by_contra a6
       have c4:p∈s.primeFactors:=by rw[<-Qd];exact Qg.2 (Ne.symm a6)
       exact m1 (hs.2 p (Nat.prime_of_mem_primeFactors c4) (Nat.dvd_of_mem_primeFactors c4))
     have h2:(∀ p∈z0 13 (q-1),¬ p^2 ∣ a*s)↔ (∀ p∈z0 13 (q-1),¬ p^2 ∣ s):=by
      refine forall₂_congr λ p hp↦ ?_;have aw:=(mem_filter.1 hp).2;have c2:p≠q:=by have:=(mem_Ioc.1 (mem_filter.1 hp).1).2;omega
      have h6:Nat.Coprime (p^2) a:=Qk 2
       (aw.coprime_iff_not_dvd.2 λ hd↦ c2 (mem_singleton.1 (ha.2 p aw hd)))
      rw[h6.dvd_mul_left]
     rw[h3.dvd_mul_right,h2,h5]
   calc ((pe3:R)/sR)*z4 (S4.erase q) _
       ≤ (((pr:R)/sR)*(1/(q:R)^3))*z4 (S4.erase q) _ :=
         Qc hy (zF g7 _)
     _=((pr:R)/sR)*((1/(q:R)^3)*z4 (S4.erase q) _):=by ring
     _≤_:=Qa hn (by positivity)
  ·rw[Qe n4];exact Qh (by positivity) (zF f6 _)
 have hi:=Qa hf (by positivity:(0:R)≤(pr:R)/sR)
 rw[hj,mul_add] at hi;linarith
set_option maxHeartbeats 800000 in
lemma uL {ps13_100:List ℕ}
  (mf:ps13_100.Pairwise (· < ·)) (g8:ps13_100.toFinset=z0 13 100)
  {lbTree ubTree:z1} {ubLast s2_tail:ℕ}
  (bz:∀ k:ℕ,k≤820→ (z1.get 10 lbTree k:R)/sR≤ z4 (z0 13 4000) (xX k))
  (ca:∀ k r,z3 (z0 13 4000) r→ xX k r→ exp ((k:R)/4000)≤ g r)
  (f4:∀ k:ℕ,k≤2460→ z4 (z0 13 4000) (λ r↦ Squarefree r∧exp ((k:R)/12000)≤ g r) ≤
   (z1.get 12 ubTree k:R)/sR)
  (a9:z4 (z0 13 4000) (λ r↦ Squarefree r∧exp ((2460:R)/12000)≤ g r)≤(ubLast:R)/sR)
  (al:∑ p∈z0 100 4000,(1:R)/((p:R)^2)≤(s2_tail:R)/sR) :
  let res:=yY ps13_100
  z1.wf 10 res.2.2.2.1∧z1.wf 12 res.2.2.2.2.1 ∧
  x0 10 12 lbTree ubTree ubLast s2_tail
   (res.1,res.2.2.2.1,res.2.2.2.2.1,res.2.2.2.2.2.1,res.2.2.2.2.2.2) +
   ((res.2.1:R)/sR)*z4 (z0 13 4000) (zK 31) +
   ((res.2.2.1:R)/sR)*z4 (z0 13 4000) (zK 127) ≤
   vM 4000:=by
 have hs:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have ht:(0:R)<(D_sc:R):=by unfold D_sc;norm_num
 have j2:820<2^10:=by norm_num
 have j1:2460<2^12:=by norm_num
 set S4:=z0 13 4000;have f6:∀ p∈S4,p.Prime:=fun p hp=>(mem_filter.1 hp).2
 let W_LB (x u:R):R:=z4 S4 (λ r↦ 1≤ x*g r+u*nu r)
 have hN:∀ x1 x2 u1 u2,x1≤ x2→ u1≤ u2→ W_LB x1 u1≤W_LB x2 u2:=fun x1 x2 u1 u2 hx hu =>
  zI f6 λ r _ h1↦ by have:=yQ r;have:=yT r;nlinarith
 have j9:∀ x u,0≤W_LB x u:=fun _ _=>zF f6 _;have j8:∀ x u,W_LB x u≤1:=fun _ _=>yS f6 _;have hV:∀ x u,1≤ x→ 0≤ u→ W_LB x u=1:=fun x u hx hu=>by
  dsimp only[W_LB];rw[zM f6 (Q:=fun _=>True) (λ r hr↦ by
   simp only[iff_true];have:=w0 hr.1;have:=yT r;nlinarith),xQ f6]
 have h8:=tU W_LB hN j9 j8 hV;dsimp only at h8;unfold yY;dsimp only;generalize pg:wF false=bsPair at h8 ⊢;rw[<-u9 (by norm_num:13≤4000)] at h8
 set stLB:=bsPair.1;set hv:=bsPair.2
 let E_q (q r:ℕ):Prop:=q^2 ∣ r∧∀ p∈z0 13 (q-1),¬ p^2 ∣ r
 let C0 (n u:ℕ):R:=z4 S4 (λ r↦ yB r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)
 let C1 (n u:ℕ):R:=∑ q∈z0 13 100,
  z4 S4 (λ r↦ E_q q r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)
 have hO:∀ n u,C0 n u+C1 n u≤W_LB ((n:R)/dR) ((u:R)/dR):=by
  intro n u;have hK:z4 S4 (λ r↦ ∃ q∈z0 13 100,E_q q r ∧
     1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)=C1 n u:=by
   refine wA f6 (z0 13 100) _ λ q1 h1 q2 h2 a6 r _ ⟨⟨qo,_⟩,⟨hE2,_⟩⟩↦ ?_;have ww:=mem_Ioc.1 (mem_filter.1 h1).1;have wr:=mem_Ioc.1 (mem_filter.1 h2).1;rcases lt_or_gt_of_ne a6 with a8 | k6
   ·exact hE2.2 q1 (mem_filter.2 ⟨mem_Ioc.2 ⟨ww.1,by omega⟩,(mem_filter.1 h1).2⟩) qo.1
   ·exact qo.2 q2 (mem_filter.2 ⟨mem_Ioc.2 ⟨wr.1,by omega⟩,(mem_filter.1 h2).2⟩) hE2.1
  have hZ:∀ r,z3 S4 r→ ¬ ((yB r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r) ∧
    (∃ q∈z0 13 100,E_q q r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r)) :=
   λ r _ ⟨⟨h0,_⟩,q,hq,hEq,_⟩↦ h0 q hq hEq.1
  rw[<-hK,<-yJ f6 hZ];refine zI f6 λ r _ h↦ ?_;rcases h with ⟨_,h1⟩ | ⟨_,_,_,h1⟩ <;> exact h1
 have hb:(stLB.map (λ (n,u,pr)↦ ((pr:R)/sR)*C0 n u)).sum +
   (stLB.map (λ (n,u,pr)↦ ((pr:R)/sR)*C1 n u)).sum ≤
   (stLB.map (λ (n,u,pr)↦ ((pr:R)/sR)*W_LB ((n:R)/dR) ((u:R)/dR))).sum:=by
  induction stLB with
  | nil=>simp
  | cons x rest ih =>
   rcases x with ⟨n,u,pr⟩;simp only[List.map_cons,List.sum_cons];have h1:=Qa (hO n u) (by positivity:(0:R)≤(pr:R)/sR)
   linarith
 have h5:=tF (mp:=31) (nu:=31*D_sc/32) (Or.inl ⟨rfl,rfl⟩);have h4:=tF (mp:=127) (nu:=127*D_sc/128) (Or.inr ⟨rfl,rfl⟩);have hg:∀ (l:List (ℕ × ℕ × ℕ)) (a31 a127:ℕ) (tr:z1),z1.wf 10 tr →
   let r0:=l.foldl (λ (a31,a127,tr) (nu,_,pr) ↦
    if nu<81000000 then (a31,a127,tr)
    else
     let kh:=tZ nu 4000
     let tr':=if kh≤820 then z1.add 10 tr kh pr else tr
     let a31':=if nu == 31*D_sc/32 then a31+pr else a31
     let a127':=if nu == 127*D_sc/128 then a127+pr else a127
     (a31',a127',tr')) (a31,a127,tr)
   z1.wf 10 r0.2.2 ∧
   ((∑ k∈range (2^10),((z1.get 10 r0.2.2 k:R)/sR)*((z1.get 10 lbTree k:R)/sR)) -
    (∑ k∈range (2^10),((z1.get 10 tr k:R)/sR)*((z1.get 10 lbTree k:R)/sR))) +
   (((r0.1:R)-(a31:R))/sR)*z4 S4 (zK 31) +
   (((r0.2.1:R)-(a127:R))/sR)*z4 S4 (zK 127) ≤
   (l.map (λ (n,u,pr)↦ ((pr:R)/sR)*C0 n u)).sum:=by
  intro l
  induction l with
  | nil=>intro a31 a127 tr f9;simp[f9]
  | cons x rest ih =>
   intro a31 a127 tr f9;rcases x with ⟨n,u,pr⟩;simp only[QQ,List.map_cons,List.sum_cons]
   by_cases en:n<81000000
   ·rw[Qf en]
    have b6:=ih a31 a127 tr f9;exact ⟨b6.1,by linarith [b6.2,Qh (by positivity:(0:R)≤(pr:R)/sR) (zF f6 (λ r↦ yB r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r))]⟩
   ·rw[Qe     en]
    set kh:=tZ n 4000;set tr':=if kh≤820 then z1.add 10 tr kh pr else tr;set a31':=if n == 31*D_sc/32 then a31+pr else a31;set a127':=if n == 127*D_sc/128 then a127+pr else a127;have qu : z1.wf 10 tr':=by
     dsimp only[tr'];split_ifs;exact z1.add_wf (by omega) f9 _ _;exact f9
    have b6:=ih a31' a127' tr' qu;have hC :
      (∑ k∈range (2^10),((z1.get 10 tr' k:R)/sR)*((z1.get 10 lbTree k:R)/sR)) -
      (∑ k∈range (2^10),((z1.get 10 tr k:R)/sR)*((z1.get 10 lbTree k:R)/sR)) ≤
      ((pr:R)/sR)*(if kh≤820 then z4 S4 (xX kh) else 0):=by
     by_cases m5:kh≤820
     ·have hA:tr'=z1.add 10 tr kh pr:=by dsimp only[tr'];rw[Qf m5]
      rw[hA,Qf m5];have j6:kh∈range (2^10):=mem_range.2 (by omega)
      have hB:∑ k∈range (2^10),((z1.get 10 (z1.add 10 tr kh pr) k:R)/sR) *
         ((z1.get 10 lbTree k:R)/sR) =
        (∑ k∈range (2^10),((z1.get 10 tr k:R)/sR)*((z1.get 10 lbTree k:R)/sR)) +
        ((pr:R)/sR)*((z1.get 10 lbTree kh:R)/sR):=by
       have hS:∀ k∈range (2^10),
         ((z1.get 10 (z1.add 10 tr kh pr) k:R)/sR)*((z1.get 10 lbTree k:R)/sR) =
         ((z1.get 10 tr k:R)/sR)*((z1.get 10 lbTree k:R)/sR) +
         if k=kh then ((pr:R)/sR)*((z1.get 10 lbTree k:R)/sR) else 0:=by
        intro k hk;rw[z1.get_add (by omega) f9 (by omega) (mem_range.1 hk) pr]
        split_ifs <;> simp[Nat.cast_add,add_div,Xj]
       rw[Qs rfl hS,sum_add_distrib,ZO _ _ _,Qf j6]
      rw[hB,XQ];exact Qa (bz kh m5) (Ql (Qt pr) hs.le)
     ·have hA:tr'=tr:=by dsimp only[tr'];rw[Qe m5]
      rw[hA,Qe m5,sub_self,mul_zero]
    have hE :
      (if kh≤820 then z4 S4 (xX kh) else 0) +
      (if (n == 31*D_sc/32)=true then z4 S4 (zK 31) else 0) +
      (if (n == 127*D_sc/128)=true then z4 S4 (zK 127) else 0)≤C0 n u:=by
     have h9:∀ r,z3 S4 r→ xX kh r →
       yB r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r:=by
      intro r hr cy;refine ⟨cy.1,?_⟩;have o0:1≤((n:R)/dR)*g r:=by
       by_cases b4:D_sc≤ n
       ·have:(1:R)≤(n:R)/dR:=by rw[Zb ht];exact_mod_cast b4
        nlinarith [w0 hr.1]
       ·have hF:0< n:=by omega
        have hY:n<D_sc:=by omega
        have fn:(0:R)<(n:R):=by exact_mod_cast hF
        have hI:=uD hF hY (by norm_num:0<4000)
        have j7:dR/(n:R)≤ g r:=by
         calc dR/(n:R)=((n:R)/dR)⁻¹:=(inv_div _ _).symm
           _=exp (-log ((n:R)/dR)):=by rw[ZA,Zx (Zm fn ht)]
           _≤ exp ((kh:R)/4000):=Q2.2 hI
           _≤ g r:=ca kh r hr cy
        have dn:=Qa j7 (Ql fn.le ht.le);have sz:((n:R)/dR)*(dR/(n:R))=1:=by field_simp[fn.ne',ht.ne']
        linarith
      have k7:0≤((u:R)/dR)*nu r:=Qh (by positivity) (yT r)
      linarith
     by_cases n4:(n == 31*D_sc/32)=true
     ·have hH:n=31*D_sc/32:=by simpa using n4
      have he:(n == 127*D_sc/128)=false:=by rw[hH];decide
      simp only[n4,ite_true,he,Bool.false_eq_true,ite_false,add_zero]
      by_cases m5:kh≤820
      ·rw[Qf m5,<-yJ f6 (λ r _ ⟨h1,h2⟩↦ by
        have hd:=h5.2.2 r h2;rw[<-hH] at hd;exact hd h1)]
       refine zI f6 λ r hr h↦ ?_;rcases h with h1 | h2
       ·exact h9 r hr h1
       ·refine ⟨h5.1 r h2,?_⟩
        have o0:=h5.2.1 r hr h2;rw[<-hH] at o0;linarith [Qh (by positivity:(0:R)≤(u:R)/dR) (yT r)]
      ·rw[Qe m5,zero_add]
       refine zI f6 λ r hr h2↦ ⟨h5.1 r h2,?_⟩;have o0:=h5.2.1 r hr h2;rw[<-hH] at o0;linarith [Qh (by positivity:(0:R)≤(u:R)/dR) (yT r)]
     ·rw[Qe n4,add_zero]
      by_cases hW:(n == 127*D_sc/128)=true
      ·have he:n=127*D_sc/128:=by simpa using hW
       rw[Qf hW]
       by_cases m5:kh≤820
       ·rw[Qf m5,<-yJ f6 (λ r _ ⟨h1,h2⟩↦ by
         have hd:=h4.2.2 r h2;rw[<-he] at hd;exact hd h1)]
        refine zI f6 λ r hr h↦ ?_;rcases h with h1 | h2
        ·exact h9 r hr h1
        ·refine ⟨h4.1 r h2,?_⟩
         have o0:=h4.2.1 r hr h2;rw[<-he] at o0;linarith [Qh (by positivity:(0:R)≤(u:R)/dR) (yT r)]
       ·rw[Qe m5,zero_add]
        refine zI f6 λ r hr h2↦ ⟨h4.1 r h2,?_⟩;have o0:=h4.2.1 r hr h2;rw[<-he] at o0;linarith [Qh (by positivity:(0:R)≤(u:R)/dR) (yT r)]
      ·rw[Qe hW,add_zero]
       by_cases m5:kh≤820
       ·rw[Qf m5];exact zI f6 λ r hr h↦ h9 r hr h
       ·rw[Qe m5];exact zF f6 _
    have hU:((a31' : R)-(a31:R))/sR =
      ((pr:R)/sR)*(if (n == 31*D_sc/32)=true then 1 else 0):=by
     dsimp only[a31'];split_ifs <;> simp[Nat.cast_add,add_div]
    have hM:((a127' : R)-(a127:R))/sR =
      ((pr:R)/sR)*(if (n == 127*D_sc/128)=true then 1 else 0):=by
     dsimp only[a127'];split_ifs <;> simp[Nat.cast_add,add_div]
    have ho:=Qa hE (by positivity:(0:R)≤(pr:R)/sR)
    have hQ:((pr:R)/sR)*(if (n == 31*D_sc/32)=true then 1 else 0)*z4 S4 (zK 31) =
      ((pr:R)/sR)*(if (n == 31*D_sc/32)=true then z4 S4 (zK 31) else 0):=by
     split_ifs <;> ring
    have hJ:((pr:R)/sR)*(if (n == 127*D_sc/128)=true then 1 else 0)*z4 S4 (zK 127) =
      ((pr:R)/sR)*(if (n == 127*D_sc/128)=true then z4 S4 (zK 127) else 0):=by
     split_ifs <;> ring
    dsimp only at b6 ⊢;generalize xg:rest.foldl _ (a31',a127',tr')=r0 at b6 ⊢;rw[mul_add,mul_add] at ho;have hT:((r0.1:R)-(a31:R))/sR*z4 S4 (zK 31) =
      ((r0.1:R)-(a31' : R))/sR*z4 S4 (zK 31) +
      ((pr:R)/sR)*(if (n == 31*D_sc/32)=true then z4 S4 (zK 31) else 0):=by
     rw[<-hQ,<-hU];ring
    have hL:((r0.2.1:R)-(a127:R))/sR*z4 S4 (zK 127) =
      ((r0.2.1:R)-(a127' : R))/sR*z4 S4 (zK 127) +
      ((pr:R)/sR)*(if (n == 127*D_sc/128)=true then z4 S4 (zK 127) else 0):=by
     rw[<-hJ,<-hM];ring
    exact ⟨b6.1,by linarith [b6.2,hC,ho,hT,hL]⟩
 have fw:=hg stLB 0 0 (z1.zero 10) (z1.zero_wf 10);dsimp only at fw;have j5:∑ k∈range (2^10),((z1.get 10 (z1.zero 10) k:R)/sR)*((z1.get 10 lbTree k:R)/sR)=0 :=
  ZQ λ k _↦ by rw[z1.get_zero 10 k];simp
 have j4:∑ k∈range (2^12),((z1.get 12 (z1.zero 12) k:R)/sR)*((z1.get 12 ubTree k:R)/sR)=0 :=
  ZQ λ k _↦ by rw[z1.get_zero 12 k];simp
 rw[j5,sub_zero,Nat.cast_zero,sub_zero,sub_zero] at fw;generalize xx:stLB.foldl _ (0,0,z1.zero 10)=c0Trip at fw ⊢;set m31:=c0Trip.1;set m127:=c0Trip.2.1;set h7:=c0Trip.2.2;have o6:=sN 100000 stLB;dsimp only at o6;generalize oo:wV 100000 stLB=spPair at o6 ⊢;set st1:=spPair.1;have hG:=o6.1 C1 (λ _ _↦ ZC λ _ _↦ zF f6 _);have hf:∀ (qs:List ℕ) (st:ℕ × z1 × z1 × ℕ × ℕ) (pref:ℕ),
   qs.Pairwise (· < ·)→ (∀ q∈qs,q∈z0 13 100) →
   (∀ q∈qs,∀ p∈z0 13 (q-1),p ∉ qs→ p∈z0 13 100) →
   (∀ q∈qs,(pref:R)/sR≤∏ p∈(z0 13 (q-1)) \ qs.toFinset,(1-1/((p:R)^2))) →
   z1.wf 10 st.2.1→ z1.wf 12 st.2.2.1 →
   let res:=qs.foldl (yE st1) (st.1,st.2.1,st.2.2.1,st.2.2.2.1,st.2.2.2.2,pref)
   z1.wf 10 res.2.1∧z1.wf 12 res.2.2.1 ∧
   x0 10 12 lbTree ubTree ubLast s2_tail (res.1,res.2.1,res.2.2.1,res.2.2.2.1,res.2.2.2.2.1) -
    x0 10 12 lbTree ubTree ubLast s2_tail st ≤
    ∑ q∈qs.toFinset,(st1.map (λ (n,u,pr)↦ ((pr:R)/sR) *
     z4 S4 (λ r↦ E_q q r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r))).sum:=by
  intro qs
  induction qs with
  | nil=>intro st pref _ _ _ _ af n5;simp[af,n5]
  | cons q rest ih =>
   intro st pref bv d5 _ cw af n5;rw[ZN] at bv;have hc:q∈z0 13 100:=d5 q (by simp)
   have c1:q.Prime:=(mem_filter.1 hc).2;have h6:q ∉ rest:=fun hm=>lt_irrefl q (bv.1 q hm);have hn:(pref:R)/sR≤∏ p∈z0 13 (q-1),(1-1/((p:R)^2)):=by
    have h:=cw q (by simp)
    have hi:(z0 13 (q-1)) \ (q :: rest).toFinset=z0 13 (q-1):=by
     ext p;simp only[mem_sdiff,List.mem_toFinset,List.mem_cons,XC];refine ⟨λ h1↦ h1.1,λ hp↦ ⟨hp,?_,?_⟩⟩
     ·have:=(mem_Ioc.1 (mem_filter.1 hp).1).2;have:=c1.pos;omega
     ·intro ur;have a8:=bv.1 p ur
      have:=(mem_Ioc.1 (mem_filter.1 hp).1).2;omega
    rwa [hi] at h
   have hR:∀ (l:List (ℕ × ℕ × ℕ)) (s0:ℕ × z1 × z1 × ℕ × ℕ),
     z1.wf 10 s0.2.1→ z1.wf 12 s0.2.2.1 →
     let r1:=l.foldl (λ st (nu,sg,pr) ↦
      let nu2:=(nu*(q*q+q+1)+sg*q)/(q*q)
      let pe2:=pr*(q-1)/(q*q*q)
      let st1:=xE 10 12 q pref st pe2 nu2
      if q≤31 then
       let nu3:=(nu*(q^3+q^2+q+1)+sg*(q*q+q))/(q^3)
       let pe3:=pr/(q^3)
       xE 10 12 q pref st1 pe3 nu3
      else st1) s0
     z1.wf 10 r1.2.1∧z1.wf 12 r1.2.2.1 ∧
     x0 10 12 lbTree ubTree ubLast s2_tail r1-x0 10 12 lbTree ubTree ubLast s2_tail s0 ≤
      (l.map (λ (n,u,pr)↦ ((pr:R)/sR) *
       z4 S4 (λ r↦ E_q q r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r))).sum:=by
    intro l
    induction l with
    | nil=>intro s0 h1 h2;simp[h1,h2]
    | cons x xs ih_l =>
     intro s0 h1 h2;rcases x with ⟨n,u,pr⟩;simp only[QQ,List.map_cons,List.sum_cons];have n1:=t3 j2 j1 (by omega) (Qp 12) hc hn bz ca f4 a9 al s0 h1 h2
      (pr*(q-1)/(q*q*q)) ((n*(q*q+q+1)+u*q)/(q*q))
     dsimp only at n1;have hh:=q5 hc (n:=n) (u:=u) (pr:=pr);dsimp only at hh
     by_cases n4:q≤31
     ·rw[Qf n4] at hh ⊢
      have it:=t3 j2 j1 (by omega) (Qp 12) hc hn bz ca f4 a9 al _ n1.1 n1.2.1
       (pr/(q^3)) ((n*(q^3+q^2+q+1)+u*(q*q+q))/(q^3))
      dsimp only at it;have b6:=ih_l _ it.1 it.2.1;exact ⟨b6.1,b6.2.1,by linarith [n1.2.2,it.2.2,hh,b6.2.2]⟩
     ·rw[Qe n4] at hh ⊢
      have b6:=ih_l _ n1.1 n1.2.1;exact ⟨b6.1,b6.2.1,by linarith [n1.2.2,hh,b6.2.2]⟩
   have h1:=hR st1 st af n5;dsimp only at h1;set s1:=st1.foldl _ st;have hj:∀ q'∈rest,((pref*(q*q-1)/(q*q):ℕ):R)/sR ≤
     ∏ p∈(z0 13 (q' - 1)) \ rest.toFinset,(1-1/((p:R)^2)):=by
    intro q' m9;have a8:q< q':=bv.1 q' m9;have hP:=cw q' (by simp[m9])
    have hX:q∈(z0 13 (q' - 1)) \ rest.toFinset:=by
     simp only[mem_sdiff,List.mem_toFinset];have cv:=mem_Ioc.1 (mem_filter.1 hc).1;exact ⟨mem_filter.2 ⟨mem_Ioc.2 ⟨cv.1,by omega⟩,c1⟩,h6⟩
    have hy:(z0 13 (q' - 1)) \ (q :: rest).toFinset =
      ((z0 13 (q' - 1)) \ rest.toFinset).erase q:=by
     ext p;simp only[mem_sdiff,mem_erase,List.mem_toFinset,List.mem_cons,XC];exact ⟨λ ⟨h1,h2,h3⟩↦ ⟨h2,h1,h3⟩,λ ⟨h2,h1,h3⟩↦ ⟨h1,h2,h3⟩⟩
    rw[hy] at hP;have hz:∏ p∈(z0 13 (q' - 1)) \ rest.toFinset,(1-1/((p:R)^2)) =
      (1-1/((q:R)^2))*∏ p∈((z0 13 (q' - 1)) \ rest.toFinset).erase q,(1-1/((p:R)^2)) :=
     (XT _ _ hX).symm
    rw[hz];have j0:=Qb (zJ (pref*(q*q-1)) (q*q)) hs.le;have bf:(2:R)≤(q:R):=by exact_mod_cast c1.two_le
    have a5:(((pref*(q*q-1):ℕ):R)/((q*q:ℕ):R))/sR =
      (1-1/((q:R)^2))*((pref:R)/sR):=by
     rw[Nat.cast_mul,Qj (by have:=c1.two_le;nlinarith:1≤ q*q),Nat.cast_mul]
     push_cast;field_simp[(show (q:R)≠0 by linarith),hs.ne']
    rw[a5] at j0;have j3:0≤1-1/((q:R)^2):=by
     have:1/((q:R)^2)≤1:=by rw[Q7 (by nlinarith)];nlinarith
     linarith
    exact j0.trans (Qa hP j3)
   have b6:=ih s1 (pref*(q*q-1)/(q*q)) bv.2 (λ p hp↦ d5 p (by simp[hp]))
    (λ p hp a ha _↦ by
     have h1:=mem_Ioc.1 (mem_filter.1 ha).1;have h2:=mem_Ioc.1 (mem_filter.1 (d5 p (by simp[hp]))).1
     exact mem_filter.2 ⟨mem_Ioc.2 ⟨h1.1,by omega⟩,(mem_filter.1 ha).2⟩)
    hj h1.1 h1.2.1
   simp only[QQ,List.toFinset_cons];rw[QB (by simp[h6])]
   have hD:yE st1 (st.1,st.2.1,st.2.2.1,st.2.2.2.1,st.2.2.2.2,pref) q =
     (s1.1,s1.2.1,s1.2.2.1,s1.2.2.2.1,s1.2.2.2.2,pref*(q*q-1)/(q*q)):=rfl
   rw[hD];exact ⟨b6.1,b6.2.1,by linarith [h1.2.2,b6.2.2]⟩
 have p5:=hf ps13_100 (hv,h7,z1.zero 12,0,0) S_sc mf
  (λ q hq↦ by rw[<-g8];exact List.mem_toFinset.2 hq)
  (λ q hq p hp _↦ by
   have h1:=mem_Ioc.1 (mem_filter.1 hp).1;have m9 : q∈z0 13 100:=by rw[<-g8];exact List.mem_toFinset.2 hq
   have h2:=mem_Ioc.1 (mem_filter.1 m9).1;exact mem_filter.2 ⟨mem_Ioc.2 ⟨h1.1,by omega⟩,(mem_filter.1 hp).2⟩)
  (λ   q hq↦ by
   have hi:(z0 13 (q-1)) \ ps13_100.toFinset=∅:=by
    rw[g8];ext p;simp only[mem_sdiff,notMem_empty,iff_false,not_and,not_not];intro hp;have h1:=mem_Ioc.1 (mem_filter.1 hp).1;have m9 : q∈z0 13 100:=by rw[<-g8];exact List.mem_toFinset.2 hq
    have h2:=mem_Ioc.1 (mem_filter.1 m9).1;exact mem_filter.2 ⟨mem_Ioc.2 ⟨h1.1,by omega⟩,(mem_filter.1 hp).2⟩
   rw[hi,prod_empty,QR hs.ne'])
  fw.1 (z1.zero_wf 12)
 dsimp only at p5;rw[g8] at p5;generalize xw:ps13_100.foldl (yE st1) (hv,h7,z1.zero 12,0,0,S_sc)=c1Res at p5 ⊢;have hw:∑ q∈z0 13 100,(st1.map (λ (n,u,pr)↦ ((pr:R)/sR) *
    z4 S4 (λ r↦ E_q q r∧1≤((n:R)/dR)*g r+((u:R)/dR)*nu r))).sum =
   (st1.map (λ (n,u,pr)↦ ((pr:R)/sR)*C1 n u)).sum:=by
  induction st1 with
  | nil=>simp
  | cons x xs ih =>
   rcases x with ⟨n,u,pr⟩;simp only[List.map_cons,List.sum_cons,sum_add_distrib,<-Z8];linarith
 have hl:x0 10 12 lbTree ubTree ubLast s2_tail (hv,h7,z1.zero 12,0,0) =
   (hv:R)/sR +
   ∑ k∈range (2^10),((z1.get 10 h7 k:R)/sR)*((z1.get 10 lbTree k:R)/sR):=by
  unfold x0;rw[j4];simp
 refine ⟨p5.1,p5.2.1,?_⟩;linarith [p5.2.2,hl,fw.2,hw,hG,hb,h8]
lemma tD (d:ℕ) (hd:820<2^d) (lbTab:List ℕ)
  (gu:∀ k:ℕ,(lbTab.getD k 0:R)/sR≤ z4 (z0 13 4000) (xX k)) :
  z1.wf d (z1.ofList d 0 lbTab) ∧
  ∀ k:ℕ,k≤820→ (z1.get d (z1.ofList d 0 lbTab) k:R)/sR≤ z4 (z0 13 4000) (xX k) :=
 ⟨z1.ofList_wf d 0 lbTab,λ k hk↦ by
  rw[z1.get_ofList d 0 lbTab (by omega)];exact gu k⟩
lemma rS
  (cp:ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ × ℕ) (ps13_2200:List ℕ)
  (ubTab:List ℕ) (ubTree:z1) (demUB:ℕ × ℕ × z1)
  (rLo:List ℕ) (p1Lo:ℕ) (lbTree:z1)
  (lbPair:ℕ × ℕ × ℕ × z1 × z1 × ℕ × ℕ)
  (fv:z1.wf 12 demUB.2.2) (ai:z1.wf 12 ubTree) (et:z1.wf 10 lbTree)
  (iz:z1.wf 10 lbPair.2.2.2.1) (ka:z1.wf 12 lbPair.2.2.2.2.1)
  (ik:∀ mp∈({31,127}:E),
   ((rLo.head!*p1Lo/(mp*SQ_sc):ℕ):R)/sR≤ z4 (z0 13 4000) (zK mp))
  (mv:x0     10 12 lbTree ubTree ubTab.getLast! (zB (ps13_2200.filter (· > 100))+cp.1)
    (lbPair.1,lbPair.2.2.2.1,lbPair.2.2.2.2.1,lbPair.2.2.2.2.2.1,lbPair.2.2.2.2.2.2) +
    ((lbPair.2.1:R)/sR)*z4 (z0 13 4000) (zK 31) +
    ((lbPair.2.2.1:R)/sR)*z4 (z0 13 4000) (zK 127)≤ vM 4000) :
  (sY cp ps13_2200 ubTab rLo p1Lo lbTree lbPair
   (z1.zipDotCeil2 demUB.2.2 lbPair.2.2.2.2.1 ubTree 0 0):R)/sR≤ d_lim:=by
 have h5:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have ha:0<S_sc:=by unfold S_sc;norm_num
 unfold sY;dsimp only;set h0:=zB (ps13_2200.filter (· > 100))+cp.1;set g1:=lbPair.1;set m31:=lbPair.2.1;set m127:=lbPair.2.2.1;set h6:=lbPair.2.2.2.1;set h7:=lbPair.2.2.2.2.1;set h2:=lbPair.2.2.2.2.2.1;set h1:=lbPair.2.2.2.2.2.2;have h8:=z1.zipDotFloor_spec 10 h6 lbTree iz et 0;have h9:=(z1.zipDotCeil2_spec 12 demUB.2.2 h7 ubTree fv ka ai 0 0).2;have pv:((h2:R)/sR)*((ubTab.getLast! : R)/sR) ≤
   (z2 (h2*ubTab.getLast!) S_sc:R)/sR:=by
  have hc:=z8 (a:=h2*ubTab.getLast!) ha;rw[show ((h2:R)/sR)*((ubTab.getLast! : R)/sR) =
    (((h2*ubTab.getLast! : ℕ):R)/sR)/sR by rw[Nat.cast_mul];ring]
  exact Qb hc h5.le
 have oj:((h1:R)/sR)*((h0:R)/sR) ≤
   (z2 (h1*h0) S_sc:R)/sR:=by
  have hc:=z8 (a:=h1*h0) ha;rw[show ((h1:R)/sR)*((h0:R)/sR) =
    (((h1*h0:ℕ):R)/sR)/sR by rw[Nat.cast_mul];ring]
  exact Qb hc h5.le
 have sk:((m31*(rLo.head!*p1Lo/(31*SQ_sc))/S_sc:ℕ):R)/sR ≤
   ((m31:R)/sR)*z4 (z0 13 4000) (zK 31):=by
  have hd:=Qb (zJ (m31*(rLo.head!*p1Lo/(31*SQ_sc))) S_sc) h5.le;rw[show (((m31*(rLo.head!*p1Lo/(31*SQ_sc)):ℕ):R)/sR)/sR =
    ((m31:R)/sR)*(((rLo.head!*p1Lo/(31*SQ_sc):ℕ):R)/sR) by
   rw[Nat.cast_mul];ring] at hd
  exact hd.trans (Qa (ik 31 (by simp)) (by positivity))
 have rl:((m127*(rLo.head!*p1Lo/(127*SQ_sc))/S_sc:ℕ):R)/sR ≤
   ((m127:R)/sR)*z4 (z0 13 4000) (zK 127):=by
  have hd:=Qb (zJ (m127*(rLo.head!*p1Lo/(127*SQ_sc))) S_sc) h5.le;rw[show (((m127*(rLo.head!*p1Lo/(127*SQ_sc)):ℕ):R)/sR)/sR =
    ((m127:R)/sR)*(((rLo.head!*p1Lo/(127*SQ_sc):ℕ):R)/sR) by
   rw[Nat.cast_mul];ring] at hd
  exact hd.trans (Qa (ik 127 (by simp)) (by positivity))
 have qd:vM 4000≤ d_lim:=s3 4000;have qc:0≤ vM 4000:=by
  rw[u9 (by norm_num:13≤4000)]
  exact Z5 λ s↦ Qh (zE _ (λ p hp↦ (mem_filter.1 hp).2) s)
   (zF (λ p hp↦ (mem_filter.1 hp).2) _)
 set h3:=g1+(m31*(rLo.head!*p1Lo/(31*SQ_sc))/S_sc +
  m127*(rLo.head!*p1Lo/(127*SQ_sc))/S_sc)+z1.zipDotFloor h6 lbTree 0
 set h4:=z2 (h2*ubTab.getLast!) S_sc +
  (z1.zipDotCeil2 demUB.2.2 h7 ubTree 0 0).2 +
  z2 (h1*h0) S_sc
 by_cases hb:h4≤ h3
 ·rw[Qj hb,sub_div]
  unfold x0 at mv;simp only[Nat.cast_zero,zero_div,zero_add] at h8 h9;have pp:(h3:R)/sR =
    (g1:R)/sR +
    ((m31*(rLo.head!*p1Lo/(31*SQ_sc))/S_sc:ℕ):R)/sR +
    ((m127*(rLo.head!*p1Lo/(127*SQ_sc))/S_sc:ℕ):R)/sR +
    (z1.zipDotFloor h6 lbTree 0:R)/sR:=by
   dsimp only[h3];simp only[Nat.cast_add,add_div];ring
  have pu:(h4:R)/sR =
    (z2 (h2*ubTab.getLast!) S_sc:R)/sR +
    ((z1.zipDotCeil2 demUB.2.2 h7 ubTree 0 0).2:R)/sR +
    (z2 (h1*h0) S_sc:R)/sR:=by
   dsimp only[h4];simp only[Nat.cast_add,add_div]
  linarith
 ·have hz:h3-h4=0:=by omega
  rw[hz,Nat.cast_zero,zero_div];linarith
lemma evalAllFast_lb_sound:(evalAllFast.1:R)/sR≤ d_lim:=by
 have pj:(0:R)<(S_sc:R):=by unfold S_sc;norm_num
 have yc:0<S_sc:=by unfold S_sc;norm_num
 have bj:=xO 4000;have h5:=vG 4000;have hh:(zL 13 2200).Pairwise (· < ·):=v5;have h8:(zL 13 2200).toFinset=z0 13 2200:=v4 (by omega) (by omega)
 have hC:=wP (lo:=13) (hi:=2200) (by omega) (by omega)
 have ho:(zL 13 2200).Nodup:=hh.imp (λ h↦ ne_of_lt h);have hy:(zL 13 2200).reverse.Nodup:=Xo.2 ho;have hw:(zL 13 2200).reverse.Pairwise (· > ·):=Xe.2 hh;have hx:∀ p∈(zL 13 2200).reverse,p.Prime∧13< p∧p≤2200:=fun p hp=>by
  have hm:=(hC.2 p).1 (Xu.1 hp);exact ⟨hm.1,hm.2.1,hm.2.2⟩
 have hn:=tA hy hw hx;have ht:(zL 13 2200).reverse.toFinset=z0 13 2200:=by rw[List.toFinset_reverse,h8]
 dsimp only at bj h5 hn;rw[ht] at hn;unfold evalAllFast;dsimp only;generalize pd:y3=cp at bj h5 ⊢;generalize op:xU cp 1 v8 []=qtAll at h5 ⊢;generalize os:zL 13 2200=ps13_2200 at hh ho h8 hC hn ⊢;generalize ma:ps13_2200.reverse.foldl
  (λ (r,o) p↦ yC (xF p 12000) (p*(p-1)) (p-1) (p*p) (xB p 12000) r o)
  ([S_sc],(0:ℕ))=rHiPair at hn ⊢
 have hg:(qtAll.take 35).length=35:=by simp[h5.1]
 have hu:∀ d∈Icc (1:ℕ) 35,
   z4 (z0 2200 4000) (λ r↦ Squarefree r∧exp ((d:R)/12000)≤ g r) ≤
    ((qtAll.take 35)[d-1]! : R)/qR:=by
  intro d hd;simp only[mem_Icc] at hd;have a5:(qtAll.take 35)[d-1]! = qtAll[d-1]!:=by
   simp only[List.getElem!_eq_getElem?_getD,List.getElem?_take_of_lt (by omega:d-1<35)]
  rw[a5];exact h5.2 d (mem_Icc.2 ⟨hd.1,by omega⟩)
 have hE:z4 (z0 2200 4000) (λ r↦ Squarefree r∧exp ((36:R)/12000)≤ g r) ≤
   (qtAll.getLast! : R)/qR:=by
  rw[wW!_eq (by omega),h5.1];exact h5.2 36 (by simp)
 have h7:=uJ (by norm_num:2200≤4000) hn.1 hn.2.1 hn.2.2 hg hu hE
 dsimp only at h7;generalize gh:x7 rHiPair.1 rHiPair.2 (qtAll.take 35) qtAll.getLast! = ubTab at h7 ⊢;have h9:=vD 12 4000 (by norm_num) ubTab.getLast! ubTab h7.2.1
 generalize fc:z1.ofList 12 ubTab.getLast! ubTab=ubTree at h9 ⊢;have hf:z4 (z0 13 4000) (λ r↦ Squarefree r∧exp ((2460:R)/12000)≤ g r) ≤
   (ubTab.getLast! : R)/sR:=by
  have h1:=h7.2.1 2460 (Qp 2460)
  by_cases a8:2460< ubTab.length
  ·have a5:ubTab.length=2461:=by omega
   have dq:ubTab.getD 2460 ubTab.getLast! = ubTab.getLast!:=by
    rw[wW!_eq (by omega),a5]
    simp only[List.getD_eq_getElem?_getD,List.getElem!_eq_getElem?_getD,
     List.getElem?_eq_getElem (by omega:2460< ubTab.length)];rfl
   rwa [dq] at h1
  ·have dq:ubTab.getD 2460 ubTab.getLast! = ubTab.getLast!:=by
    rw[List.getD_eq_getElem?_getD,List.getElem?_eq_none (by omega)];rfl
   rwa [dq] at h1
 have hs:∑ p∈z0 100 4000,(1:R)/((p:R)^2) ≤
   ((zB (ps13_2200.filter (· > 100))+cp.1:ℕ):R)/sR:=by
  have k4:z0 100 4000=z0 100 2200 ∪ z0 2200 4000:=by
   ext p;simp only[z0,mem_union,mem_filter,mem_Ioc];constructor
   ·rintro ⟨⟨h1,h2⟩,hp⟩;by_cases h:p≤2200;left;exact ⟨⟨h1,h⟩,hp⟩;right;exact ⟨⟨by omega,h2⟩,hp⟩
   ·rintro (⟨⟨h1,h2⟩,hp⟩ | ⟨⟨h1,h2⟩,hp⟩) <;> exact ⟨⟨by omega,by omega⟩,hp⟩
  have dt:Disjoint (z0 100 2200) (z0 2200 4000):=Qm.2 λ p h1 h2↦ by
   have a:=(mem_Ioc.1 (mem_filter.1 h1).1).2;have b:=(mem_Ioc.1 (mem_filter.1 h2).1).1;omega
  have hr:(ps13_2200.filter (· > 100)).toFinset=z0 100 2200:=by
   ext p;simp only[List.mem_toFinset,List.mem_filter,QF];rw[<-List.mem_toFinset,h8];simp only[z0,mem_filter,mem_Ioc];constructor
   ·rintro ⟨⟨⟨h1,h2⟩,hp⟩,h3⟩;exact ⟨⟨by omega,by omega⟩,hp⟩
   ·rintro ⟨⟨h1,h2⟩,hp⟩;exact ⟨⟨⟨by omega,by omega⟩,hp⟩,by omega⟩
  have h1:=wN (ho.filter (· > 100)) (λ p hp↦ by
   have h2:=(List.mem_filter.1 hp).2;rw[QF] at h2;omega)
  rw[hr] at h1;rw[k4,sum_union dt,Nat.cast_add,add_div];linarith [bj.1]
 set h0:=ps13_2200.filter (·≤800);set h6:=h0.filter (·≤100);have hj:h0.Pairwise (· < ·):=hh.filter _;have hA:h0.Nodup:=hj.imp (λ h↦ ne_of_lt h);have hl:h0.toFinset=z0 13 800:=by
  ext p;simp only[h0,List.mem_toFinset,List.mem_filter,QF];rw[<-List.mem_toFinset,h8];simp only[z0,mem_filter,mem_Ioc];constructor
  ·rintro ⟨⟨⟨h1,h2⟩,hp⟩,h3⟩;exact ⟨⟨by omega,by omega⟩,hp⟩
  ·rintro ⟨⟨h1,h2⟩,hp⟩;exact ⟨⟨⟨by omega,by omega⟩,hp⟩,by omega⟩
 have hB:h6.Pairwise (· < ·):=hj.filter _;have hv:h6.toFinset=z0 13 100:=by
  ext p;simp only[h6,List.mem_toFinset,List.mem_filter,QF];rw[<-List.mem_toFinset,hl];simp only[z0,mem_filter,mem_Ioc];constructor
  ·rintro ⟨⟨⟨h1,h2⟩,hp⟩,h3⟩;exact ⟨⟨by omega,by omega⟩,hp⟩
  ·rintro ⟨⟨h1,h2⟩,hp⟩;exact ⟨⟨⟨by omega,by omega⟩,hp⟩,by omega⟩
 have hb:=rI (Xo.2 hA) (Xe.2 hj) (λ p hp↦ by
  have hm:=List.mem_filter.1 (Xu.1 hp);have hD:p∈z0 13 2200:=by rw[<-h8];exact List.mem_toFinset.2 hm.1
  simp only[z0,mem_filter,mem_Ioc,QF] at hm hD;exact ⟨hD.2,hD.1.1,hm.2⟩)
 dsimp only at hb;rw[List.toFinset_reverse,hl] at hb;generalize tt:h0.reverse.foldl _ [S_sc]=rLo at hb ⊢;have h4:=r3 hb.1 hb.2.1 (λ k hk↦ by
  have h:=hb.2.2 k hk;refine h.trans (le_of_eq (zM (λ p hp↦ (mem_filter.1 hp).2) λ m _↦ ?_));refine and_congr_left' ?_;unfold yB;constructor
  ·intro ha q hq;exact ha q (by simp only[z0,mem_filter,mem_Ioc] at hq ⊢;exact ⟨⟨hq.1.1,by omega⟩,hq.2⟩) (mem_Ioc.1 (mem_filter.1 hq).1).2
  ·intro ha q hq c0;exact ha q (by simp only[z0,mem_filter,mem_Ioc] at hq ⊢;exact ⟨⟨hq.1.1,c0⟩,hq.2⟩))
 dsimp only at h4;generalize xn:x4=ltPair at h4 ⊢;generalize ro:xC rLo ltPair.1=lbTab at h4 ⊢;have hc:=tD 10 (by norm_num) lbTab h4.2.1
 generalize py:z1.ofList 10 0 lbTab=lbTree at hc ⊢;have he:=uL hB hv hc.2 h4.2.2.1 h9.2 hf hs;dsimp only at he;generalize fu:yX cp.1 ps13_2200=demUB;have hz:=tH cp.1 ps13_2200 demUB fu;generalize rp:yY h6=lbPair at he ⊢;exact rS cp ps13_2200 ubTab ubTree demUB rLo ltPair.2 lbTree lbPair
  hz h9.1 hc.1 he.1 he.2.1 h4.2.2.2 he.2.2
end Soundness5H
end OEISA307823

set_option maxHeartbeats 8000000 in
set_option maxRecDepth 2000000 in
theorem check_all : OEISA307823.checkPair OEISA307823.evalAllFast = true := by decide +kernel

lemma solution_of_bounds (ev : ℕ × ℕ) (eu : OEISA307823.checkPair ev = true)
    (cy : (ev.1 : ℝ) / (OEISA307823.S_sc : ℝ) ≤ OEISA307823.d_lim)
    (zo : OEISA307823.d_lim ≤ (ev.2 : ℝ) / (OEISA307823.S_sc : ℝ)) :
    type_of% @OMA.S_oeis_a307823.main := by
  unfold OEISA307823.checkPair at eu
  simp only [Bool.and_eq_true, QF] at eu
  refine ⟨OEISA307823.d_lim, ?_, ?_, OEISA307823.tendsto_a_div_ten_pow⟩
  · have h1 : (809 : ℝ) / 10000 ≤ (ev.1 : ℝ) / (OEISA307823.S_sc : ℝ) := by
      unfold OEISA307823.S_sc
      rw [div_le_div_iff₀ (by norm_num) (by norm_num)]
      have : (80900000000 : ℝ) ≤ (ev.1 : ℝ) := by exact_mod_cast eu.1
      push_cast; linarith
    linarith
  · have h2 : (ev.2 : ℝ) / (OEISA307823.S_sc : ℝ) < (810 : ℝ) / 10000 := by
      unfold OEISA307823.S_sc
      rw [div_lt_div_iff₀ (by norm_num) (by norm_num)]
      have : (ev.2 : ℝ) < (81000000000 : ℝ) := by exact_mod_cast eu.2
      push_cast; linarith
    linarith

theorem OMA.solution : type_of% @OMA.S_oeis_a307823.main :=
  solution_of_bounds OEISA307823.evalAllFast check_all
    OEISA307823.evalAllFast_lb_sound OEISA307823.evalAllFast_ub_sound
