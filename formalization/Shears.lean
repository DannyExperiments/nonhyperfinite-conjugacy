import Mathlib.Tactic
namespace TorusShears

def X (v : ℝ × ℝ) := |v.2| < |v.1|
def Y (v : ℝ × ℝ) := |v.1| < |v.2|
def U (k : ℤ) (v : ℝ × ℝ) := (v.1+2*(k:ℝ)*v.2,v.2)
def V (k : ℤ) (v : ℝ × ℝ) := (v.1,v.2+2*(k:ℝ)*v.1)

lemma jump (k : ℤ) (hk : k ≠ 0) (a b : ℝ) (h : |a| < |b|) : |b| < |a+2*(k:ℝ)*b| := by
  have hk' : (1:ℝ) ≤ |(k:ℝ)| := by
    rcases lt_or_gt_of_ne hk with hneg | hpos
    · rw [abs_of_neg (by exact_mod_cast hneg)]
      exact_mod_cast (show 1 ≤ -k by omega)
    · rw [abs_of_pos (by exact_mod_cast hpos)]
      exact_mod_cast (show 1 ≤ k by omega)
  have t := abs_add_le (a+2*(k:ℝ)*b) (-a)
  rw [show a + 2 * (k:ℝ)*b + -a = 2*(k:ℝ)*b by ring, abs_neg, abs_mul, abs_mul, abs_of_pos (show (0:ℝ)<2 by norm_num)] at t
  nlinarith [mul_nonneg (sub_nonneg.mpr hk') (abs_nonneg b)]

theorem U_sends {k v} (hk : k≠0) (h : Y v) : X (U k v) := jump k hk _ _ h
theorem V_sends {k v} (hk : k≠0) (h : X v) : Y (V k v) := jump k hk _ _ h

/-- Apply a succession of nonzero shear powers, alternating horizontal and
vertical. Appending two syllables of either kind preserves its receiving cone. -/
def pairs : List (ℤ × ℤ) → (ℝ × ℝ) → (ℝ × ℝ)
  | [],v => v
  | (j,k)::tail,v => pairs tail (U k (V j v))

theorem pairs_stay (p : List (ℤ × ℤ)) (valid : ∀ a ∈ p, a.1≠0 ∧ a.2≠0)
    (v) (hv : X v) : X (pairs p v) := by
  induction p generalizing v with
  | nil => exact hv
  | cons a t ih =>
    rcases a with ⟨j,k⟩
    have h := valid (j,k) (by simp)
    exact ih (by grind) _ (U_sends h.2 (V_sends h.1 hv))

theorem odd_word_moves (k : ℤ) (hk : k ≠ 0) (p : List (ℤ × ℤ))
    (valid : ∀ a ∈ p, a.1≠0 ∧ a.2≠0) (v) (hv : Y v) :
    pairs p (U k v) ≠ v := by
  have hx := pairs_stay p valid _ (U_sends hk hv)
  intro eq
  rw [eq] at hx
  exact (lt_asymm hv hx)
end TorusShears
#print axioms TorusShears.odd_word_moves
