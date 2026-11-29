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
# Erdős Problem 1191: the optimal function, with an explicit answer

*Problem:* [erdosproblems.com/1191](https://www.erdosproblems.com/1191) ($1,000 "for clearing up
the problems"; the page suggests Erdős may have meant finding the optimal $f$).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/1191.lean` (formal-conjectures `7efc6d1`),
which states the two yes/no questions (`erdos_1191.parts.i`, `.parts.ii`) but not the question the
prize is most plausibly for. Erdős proved that every infinite Sidon set has
$\liminf |A \cap [1,x]| / (x/\log x)^{1/2} < \infty$ (`erdos_1191.variants.liminf_le`).
The optimal $f$ is the function, up to constant factors along a subsequence, that makes this
sharp: every infinite Sidon set has $\liminf |A \cap [1,x]| / f(x) < \infty$, and some infinite
Sidon set has $\liminf |A \cap [1,x]| / f(x) > 0$. The submitter supplies `f` as `answer`, and
the answer audit requires it to be an explicit formula. The liminf is taken in `ℝ≥0∞`, as
upstream.
-/

open Filter

namespace Erdos1191

/-- `answer` is the optimal function: no infinite Sidon set beats it along every subsequence,
and some infinite Sidon set attains it. -/
def Target (answer : ℕ → ℝ) : Prop :=
  (∀ A : Set ℕ, A.Infinite → IsSidon A →
    liminf (fun x : ℕ ↦ ENNReal.ofReal ((A ∩ .Icc 1 x).ncard / answer x)) atTop < ⊤) ∧
  (∃ A : Set ℕ, A.Infinite ∧ IsSidon A ∧
    0 < liminf (fun x : ℕ ↦ ENNReal.ofReal ((A ∩ .Icc 1 x).ncard / answer x)) atTop)

end Erdos1191
