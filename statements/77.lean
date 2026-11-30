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
import FormalConjectures.ErdosProblems.«77»

/-!
# Erdős Problem 77: the value, and whether the limit exists

*Problem:* [erdosproblems.com/77](https://www.erdosproblems.com/77) ($250 for the value of
$\lim_k R(k)^{1/k}$; $100 for proving that the limit exists; Erdős's "joke" prize for proving that
it does not).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/77.lean` (formal-conjectures `7efc6d1`),
theorem `Erdos77.erdos_77`, whose limit `erdos_77.answer` is a `sorry`. Filled in with
`limUnder …`, it becomes the existence question, so the $100 result would be credited as the $250
one, and the non-existence answer is not its negation.

Here `Target answer` needs the value as an explicit real number (the answer audit), and the
existence question is its own theorem, `erdos_77.limit_exists`, whose negation is accepted too.
-/

open Filter
open scoped Topology

namespace Erdos77

/-- `answer` is the value of $\lim_{k \to \infty} R(k)^{1/k}$. -/
def Target (answer : ℝ) : Prop :=
  Tendsto (fun k : ℕ ↦ (SimpleGraph.diagonalRamsey k : ℝ) ^ (1 / (k : ℝ))) atTop (𝓝 answer)

/-- The limit $\lim_{k \to \infty} R(k)^{1/k}$ exists (Erdős's $100 question). -/
theorem erdos_77.limit_exists :
    ∃ L : ℝ, Tendsto (fun k : ℕ ↦ (SimpleGraph.diagonalRamsey k : ℝ) ^ (1 / (k : ℝ))) atTop (𝓝 L) := by
  sorry

end Erdos77
