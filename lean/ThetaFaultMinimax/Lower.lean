import ThetaFaultMinimax.Model
namespace ThetaFaultMinimax
noncomputable section

theorem lower {l m : ℕ} {s K : ℝ} {a : Fin l → ℝ} {b c : Fin m → ℝ}
    (hl : 2 ≤ (l : ℝ)) (hm : 2 ≤ (m : ℝ)) (_hs : 0 < s)
    (hss : s^2 = l*((l : ℝ)-1)) (ha : pos a) (hb : pos b) (hc : pos c)
    (budget : mass a + mass b + mass c = s+m) (h : robust a b c K) :
    s+m ≤ K ∧ (K ≤ s+m → mass a = s) := by
  have hp : 0 < (m : ℝ) := by linarith
  have hx := (positive (show 0 < (l : ℝ) by linarith) ha).1
  have e := average (by linarith : 1 ≤ (l : ℝ)) hp hp ha hb hc h.1 m
  rw [← hss] at e
  have f : (m : ℝ)^2 * (mass b/m^2 + mass c/m^2) = mass b + mass c := by
    field_simp
  rw [f] at e
  have g : (mass a-s)^2 ≤ (K-(s+m))*mass a := by
    have j : s^2/mass a ≤ K - (2*m-(mass b+mass c)) := by linarith
    rw [div_le_iff₀ hx] at j
    nlinarith [congrArg (fun x => x*mass a) budget]
  constructor
  · exact sub_nonneg.mp (nonneg_of_mul_nonneg_left ((sq_nonneg _).trans g) hx)
  · intro hk
    nlinarith [mul_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr hk) hx.le]

theorem gap {L M s : ℝ} (hm : 2 ≤ M) (hl : M ≤ L) (hu : L ≤ 2*M-2)
    (hs : 0 < s) (hss : s^2 = L*(L-1)) :
    s+M < 2*(M-1) + 2*M*(L+1/2)/(L+1/2+2*M) := by
  have h : s < L-1/2 := by nlinarith
  apply lt_trans (add_lt_add_left h M)
  rw [← sub_lt_iff_lt_add', lt_div_iff₀ (by linarith)]
  nlinarith [(mul_nonneg (show 0 ≤ 2*M-2-L by linarith) (show 0 ≤ L+M by linarith))]

theorem strict_short {l m : ℕ} {s K : ℝ} {a : Fin l → ℝ} {b c : Fin m → ℝ}
    (hm : 2 ≤ (m : ℝ)) (hl : (m : ℝ) ≤ l) (hu : (l : ℝ) ≤ 2*m-2)
    (hs : 0 < s) (hss : s^2 = l*((l : ℝ)-1)) (ha : pos a) (hb : pos b) (hc : pos c)
    (budget : mass a + mass b + mass c = s+m) (h : robust a b c K) :
    s+m < K := by
  by_contra! hk
  have hx := (lower (hm.trans hl) hm hs hss ha hb hc budget h).2 hk
  have hyz : mass b + mass c = m := by linarith
  have hp : 0 < (m : ℝ) := by linarith
  have hL := hp.trans_le hl
  have hy := (positive hp hb).1
  have hz := (positive hp hc).1
  let T := (l : ℝ)+1/2
  have ht : 0 < T := by unfold T; positivity
  let v := 2*m*T/(T+2*m)
  have hy' := average (by linarith : 1 ≤ (m : ℝ)) hL hp hb ha hc h.2.1 v
  have hz' := average (by linarith : 1 ≤ (m : ℝ)) hL hp hc ha hb h.2.2 v
  rw [hx] at hy' hz'
  have stubs (x : ℝ) (h : 0 < x) : 4*(m-1 : ℝ) - 4*((m : ℝ)-1)/m*x ≤ m*((m : ℝ)-1)/x := by
    field_simp
    nlinarith only [mul_nonneg (show 0 ≤ (m : ℝ)-1 by linarith) (sq_nonneg (2*x-m))]
  have ht' : s/(l : ℝ)^2 ≤ 1/T := by
    field_simp
    unfold T
    nlinarith [mul_le_mul_of_nonneg_right (show s ≤ (l : ℝ)-1/2 by nlinarith) ht.le]
  have eq : v^2*(2*(1/T)+(m : ℝ)/m^2) = 2*v := by
    unfold v
    field_simp
    ring
  have j := mul_le_mul_of_nonneg_left ht' (sq_nonneg v)
  have u := congrArg (fun x => 4*((m : ℝ)-1)/m*x) hyz
  have w := congrArg (fun x => v^2*(x/(m : ℝ)^2)) hyz
  rw [add_div] at w
  have r : 4*((m : ℝ)-1)/m*m = 4*((m : ℝ)-1) := by field_simp
  have g : s+m < 2*((m : ℝ)-1)+v := gap hm hl hu hs hss
  linarith only [hy',hz',stubs _ hy,stubs _ hz,eq,j,u,w,r,g,hk]
end
end ThetaFaultMinimax
