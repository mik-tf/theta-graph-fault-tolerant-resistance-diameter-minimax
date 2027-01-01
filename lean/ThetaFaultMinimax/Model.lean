import Mathlib

namespace ThetaFaultMinimax
noncomputable section
open Finset

def mass {n : ℕ} (a : Fin n → ℝ) := ∑ i, a i
def series {n : ℕ} (a : Fin n → ℝ) := ∑ i, 1 / a i
def par (x y : ℝ) := x*y/(x+y)
def arc (C r : ℝ) := r*(C-r)/C
def initialR {n : ℕ} (a : Fin n → ℝ) (j : ℕ) :=
  ∑ i : Fin n, if i.val < j then 1 / a i else 0

def vertex {p q : ℕ} (b : Fin p → ℝ) (c : Fin q → ℝ) (r : ℝ) : Prop :=
  (∃ j : ℕ, j ≤ p ∧ r = initialR b j) ∨
  (∃ j : ℕ, j ≤ q ∧ r = series b + initialR c j)

def cuts {n p q : ℕ} (a : Fin n → ℝ) (b : Fin p → ℝ) (c : Fin q → ℝ) (K : ℝ) : Prop :=
  ∀ f : Fin n,
    let S := series a - 1 / a f
    let C := series b + series c
    S + par (series b) (series c) ≤ K ∧
    ∀ r : ℝ, vertex b c r →
      initialR a f.val + arc C r ≤ K ∧
      S - initialR a f.val + arc C |r - series b| ≤ K ∧
      ∀ t : ℝ, vertex b c t → arc C |r-t| ≤ K

def robust {l m : ℕ} (a : Fin l → ℝ) (b c : Fin m → ℝ) (K : ℝ) : Prop :=
  cuts a b c K ∧ cuts b a c K ∧ cuts c a b K

def pos {n : ℕ} (a : Fin n → ℝ) := ∀ i, 0 < a i

theorem series_bound {n : ℕ} {a : Fin n → ℝ} (ha : pos a) (t : ℝ) :
    2*n*t - t^2*mass a ≤ series a := by
  have h : ∀ i, 2*t - t^2*a i ≤ 1 / a i := by
    intro i
    rw [le_div_iff₀ (ha i)]
    nlinarith [sq_nonneg (1-t*a i)]
  have e := sum_le_sum (s := univ) (fun i _ => h i)
  simp only [sum_sub_distrib, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul,
    ← mul_sum] at e
  unfold mass series
  linarith

theorem positive {n : ℕ} {a : Fin n → ℝ} (hn : 0 < (n : ℝ)) (ha : pos a) :
    0 < mass a ∧ 0 < series a := by
  have : NeZero n := ⟨by exact_mod_cast hn.ne'⟩
  exact ⟨sum_pos (fun i _ => ha i) univ_nonempty,
    sum_pos (fun i _ => one_div_pos.mpr (ha i)) univ_nonempty⟩

theorem parallel_bound {p q : ℕ} {b : Fin p → ℝ} {c : Fin q → ℝ}
    (hp : 0 < (p : ℝ)) (hq : 0 < (q : ℝ)) (hb : pos b) (hc : pos c) (v : ℝ) :
    2*v - v^2*(mass b/p^2 + mass c/q^2) ≤ par (series b) (series c) := by
  have aux {n : ℕ} {a : Fin n → ℝ} (hn : 0 < (n : ℝ)) (ha : pos a) :
      1 / series a ≤ mass a/n^2 := by
    obtain ⟨hx,hy⟩ := positive hn ha
    have e := series_bound ha (n/mass a)
    field_simp at e ⊢
    nlinarith
  have h := add_le_add (aux hp hb) (aux hq hc)
  have h1 := (positive hp hb).2
  have h2 := (positive hq hc).2
  apply le_trans (sub_le_sub_left (mul_le_mul_of_nonneg_left h (sq_nonneg v)) (2*v))
  unfold par
  field_simp
  nlinarith only [sq_nonneg (series b * series c - v*(series b + series c))]

theorem average {n p q : ℕ} {a : Fin n → ℝ} {b : Fin p → ℝ} {c : Fin q → ℝ}
    {K : ℝ} (hn : 1 ≤ (n : ℝ)) (hp : 0 < (p : ℝ)) (hq : 0 < (q : ℝ))
    (ha : pos a) (hb : pos b) (hc : pos c) (h : cuts a b c K) (v : ℝ) :
    n*((n : ℝ)-1)/mass a + (2*v - v^2*(mass b/p^2 + mass c/q^2)) ≤ K := by
  have hn' : 0 < (n : ℝ) := by linarith
  have hx := (positive hn' ha).1
  have e := sum_le_sum (s := univ) (fun i _ => (h i).1)
  simp only [sum_add_distrib, sum_sub_distrib, sum_const, card_univ, Fintype.card_fin,
    nsmul_eq_mul] at e
  have g : (n : ℝ)^2 / mass a ≤ series a := by
    have z := series_bound ha (n/mass a)
    field_simp at z ⊢
    linarith
  have j : n*((n : ℝ)-1)/mass a * n ≤ (n-1 : ℝ)*series a := by
    convert mul_le_mul_of_nonneg_left g (sub_nonneg.mpr hn) using 1
    ring
  apply le_of_mul_le_mul_left _ hn'
  have z := mul_le_mul_of_nonneg_left (parallel_bound hp hq hb hc v) hn'.le
  unfold series at *
  linarith only [e,j,z]

theorem cycle_bound {C : ℝ} (h : 0 < C) (r : ℝ) : arc C r ≤ C/4 := by
  unfold arc
  rw [div_le_iff₀ h]
  nlinarith [sq_nonneg (C-2*r)]

end
end ThetaFaultMinimax
