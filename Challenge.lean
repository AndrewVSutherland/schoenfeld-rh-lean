module

public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.LSeries.RiemannZeta
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

public section

/-!
# Schoenfeld's bound for ψ is equivalent to the Riemann hypothesis

Let `ψ(x) = ∑_{n ≤ x} Λ(n)` be Chebyshev's function. Schoenfeld proved that the Riemann hypothesis
implies

  `|ψ(x) - x| < √x (log x)² / (8π)` for every real `x ≥ 73.2`

(L. Schoenfeld, *Sharper bounds for the Chebyshev functions θ(x) and ψ(x). II*, Math. Comp. 30
(1976), 337–360, Theorem 10). Conversely, it is classical that a bound `ψ(x) - x = O(x ^ (1/2 + ε))`
for every `ε > 0` implies the Riemann hypothesis. The theorem below says that the inequality, with
Schoenfeld's constant and threshold, holds on all of `[73.2, ∞)` if and only if the Riemann hypothesis
holds. It asserts neither side of the equivalence.

Everything in the statement is Mathlib's. `Chebyshev.psi x` is the sum of the von Mangoldt function
over the integers `n` with `0 < n ≤ ⌊x⌋`. `RiemannHypothesis` says that every zero of `riemannZeta`
has real part `1/2`, apart from the trivial zeros `-2, -4, …`; its definition also sets aside the
point `1`, where the zeta function has its pole. This file imports only Mathlib and makes no
definition.
-/

/-- **Schoenfeld's bound for `ψ` holds if and only if the Riemann hypothesis does.** The left-hand
side is the inequality `|ψ(x) - x| < √x (log x)² / (8π)` for all real `x ≥ 73.2`. -/
theorem schoenfeld_strict_bound_iff_riemannHypothesis :
    (∀ x : ℝ, 73.2 ≤ x → |Chebyshev.psi x - x| < Real.sqrt x * Real.log x ^ 2 / (8 * Real.pi)) ↔
      RiemannHypothesis := by
  sorry
