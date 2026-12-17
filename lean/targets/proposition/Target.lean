import Mathlib.Algebra.MvPolynomial.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Nat.Choose.Basic

open scoped BigOperators


abbrev WirdaneBivariate := MvPolynomial (Fin 2) ℕ

noncomputable def wirdaneQ : WirdaneBivariate := MvPolynomial.X 0

noncomputable def wirdaneP : WirdaneBivariate := MvPolynomial.X 1

/-- Definition 5.1 for a positive row, with the diagonal convention of Remark 2.3. -/
noncomputable def wirdaneBivariateRow (n : ℕ) (previous : ℕ → WirdaneBivariate) :
    ℕ → WirdaneBivariate
  | 0 => wirdaneQ ^ n.choose 2
  | k + 1 =>
      if k + 1 < n then
        wirdaneBivariateRow n previous k +
          wirdaneQ ^ (n - (k + 1) - 1) * wirdaneP ^ (k + 1) * previous (k + 1)
      else if k + 1 = n then
        wirdaneBivariateRow n previous k
      else 0

noncomputable def wirdaneBivariateTriangle : ℕ → (ℕ → WirdaneBivariate)
  | 0 => fun k => if k = 0 then 1 else 0
  | n + 1 => wirdaneBivariateRow (n + 1) (wirdaneBivariateTriangle n)

def wirdaneAvoids312 {n : ℕ} (π : Equiv.Perm (Fin n)) : Prop :=
  ∀ i j l : Fin n, i < j → j < l → ¬ (π j < π l ∧ π l < π i)

instance {n : ℕ} (π : Equiv.Perm (Fin n)) : Decidable (wirdaneAvoids312 π) := by
  unfold wirdaneAvoids312
  infer_instance

/-- The maximum has at most `k` positions before it, as in Definition 3.1. -/
def wirdaneCumulative312 (n k : ℕ) : Finset (Equiv.Perm (Fin n)) :=
  Finset.univ.filter fun π =>
    wirdaneAvoids312 π ∧ (∀ i : Fin n, (π i).val + 1 = n → i.val ≤ k)

def wirdaneInv {n : ℕ} (π : Equiv.Perm (Fin n)) : ℕ :=
  (Finset.univ.filter fun ij : Fin n × Fin n => ij.1 < ij.2 ∧ π ij.2 < π ij.1).card

def wirdaneCoinv {n : ℕ} (π : Equiv.Perm (Fin n)) : ℕ :=
  n.choose 2 - wirdaneInv π

/-- Conjecture 5.4 and Section 9, item (1), of arXiv:2605.14682v1. -/
def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 1 ≤ n → k ≤ n →
    wirdaneBivariateTriangle n k =
      ∑ π ∈ wirdaneCumulative312 n k, wirdaneQ ^ wirdaneInv π * wirdaneP ^ wirdaneCoinv π
