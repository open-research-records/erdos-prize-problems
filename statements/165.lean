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
import FormalConjectures.ErdosProblems.«165»

/-!
# Erdős Problem 165: the target with an explicit answer

*Problem:* [erdosproblems.com/165](https://www.erdosproblems.com/165) ($250 for an asymptotic
formula for $R(3,k)$).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/165.lean` (formal-conjectures `7efc6d1`),
theorem `Erdos165.erdos_165`, whose right-hand side `erdos_165.answer` is a `sorry`: it is closed
by taking the answer to be the left-hand side. Here the answer is a parameter that the answer audit
requires to be an explicit formula. The conjectured formula $k^2/(2\log k)$ is
`erdos_165.variants.conjecture`, used unchanged from the upstream file.
-/

open Asymptotics Filter

namespace Erdos165

/-- `answer` is an asymptotic formula for $R(3,k)$ (`SimpleGraph.classicalRamsey 3 k`, as upstream). -/
def Target (answer : ℕ → ℝ) : Prop :=
  (fun k : ℕ ↦ (SimpleGraph.classicalRamsey 3 k : ℝ)) ~[atTop] answer

end Erdos165
