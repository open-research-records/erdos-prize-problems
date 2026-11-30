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
import FormalConjectures.ErdosProblems.«712»

/-!
# Erdős Problem 712: one fixed pair $k > r > 2$

*Problem:* [erdosproblems.com/712](https://www.erdosproblems.com/712) ($500 for determining the
limit for any one fixed $k > r > 2$; $1,000 for all of them).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/712.lean` (formal-conjectures `7efc6d1`),
theorem `Erdos712.erdos_712`, which (a) quantifies over all pairs, the $1,000 form, and (b) has a
`sorry` answer `erdos_712.answer` that is closed by `Classical.choose` of the in-file existence
lemma `erdos_712.variants.limit_exists`.

Here the submitter's answer is a triple `(k, r, π)`: the pair they solve and the limit, which the
answer audit requires to be an explicit real number. $(k, r) = (4, 3)$ is Turán's problem, also
Erdős Problem 500.
-/

open Filter
open scoped Topology

namespace Erdos712

/-- `answer = (k, r, π)` with $k > r > 2$, and $\mathrm{ex}_r(n, K_k^r)/\binom{n}{r} \to \pi$. -/
def Target (answer : ℕ × ℕ × ℝ) : Prop :=
  2 < answer.2.1 ∧ answer.2.1 < answer.1 ∧
    Tendsto (fun n : ℕ ↦ (Hypergraph.cliqueExtremalNumber n answer.2.1 answer.1 : ℝ) /
      n.choose answer.2.1) atTop (𝓝 answer.2.2)

end Erdos712
