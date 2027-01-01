import ThetaFaultMinimax.Model
namespace ThetaFaultMinimax
noncomputable section
open Finset

theorem upper_cut {n p q : ℕ} {a : Fin n → ℝ} {b : Fin p → ℝ} {c : Fin q → ℝ}
    {K : ℝ} (ha : pos a) (hc : 0 < series b + series c)
    (h : ∀ f, series a - 1/a f + (series b + series c)/4 ≤ K) : cuts a b c K := by
  intro f
  have hi : 0 ≤ initialR a f.val := by
    apply sum_nonneg
    intro i _
    split
    · exact (one_div_pos.mpr (ha i)).le
    · exact le_rfl
  have hj : initialR a f.val ≤ series a - 1/a f := by
    rw [le_sub_iff_add_le]
    have e : (∑ i : Fin n, if i = f then 1 / a i else 0) = 1 / a f := by simp
    rw [← e]
    unfold initialR series
    rw [← sum_add_distrib]
    apply sum_le_sum
    intro i _
    by_cases z : i = f
    · simp [z]
    · simp only [ite_eq_right z,add_zero]
      split
      · exact le_rfl
      · exact (one_div_pos.mpr (ha i)).le
  have hp := cycle_bound hc (series b)
  unfold arc at hp
  rw [add_sub_cancel_left] at hp
  change par (series b) (series c) ≤ _ at hp
  refine ⟨(add_le_add le_rfl hp).trans (h f), ?_⟩
  intro r _
  refine ⟨(add_le_add hj (cycle_bound hc r)).trans (h f), ?_, ?_⟩
  · exact (add_le_add (sub_le_self _ hi) (cycle_bound hc _)).trans (h f)
  · intro t _
    exact (cycle_bound hc _).trans ((le_add_of_nonneg_left (hi.trans hj)).trans (h f))

theorem cutoff {l m : ℕ} (hm : 2 ≤ m) (hl : 2*m-1 ≤ l) :
    6*(m : ℝ)-8 < 3*(l : ℝ)-4 := by
  have h : 2*(m : ℝ) ≤ l+1 := by exact_mod_cast (show 2*m ≤ l+1 by omega)
  linarith

theorem attainment {l m : ℕ} {s : ℝ} (hm : 2 ≤ m) (hl : 2*m-1 ≤ l)
    (hs : 0 < s) (hss : s^2 = l*((l : ℝ)-1)) :
    let a := fun _ : Fin l => s/l
    let b := fun _ : Fin m => (1:ℝ)/2
    mass a + mass b + mass b = s+m ∧ robust a b b (s+m) := by
  intro a b
  have hp : 0 < (m : ℝ) := by exact_mod_cast (show 0 < m by omega)
  have hL : 2 ≤ (l : ℝ) := by exact_mod_cast (show 2 ≤ l by omega)
  have hL' : 0 < (l : ℝ) := by linarith
  have ha : pos a := fun _ => div_pos hs hL'
  have hb : pos b := fun _ => by norm_num [b]
  have A : series a = (l : ℝ)^2/s := by
    simp [series,a]
    field_simp
  have B : series b = 2*m := by simp [series,b]; ring
  have short : cuts b a b (s+m) := by
    apply upper_cut hb (by rw [A,B]; positivity)
    intro f
    rw [A,B]
    change 2*(m : ℝ) - 1/(1/2) + _ ≤ _
    have u : s < l := by nlinarith
    have z := mul_lt_mul_of_pos_right (cutoff hm hl) hs
    have w := mul_lt_mul_of_pos_left u (show 0 < 3*(l : ℝ)-4 by linarith)
    field_simp
    nlinarith
  refine ⟨?_, ?_,short,short⟩
  · simp [mass,a,b]
    field_simp
    ring
  · apply upper_cut ha (by rw [B]; positivity)
    intro f
    rw [A,B]
    change (l : ℝ)^2/s - 1/(s/l) + _ ≤ _
    field_simp
    nlinarith
end
end ThetaFaultMinimax
