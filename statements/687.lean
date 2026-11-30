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
import FormalConjectures.ErdosProblems.«687»

/-!
# Erdős Problem 687: the targets, with an explicit answer for part (i)

*Problem:* [erdosproblems.com/687](https://www.erdosproblems.com/687) ($1,000 "for clearing up this
problem": good estimates for Jacobsthal's $Y(x)$).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/687.lean` (formal-conjectures `7efc6d1`),
theorem `Erdos687.erdos_687.parts.i`, whose right-hand side `erdos_687.parts.i.answer` is a `sorry`:
it is closed by taking the answer to be `Y` itself. Here the answer is a parameter that the answer
audit requires to be an explicit formula. Part (iii) is used unchanged from the upstream file
(`Erdos687.erdos_687.parts.iii`); part (ii) is already proved there with a linked formal proof.

`Y` is formal-conjectures' `Erdos687.Y`, unchanged.
-/

open Asymptotics Filter

namespace Erdos687

/-- Part (i): `answer` gives the order of magnitude of $Y(x)$, up to constant factors. -/
def Target (answer : ℕ → ℝ) : Prop :=
  (fun x : ℕ ↦ (Y x : ℝ)) =Θ[atTop] answer

end Erdos687
