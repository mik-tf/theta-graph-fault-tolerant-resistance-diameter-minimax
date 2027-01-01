import ThetaFaultMinimax.Lower
import ThetaFaultMinimax.Upper
namespace ThetaFaultMinimax

theorem minimax {l m : ℕ} {s : ℝ} (hm : 2 ≤ m) (hl : 2*m-1 ≤ l)
    (hs : 0 < s) (hss : s^2 = l*((l : ℝ)-1)) :
    IsLeast {F : ℝ | ∃ (a : Fin l → ℝ) (b c : Fin m → ℝ) (K : ℝ),
      pos a ∧ pos b ∧ pos c ∧ mass a + mass b + mass c = s+m ∧
      robust a b c K ∧ F = (s+m)*K} ((s+m)^2) := by
  have hL : 2 ≤ (l : ℝ) := by exact_mod_cast (show 2 ≤ l by omega)
  have hM : 2 ≤ (m : ℝ) := by exact_mod_cast hm
  constructor
  · obtain ⟨e,h⟩ := attainment hm hl hs hss
    exact ⟨fun _ => s/l,fun _ => 1/2,fun _ => 1/2,s+m, fun _ => div_pos hs (by linarith), fun _ => by norm_num,
      fun _ => by norm_num, e,h,pow_two _⟩
  · rintro _ ⟨a,b,c,K,ha,hb,hc,e,h,rfl⟩
    rw [pow_two]
    exact mul_le_mul_of_nonneg_left (lower hL hM hs hss ha hb hc e h).1 (by positivity)

end ThetaFaultMinimax
