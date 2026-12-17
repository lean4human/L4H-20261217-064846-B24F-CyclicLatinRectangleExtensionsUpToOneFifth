import Mathlib

/-- Count labelled Latin rectangles whose first k rows are the cyclic rectangle
    with zero-based entry (row + column) mod n. -/
noncomputable def GodsilMcKay.cyclicExtensionCount (k n : ℕ) : ℕ :=
  Nat.card { A : Fin (k + 1) → Fin n → Fin n //
    (∀ i, Function.Injective (A i)) ∧
    (∀ j, Function.Injective (fun i => A i j)) ∧
    (∀ (i : Fin k) (j : Fin n), (A i.castSucc j).val = (i.val + j.val) % n) }

/-- The leading expression in Theorem 7.2, with real-valued coefficients. -/
noncomputable def GodsilMcKay.cyclicExtensionLeading (k n : ℕ) : ℝ :=
  let x : ℝ := k
  let y : ℝ := n
  (n.factorial : ℝ) * (1 - x / y) ^ n *
    Real.exp
      (x / (2 * y) +
        x * (3 * x - 1) / (6 * y ^ 2) +
        x * (8 * x ^ 2 - 6 * x + 1) / (12 * y ^ 3) +
        x * (55 * x ^ 3 - 70 * x ^ 2 + 35 * x - 8) / (60 * y ^ 4))

/-- Conjecture A, Theorem 7.2 clause, on printed page 42.
    Both bounds use the same error coefficient for every eligible height. -/
def wishpool_target_prop : Prop :=
  ∃ C : ℝ, 0 < C ∧ ∃ N : ℕ,
    ∀ n k : ℕ, 0 < n → N ≤ n → 5 * k ≤ n →
      let leading := GodsilMcKay.cyclicExtensionLeading k n
      let error := C * ((k : ℝ) / (n : ℝ)) ^ 5
      leading * Real.exp (-error) ≤ (GodsilMcKay.cyclicExtensionCount k n : ℝ) ∧
        (GodsilMcKay.cyclicExtensionCount k n : ℝ) ≤ leading * Real.exp error
