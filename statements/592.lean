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
import FormalConjectures.ErdosProblems.«592»

/-!
# Erdős Problem 592: the open case, with an explicit answer

*Problem:* [erdosproblems.com/592](https://www.erdosproblems.com/592) ($1,000 for determining which
countable $\beta$ have $\omega^\beta \to (\omega^\beta, 3)^2$).

*Corrects:* `upstream/FormalConjectures/ErdosProblems/592.lean` (formal-conjectures `7efc6d1`),
theorem `Erdos592.erdos_592`, whose right-hand side `erdos_592.answer` is a `sorry`: it is closed
by `Iff.rfl` with the answer taken to be the left-hand side.

What is open (erdosproblems.com, 2026-11-30): Galvin and Larson showed that any $\beta \geq 3$ with
the property has the form $\beta = \omega^\gamma$; Schipperus settled $\gamma$ a sum of one or two
additively indecomposable ordinals (the property holds) and of four or more (it fails). The case
left is $\gamma$ a sum of exactly three, $\gamma = \omega^a + \omega^b + \omega^c$ with
$a \geq b \geq c$. This target asks for that case: an explicit criterion `answer a b c`, which
the answer audit requires to be a quantifier-free condition built from ordinal arithmetic
($+$, $\cdot$, powers, $\omega$, numerals, comparisons, `Ordinal.log`, limit/successor tests).

`OrdinalCardinalRamsey` is formal-conjectures' partition relation, unchanged; we work in
`Ordinal.{0}`.
-/

open Cardinal Ordinal

namespace Erdos592

/-- For countable $a \geq b \geq c$, with $\gamma = \omega^a + \omega^b + \omega^c$ and
$\beta = \omega^\gamma$: $\omega^\beta \to (\omega^\beta, 3)^2$ holds iff `answer a b c`. -/
def Target (answer : Ordinal.{0} → Ordinal.{0} → Ordinal.{0} → Prop) : Prop :=
  ∀ a b c : Ordinal.{0}, a.card ≤ ℵ₀ → c ≤ b → b ≤ a →
    (OrdinalCardinalRamsey (ω ^ (ω ^ (ω ^ a + ω ^ b + ω ^ c))) (ω ^ (ω ^ (ω ^ a + ω ^ b + ω ^ c))) 3 ↔
      answer a b c)

end Erdos592
