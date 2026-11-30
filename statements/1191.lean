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
import FormalConjectures.ErdosProblems.«1191»

/-!
# Erdős Problem 1191: the optimal function, with an explicit, regularly varying answer

*Problem:* [erdosproblems.com/1191](https://www.erdosproblems.com/1191) ($1,000 "for clearing up
the problems"; the page suggests Erdős may have meant finding the optimal $f$).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/1191.lean` (formal-conjectures `7efc6d1`),
which states the two yes/no questions (`erdos_1191.parts.i`, `.parts.ii`) but not the question the
prize is most plausibly for. Erdős proved that every infinite Sidon set has
$\liminf |A \cap [1,x]| / (x/\log x)^{1/2} < \infty$ (`erdos_1191.variants.liminf_le`).
The optimal $f$ makes this sharp: every infinite Sidon set has $\liminf |A \cap [1,x]| / f(x) <
\infty$, and some infinite Sidon set has $\liminf |A \cap [1,x]| / f(x) > 0$. The submitter
supplies `f` as `answer`; the answer audit requires it to be an explicit formula. The liminf is
taken in `ℝ≥0∞`, as upstream.

**Why `f` must be regularly varying.** The two liminf conditions constrain `f` only along a
subsequence. Without a regularity condition they are met by functions that say nothing about the
problem: for example `f(x) = √x` on a very sparse set of `x` and `1` elsewhere (a "spike"), or a
step function that jumps from `√x_j` to `√x_{j+1}` on a sparse sequence. Both satisfy the target by
the classical limsup constructions of Sidon sets (Erdős, Krückeberg) without solving anything
(independent review, 2026-11-30). So the target also requires `f` to be eventually positive and
**regularly varying** (Karamata): for some index `ρ`, `f(⌈λx⌉)/f(x) → λ^ρ` for every `λ > 0`. A spike
or a step breaks this at `λ = 2`. Every candidate in the literature, such as `√x`, `(x/log x)^{1/2}`,
`x^ρ (log x)^σ`, is regularly varying, so the condition excludes nothing Erdős could have meant.
Monotonicity alone would not do: the step function above is monotone.

**Why not a parametric target.** A review proposed fixing the shape, `f = √x (log x)^(-c)` with
the answer a constant `c`. That is simpler, but it assumes the optimum has that shape, which nobody
knows (it could be `x^(1/2 - ε)`-like, or carry `log log` factors). Regular variation contains
that family and every other natural candidate, and it is exactly what spikes and steps violate,
so we keep the free `f` with this condition. The page's two yes/no questions are listed as their
own targets too (`erdos_1191.parts.i`, `.parts.ii` upstream, with their negations).
-/

open Filter
open scoped Topology

namespace Erdos1191

/-- `answer` is eventually positive and regularly varying (Karamata), with some index `ρ`. -/
def RegularlyVarying (answer : ℕ → ℝ) : Prop :=
  (∀ᶠ x in atTop, 0 < answer x) ∧
    ∃ ρ : ℝ, ∀ l : ℝ, 0 < l →
      Tendsto (fun x : ℕ ↦ answer ⌈l * x⌉₊ / answer x) atTop (𝓝 (l ^ ρ))

/-- `answer` is the optimal function: it is regularly varying, no infinite Sidon set beats it
along every subsequence, and some infinite Sidon set attains it. -/
def Target (answer : ℕ → ℝ) : Prop :=
  RegularlyVarying answer ∧
  (∀ A : Set ℕ, A.Infinite → IsSidon A →
    liminf (fun x : ℕ ↦ ENNReal.ofReal ((A ∩ .Icc 1 x).ncard / answer x)) atTop < ⊤) ∧
  (∃ A : Set ℕ, A.Infinite ∧ IsSidon A ∧
    0 < liminf (fun x : ℕ ↦ ENNReal.ofReal ((A ∩ .Icc 1 x).ncard / answer x)) atTop)

end Erdos1191
