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
import FormalConjecturesUtil

/-!
# Erdős Problem 132: rare distances

*Problem:* [erdosproblems.com/132](https://www.erdosproblems.com/132) ($100, which Erdős offered
for "any nontrivial result").

formal-conjectures has no file for this problem at `7efc6d1`. The definitions and the two questions
follow the open formal-conjectures pull request #4389 (Apache-2.0, approved), unchanged in
substance: a distance of a finite planar set $P$ is *rare* if it occurs between at least one and at
most $|P|$ unordered pairs of points of $P$.

* Part (i): every set of $n \geq 5$ points has at least two rare distances. ($n \geq 5$ is needed:
  an equilateral triangle, and two equilateral triangles glued along a side, have only one.)
* Part (ii): the least number of rare distances over $n$-point sets tends to infinity.

Sanity checks: Hopf and Pannwitz showed the diameter is always rare, so there is always at least one;
Erdős and Fishburn proved part (i) for $n = 5, 6$.
-/

open Filter EuclideanGeometry
open scoped EuclideanGeometry

namespace Erdos132

/-- The number of unordered pairs of distinct points of `P` at distance exactly `d`. -/
noncomputable def distanceMultiplicity (P : Finset ℝ²) (d : ℝ) : ℕ :=
  (P.offDiag.filter fun p => dist p.1 p.2 = d).card / 2

/-- The rare distances of `P`: those occurring at least once and between at most `|P|` pairs. -/
noncomputable def rareDistances (P : Finset ℝ²) : Set ℝ :=
  {d | 0 < distanceMultiplicity P d ∧ distanceMultiplicity P d ≤ P.card}

/-- The least number of rare distances of an `n`-point planar set. -/
noncomputable def minRareDistances (n : ℕ) : ℕ :=
  sInf {(rareDistances P).ncard | (P : Finset ℝ²) (_ : P.card = n)}

/-- Part (i): every set of at least five points in the plane has two rare distances. -/
theorem erdos_132.parts.i : ∀ P : Finset ℝ², 5 ≤ P.card → 2 ≤ (rareDistances P).ncard := by
  sorry

/-- Part (ii): the least number of rare distances of an `n`-point set tends to infinity. -/
theorem erdos_132.parts.ii : Tendsto minRareDistances atTop atTop := by
  sorry

end Erdos132
