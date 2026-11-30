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
import FormalConjectures.ErdosProblems.«161»

/-!
# Erdős Problem 161: part (i) with an explicit answer

*Problem:* [erdosproblems.com/161](https://www.erdosproblems.com/161) ($500 "to clear up this
mystery": how $F^{(t)}(n,\alpha)$ changes order of growth as $\alpha$ goes from $0$ to $1/2$).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/161.lean` (formal-conjectures `7efc6d1`),
theorem `Erdos161.erdos_161.parts.i`, whose right-hand side `erdos_161.parts.i.answer` is a
`sorry`: it is closed by taking the answer to be the left-hand side. Here the answer is a parameter
that the answer audit requires to be an explicit description: a set of pairs $(\alpha, \beta)$
given by comparisons of explicit expressions in $\alpha$, $\beta$ and $t$ (no quantifiers, no
`F`). Part (ii) is used unchanged from the upstream file.

`Hypergraph.balancedColoringThreshold` is formal-conjectures' definition of $F^{(t)}(n,\alpha)$.
-/

open Asymptotics Filter

namespace Erdos161

/-- `answer t` is exactly the set of pairs of densities in $[0,1/2)$ whose thresholds have the
same order of growth, for every $t \geq 1$ (`erdos_161.parts.i` with the answer as a parameter). -/
def Target (answer : ℕ → Set (ℝ × ℝ)) : Prop :=
  ∀ t : ℕ, 1 ≤ t →
    {p : ℝ × ℝ | p.1 ∈ Set.Ico (0 : ℝ) (1 / 2) ∧ p.2 ∈ Set.Ico (0 : ℝ) (1 / 2) ∧
      (fun n ↦ (Hypergraph.balancedColoringThreshold n t p.1 : ℝ)) =Θ[atTop]
        (fun n ↦ (Hypergraph.balancedColoringThreshold n t p.2 : ℝ))} = answer t

end Erdos161
