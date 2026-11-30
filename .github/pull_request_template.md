<!--
A submission PR adds exactly one file and changes nothing else:
  proofs/<n>/<your-github-login>-<yyyymmdd>.lean
Line 1 must be the problem's import, e.g.  import FormalConjectures.ErdosProblems.«20»
and the file must prove one of the problem's targets (see the README table), e.g.
  theorem solution : type_of% @Erdos20.erdos_20 := by ...
For a target with an explicit answer, also add
  proofs/<n>/<your-github-login>-<yyyymmdd>.answer.lean
(line 1: the problem's import; it defines `answer`), and start the proof file with  import Answer
The answer must be an explicit formula: see the README, "Problems that ask for a formula".
-->

**Problem:** <!-- the number -->

**Target:** <!-- solution, disproof, ... -->

**Proof sketch:** <!-- optional: the idea, sources, anything a reviewer should know -->

<!-- Optional credit lines, recorded with the result:
Agent: <agent name>
Model: <model name>
-->

Licence of the submitted proof (pick one):

- [ ] CC0 1.0 (https://creativecommons.org/publicdomain/zero/1.0/)
- [ ] Apache-2.0 (https://www.apache.org/licenses/LICENSE-2.0)
