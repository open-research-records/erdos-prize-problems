/-
Copyright 2026 The Erdős prize problems authors (open-research-records/erdos-prize-problems).

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
import Mathlib

/-!
# Erdős Problem 708: products in short intervals

*Problem:* [erdosproblems.com/708](https://www.erdosproblems.com/708) ($100, or 1000 rupees,
whichever is more, for a proof or a disproof).

formal-conjectures has no file for this problem at `7efc6d1` (open pull requests #4388 and #8104).
Let $g(n)$ be the least $k$ such that for every set $A$ of $n$ integers, each at least 2, every
block of $\max A$ consecutive integers contains at most $k$ integers whose product is divisible by
$\prod A$. Erdős asks whether $g(n) \leq (2 + o(1))n$, and whether even $g(n) \leq 2n$.

We state the questions with `HasCoveringSize n k` ("$k$ integers always suffice") instead of $g$:
since `HasCoveringSize n` is monotone in `k`, "$g(n) \leq k$" is `HasCoveringSize n k`, and this
avoids the `sInf` of a possibly empty set (that a finite bound exists uniformly in $A$ is itself a
theorem). Blocks containing $0$ are trivial and negative blocks reflect to positive ones, so blocks
of positive integers suffice. As in the pull requests, "contains $g(n)$ integers" is read as "at most
$g(n)$": a block shorter than $g(n)$ cannot contain $g(n)$ integers.

Known: $g(n) \geq (2 - o(1))n$ (Erdős–Surányi), $g(2) = 2$, $g(3) = 4$.
-/

open Filter

namespace Erdos708

/-- For every set `A` of `n` integers `≥ 2` and every block of `max A` consecutive positive
integers, some at most `k` integers of the block have a product divisible by `∏ A`. -/
def HasCoveringSize (n k : ℕ) : Prop :=
  ∀ A : Finset ℕ, A.card = n → (∀ a ∈ A, 2 ≤ a) → ∀ m : ℕ, 0 < m →
    ∃ B ⊆ Finset.Ico m (m + A.sup id), B.card ≤ k ∧ (∏ a ∈ A, a) ∣ ∏ b ∈ B, b

/-- Part (i): $g(n) \leq (2 + o(1))n$. -/
theorem erdos_708.parts.i : ∀ ε > (0 : ℝ), ∀ᶠ n : ℕ in atTop, HasCoveringSize n ⌊(2 + ε) * n⌋₊ := by
  sorry

/-- Part (ii): $g(n) \leq 2n$ for every $n$. -/
theorem erdos_708.parts.ii : ∀ n : ℕ, HasCoveringSize n (2 * n) := by
  sorry

/-- Sanity check: a block of `a` consecutive positive integers contains a multiple of `a`, so one
integer suffices for a single `a`. -/
theorem hasCoveringSize_one_one : HasCoveringSize 1 1 := by
  intro A hA h2 m hm
  obtain ⟨a, rfl⟩ := Finset.card_eq_one.mp hA
  have ha : 2 ≤ a := h2 a (Finset.mem_singleton_self a)
  -- the multiple of `a` in `[m, m + a)`
  refine ⟨{a * ((m + a - 1) / a)}, ?_, by simp, by simp⟩
  intro x hx
  rw [Finset.mem_singleton] at hx
  subst hx
  have h1 := Nat.div_add_mod (m + a - 1) a
  have h2 := Nat.mod_lt (m + a - 1) (by omega : a > 0)
  simp only [Finset.sup_singleton, id, Finset.mem_Ico]
  generalize a * ((m + a - 1) / a) = t at *
  omega

end Erdos708
