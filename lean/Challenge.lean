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
    2*n*t - t^2*mass a ≤ series a := by sorry

theorem positive {n : ℕ} {a : Fin n → ℝ} (hn : 0 < (n : ℝ)) (ha : pos a) :
    0 < mass a ∧ 0 < series a := by sorry

theorem parallel_bound {p q : ℕ} {b : Fin p → ℝ} {c : Fin q → ℝ}
    (hp : 0 < (p : ℝ)) (hq : 0 < (q : ℝ)) (hb : pos b) (hc : pos c) (v : ℝ) :
    2*v - v^2*(mass b/p^2 + mass c/q^2) ≤ par (series b) (series c) := by sorry

theorem average {n p q : ℕ} {a : Fin n → ℝ} {b : Fin p → ℝ} {c : Fin q → ℝ}
    {K : ℝ} (hn : 1 ≤ (n : ℝ)) (hp : 0 < (p : ℝ)) (hq : 0 < (q : ℝ))
    (ha : pos a) (hb : pos b) (hc : pos c) (h : cuts a b c K) (v : ℝ) :
    n*((n : ℝ)-1)/mass a + (2*v - v^2*(mass b/p^2 + mass c/q^2)) ≤ K := by sorry

theorem cycle_bound {C : ℝ} (h : 0 < C) (r : ℝ) : arc C r ≤ C/4 := by sorry

theorem lower {l m : ℕ} {s K : ℝ} {a : Fin l → ℝ} {b c : Fin m → ℝ}
    (hl : 2 ≤ (l : ℝ)) (hm : 2 ≤ (m : ℝ)) (_hs : 0 < s)
    (hss : s^2 = l*((l : ℝ)-1)) (ha : pos a) (hb : pos b) (hc : pos c)
    (budget : mass a + mass b + mass c = s+m) (h : robust a b c K) :
    s+m ≤ K ∧ (K ≤ s+m → mass a = s) := by sorry

theorem gap {L M s : ℝ} (hm : 2 ≤ M) (hl : M ≤ L) (hu : L ≤ 2*M-2)
    (hs : 0 < s) (hss : s^2 = L*(L-1)) :
    s+M < 2*(M-1) + 2*M*(L+1/2)/(L+1/2+2*M) := by sorry

theorem strict_short {l m : ℕ} {s K : ℝ} {a : Fin l → ℝ} {b c : Fin m → ℝ}
    (hm : 2 ≤ (m : ℝ)) (hl : (m : ℝ) ≤ l) (hu : (l : ℝ) ≤ 2*m-2)
    (hs : 0 < s) (hss : s^2 = l*((l : ℝ)-1)) (ha : pos a) (hb : pos b) (hc : pos c)
    (budget : mass a + mass b + mass c = s+m) (h : robust a b c K) :
    s+m < K := by sorry

theorem upper_cut {n p q : ℕ} {a : Fin n → ℝ} {b : Fin p → ℝ} {c : Fin q → ℝ}
    {K : ℝ} (ha : pos a) (hc : 0 < series b + series c)
    (h : ∀ f, series a - 1/a f + (series b + series c)/4 ≤ K) : cuts a b c K := by sorry

theorem cutoff {l m : ℕ} (hm : 2 ≤ m) (hl : 2*m-1 ≤ l) :
    6*(m : ℝ)-8 < 3*(l : ℝ)-4 := by sorry

theorem attainment {l m : ℕ} {s : ℝ} (hm : 2 ≤ m) (hl : 2*m-1 ≤ l)
    (hs : 0 < s) (hss : s^2 = l*((l : ℝ)-1)) :
    mass (fun _ : Fin l => s/l) + mass (fun _ : Fin m => (1:ℝ)/2) + mass (fun _ : Fin m => (1:ℝ)/2) = s+m ∧
    robust (fun _ : Fin l => s/l) (fun _ : Fin m => (1:ℝ)/2) (fun _ : Fin m => (1:ℝ)/2) (s+m) := by sorry

theorem minimax {l m : ℕ} {s : ℝ} (hm : 2 ≤ m) (hl : 2*m-1 ≤ l)
    (hs : 0 < s) (hss : s^2 = l*((l : ℝ)-1)) :
    IsLeast {F : ℝ | ∃ (a : Fin l → ℝ) (b c : Fin m → ℝ) (K : ℝ),
      pos a ∧ pos b ∧ pos c ∧ mass a + mass b + mass c = s+m ∧
      robust a b c K ∧ F = (s+m)*K} ((s+m)^2) := by sorry

end
end ThetaFaultMinimax
