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
import FormalConjectures.ErdosProblems.«500»

/-!
# Erdős Problem 500: the value, with an explicit answer

*Problem:* [erdosproblems.com/500](https://www.erdosproblems.com/500) ($500 for the value of
$\mathrm{ex}_3(n, K_4^3)$; Turán conjectured $(5/9 + o(1))\binom{n}{3}$).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/500.lean` (formal-conjectures `7efc6d1`),
theorems `Erdos500.erdos_500` (an exact formula, answer `sorry`: closed by `rfl` with the answer
taken to be the left-hand side) and `erdos_500.variants.asymptotic` (the density, answer `sorry`:
closed by `limUnder` and the known monotonicity). Here the density is a parameter that the answer
audit requires to be an explicit real number. Turán's conjecture itself,
`erdos_500.variants.turan_conjecture`, is used unchanged from the upstream file.
-/

open Filter
open scoped Topology

namespace Erdos500

/-- `answer` is the Turán density $\pi(K_4^3) = \lim \mathrm{ex}_3(n, K_4^3)/\binom{n}{3}$. -/
def Target (answer : ℝ) : Prop :=
  Tendsto (fun n : ℕ ↦ (Hypergraph.cliqueExtremalNumber n 3 4 : ℝ) / (n.choose 3 : ℝ)) atTop
    (𝓝 answer)

end Erdos500
