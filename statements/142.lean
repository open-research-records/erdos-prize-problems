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
import FormalConjectures.ErdosProblems.«142»

/-!
# Erdős Problem 142: the target with an explicit answer

*Problem:* [erdosproblems.com/142](https://www.erdosproblems.com/142) ($10,000 for an asymptotic
formula for $r_k(N)$).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/142.lean` (formal-conjectures `7efc6d1`),
theorem `Erdos142.erdos_142`, whose right-hand side `erdos_142.answer` is a `sorry`. A submitter who
fills it in can take the left-hand side itself and close the theorem with `IsEquivalent.refl`.

Here the answer is a parameter: `Target answer` says that `answer k` is an asymptotic formula for
$r_k$ for every $k \geq 3$ ($k \leq 2$ is trivial). The submitter supplies `answer` in their answer
file, and the check accepts it only if it is an explicit formula (the answer audit,
`checker/answer_allowlist.json`): built from arithmetic, `Real.log`, `Real.exp`, powers, roots,
`π` and the like, with no `r`, no choice, no `sSup`, no limits and no iteration over `N`.

`r` is formal-conjectures' `Erdos142.r`, unchanged: the largest size of a subset of
$\{1, \dots, N\}$ with no non-trivial $k$-term arithmetic progression.
-/

open Asymptotics Filter

namespace Erdos142

/-- `answer k` is an asymptotic formula for $r_k(N)$, for every $k \geq 3$. -/
def Target (answer : ℕ → ℕ → ℝ) : Prop :=
  ∀ k : ℕ, 3 ≤ k → (fun N => (r k N : ℝ)) ~[atTop] answer k

end Erdos142
