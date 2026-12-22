import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Nat.Log

def avoidsDividingGaps (S : Finset ℕ) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, 2 ≤ y - x → ¬ (y - x ∣ y)

open scoped Classical in
noncomputable def gapMaximumTwo (n : ℕ) : ℕ :=
  ((Finset.Icc 1 n).powerset.filter avoidsDividingGaps).sup Finset.card

def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 1 ≤ n → n ≤ 10000 → gapMaximumTwo n = (n + 1) / 2 + (Nat.log 2 n + 1) / 2
