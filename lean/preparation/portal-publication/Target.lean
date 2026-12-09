import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Real.Basic

open scoped BigOperators

/-- A normalized, nonnegative box whose other-party marginals are independent
of each party's own input, as in equations (11) and (12). -/
def relaxedHardyNoSignallingBox (N : ℕ) (d : Fin N → ℕ)
    (P : (Fin N → Bool) → ((k : Fin N) → Fin (d k)) → ℝ) : Prop :=
  (∀ s x, 0 ≤ P s x) ∧ (∀ s, ∑ x, P s x = 1) ∧
  ∀ (p : Fin N) (s s' : Fin N → Bool), (∀ k, k ≠ p → s k = s' k) →
    ∀ x : (k : Fin N) → Fin (d k),
      ∑ a, P s (Function.update x p a) = ∑ a, P s' (Function.update x p a)

/-- Equation (9) with the reference party j held fixed. The inputs false and
true encode u and v. The outcomes 0 and d k - 1 encode 1 and d k. -/
def relaxedHardyTest (N : ℕ) (d : Fin N → ℕ) (j : Fin N)
    (P : (Fin N → Bool) → ((k : Fin N) → Fin (d k)) → ℝ) (q : ℝ) : Prop :=
  0 < q ∧
  (∀ x : (k : Fin N) → Fin (d k), (∀ k, (x k : ℕ) = 0) →
    P (fun _ => false) x = q) ∧
  (∀ (r : Fin N) (x : (k : Fin N) → Fin (d k)),
    (∀ k, k ≠ r → (x k : ℕ) = 0) → (x r : ℕ) ≠ d r - 1 →
    P (fun k => decide (k = r)) x = 0) ∧
  ∀ (i : Fin N), i ≠ j → ∀ x : (k : Fin N) → Fin (d k),
    (x i : ℕ) = d i - 1 → (x j : ℕ) = d j - 1 →
    (∀ k, k ≠ i → k ≠ j → (x k : ℕ) = 0) →
    P (fun k => decide (k = i ∨ k = j)) x = 0

/-- Bhattacharya, Roy, Mukherjee and Rahaman, Conjecture 7. For each multipartite
scenario, 1/3 is attained and bounds every feasible success probability. -/
def wishpool_target_prop : Prop :=
  ∀ (N : ℕ) (d : Fin N → ℕ), 3 ≤ N → (∀ k, 2 ≤ d k) → ∀ j : Fin N,
    (∃ P : (Fin N → Bool) → ((k : Fin N) → Fin (d k)) → ℝ,
      relaxedHardyNoSignallingBox N d P ∧ relaxedHardyTest N d j P (1 / 3)) ∧
    (∀ (P : (Fin N → Bool) → ((k : Fin N) → Fin (d k)) → ℝ) (q : ℝ),
      relaxedHardyNoSignallingBox N d P → relaxedHardyTest N d j P q → q ≤ 1 / 3)
