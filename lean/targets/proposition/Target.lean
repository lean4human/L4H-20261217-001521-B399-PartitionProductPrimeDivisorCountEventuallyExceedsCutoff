import Mathlib

open scoped BigOperators
open Filter

private def partitionPrimeDivisorCount (n : ℕ) : ℕ :=
  (Nat.primeFactors (∏ k ∈ Finset.Icc 1 n, Fintype.card (Nat.Partition k))).card

def wishpool_target_prop : Prop :=
  ∀ᶠ n in atTop, n < partitionPrimeDivisorCount n
