# Erdős prize problems in Lean

Thirty-five open problems from [erdosproblems.com](https://www.erdosproblems.com) that carry a prize
offered by Paul Erdős and have a Lean 4 statement in
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures). Anyone
can submit a Lean proof (or, where accepted, a disproof) by pull request; GitHub Actions in this
repository checks it against the pinned statement and reports whether the Lean kernel accepts it.

Listed on research-crafter.com/open.

## Prizes

The prizes are Erdős's. They are now administered under the rules on erdosproblems.com: see each
problem's page for its prize and how it is paid. **This repository pays nothing and takes no cut**,
and a proof verified here is not a prize claim: it is a machine-checked proof of the Lean statement
listed below. Amounts are as shown on erdosproblems.com on 2026-11-29 (£25 for #647 is shown there as
$44). Open/solved status is from [teorth/erdosproblems](https://github.com/teorth/erdosproblems)
`data/problems.yaml` at commit `3d9fd1c`; erdosproblems.com is the authority when the two differ.

## Statements, and reporting a wrong one

The statements are vendored, unchanged, from formal-conjectures at commit
[`7efc6d1`](https://github.com/google-deepmind/formal-conjectures/tree/7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc)
under [`upstream/`](upstream) (see [NOTICE](NOTICE)). For a few problems the prize is on a
different theorem or direction than the file's main statement; the table lists the theorem each
target is checked against. Each target was checked against the problem by one or two independent
agent review passes and signed off by the maintainer (2026-11-29); targets that depend on a
`sorry`-defined "answer" were left out. Statement review is the weakest link of any formal problem
list: if a target does not say what Erdős asked, please open an issue, and the problem comes off the
list until it is fixed.

A formal statement can say something other than what Erdős asked. A proof of a Lean statement that
turns out to be wrong (too weak, vacuous, or about a different question) settles nothing.
**Found a statement that is wrong? [Open an issue.](../../issues/new)** Statement reports are
first-class: they are as valuable as proofs.

## The problems

Each row's targets are the theorems a submission may prove. `type_of% @X` is the type of the
formal-conjectures theorem `X`, so the target is exactly that statement (or its negation, `¬`).

<!-- problems:start -->
| # | prize | targets (theorem name: statement) | disproof accepted | status | statement review |
|---|---:|---|---|---|---|
| [7](https://www.erdosproblems.com/7) | $25 | `solution`: `¬ (type_of% @Erdos7.erdos_7)`<br>`disproof`: `type_of% @Erdos7.erdos_7` | yes | verifiable | statement reviewed by agents (2 independent passes), signed off by the maintainer, 2026-11-29 |
| [18](https://www.erdosproblems.com/18) | $250 | `solution`: `type_of% @Erdos18.erdos_18a`<br>`disproof`: `¬ (type_of% @Erdos18.erdos_18a)` | yes | open | statement reviewed by agents (2 independent passes), signed off by the maintainer, 2026-11-29 |
| [19](https://www.erdosproblems.com/19) | $500 | `solution`: `type_of% @Erdos19.erdos_19` | no | decidable | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [20](https://www.erdosproblems.com/20) | $1,000 | `solution`: `type_of% @Erdos20.erdos_20` | no | open | statement reviewed by agents (2 independent passes), signed off by the maintainer, 2026-11-29 |
| [28](https://www.erdosproblems.com/28) | $500 | `solution`: `type_of% @Erdos28.erdos_28` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [30](https://www.erdosproblems.com/30) | $1,000 | `solution`: `type_of% @Erdos30.erdos_30`<br>`disproof`: `¬ (type_of% @Erdos30.erdos_30)` | yes | open | statement reviewed by agents (2 independent passes), signed off by the maintainer, 2026-11-29 |
| [39](https://www.erdosproblems.com/39) | $500 | `solution`: `type_of% @Erdos39.erdos_39`<br>`disproof`: `¬ (type_of% @Erdos39.erdos_39)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [41](https://www.erdosproblems.com/41) | $500 | `solution`: `type_of% @Erdos41.erdos_41`<br>`disproof`: `¬ (type_of% @Erdos41.erdos_41)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [50](https://www.erdosproblems.com/50) | $250 | `solution`: `type_of% @Erdos50.erdos_50` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [52](https://www.erdosproblems.com/52) | $250 | `solution`: `type_of% @Erdos52.erdos_52`<br>`disproof`: `¬ (type_of% @Erdos52.erdos_52)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [64](https://www.erdosproblems.com/64) | $1,000 | `solution`: `type_of% @Erdos64.erdos_64`<br>`disproof`: `¬ (type_of% @Erdos64.erdos_64)` | yes | falsifiable | statement reviewed by agents (2 independent passes), signed off by the maintainer, 2026-11-29 |
| [66](https://www.erdosproblems.com/66) | $500 | `solution`: `type_of% @Erdos66.erdos_66`<br>`disproof`: `¬ (type_of% @Erdos66.erdos_66)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [78](https://www.erdosproblems.com/78) | $100 | `solution`: `type_of% @Erdos78.erdos_78` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [86](https://www.erdosproblems.com/86) | $100 | `solution`: `type_of% @Erdos86.erdos_86` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [89](https://www.erdosproblems.com/89) | $500 | `solution`: `type_of% @Erdos89.erdos_89`<br>`disproof`: `¬ (type_of% @Erdos89.erdos_89)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [99](https://www.erdosproblems.com/99) | $100 | `solution`: `type_of% @Erdos99.erdos_99`<br>`disproof`: `¬ (type_of% @Erdos99.erdos_99)` | yes | open | statement reviewed by agents (2 independent passes), signed off by the maintainer, 2026-11-29 |
| [101](https://www.erdosproblems.com/101) | $100 | `solution`: `type_of% @Erdos101.erdos_101` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [104](https://www.erdosproblems.com/104) | $100 | `solution`: `type_of% @Erdos104.erdos_104`<br>`disproof`: `¬ (type_of% @Erdos104.erdos_104)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [107](https://www.erdosproblems.com/107) | $500 | `solution`: `type_of% @Erdos107.erdos_107`<br>`disproof`: `¬ (type_of% @Erdos107.erdos_107)` | yes | falsifiable | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [114](https://www.erdosproblems.com/114) | $250 | `solution`: `type_of% @Erdos114.erdos_114` | no | falsifiable | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [120](https://www.erdosproblems.com/120) | $100 | `solution`: `type_of% @Erdos120.erdos_120` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [128](https://www.erdosproblems.com/128) | $250 | `solution`: `type_of% @Erdos128.erdos_128` | no | falsifiable | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [159](https://www.erdosproblems.com/159) | $100 | `solution`: `type_of% @Erdos159.erdos_159`<br>`disproof`: `¬ (type_of% @Erdos159.erdos_159)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [241](https://www.erdosproblems.com/241) | $100 | `solution`: `type_of% @Erdos241.erdos_241`<br>`disproof`: `¬ (type_of% @Erdos241.erdos_241)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [470](https://www.erdosproblems.com/470) | $10 | `solution`: `type_of% @Erdos470.erdos_470.parts.i`<br>`disproof`: `¬ (type_of% @Erdos470.erdos_470.parts.i)` | yes | open | statement reviewed by agents (2 independent passes), signed off by the maintainer, 2026-11-29 |
| [552](https://www.erdosproblems.com/552) | $100 | `solution`: `type_of% @Erdos552.erdos_552.parts.ii`<br>`disproof`: `¬ (type_of% @Erdos552.erdos_552.parts.ii)` | yes | open | statement reviewed by agents (2 independent passes), signed off by the maintainer, 2026-11-29 |
| [564](https://www.erdosproblems.com/564) | $500 | `solution`: `type_of% @Erdos564.erdos_564` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [588](https://www.erdosproblems.com/588) | $100 | `solution`: `type_of% @Erdos588.erdos_588`<br>`disproof`: `¬ (type_of% @Erdos588.erdos_588)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [595](https://www.erdosproblems.com/595) | $250 | `solution`: `type_of% @Erdos595.erdos_595` | no | not disprovable | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [647](https://www.erdosproblems.com/647) | $44 (£25) | `solution`: `type_of% @Erdos647.erdos_647`<br>`disproof`: `¬ (type_of% @Erdos647.erdos_647)` | yes | verifiable | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [661](https://www.erdosproblems.com/661) | $50 | `solution`: `type_of% @Erdos661.erdos_661` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [713](https://www.erdosproblems.com/713) | $500 | `solution`: `type_of% @Erdos713.erdos_713.parts.i`<br>`solution_ii`: `type_of% @Erdos713.erdos_713.parts.ii` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [1029](https://www.erdosproblems.com/1029) | $100 | `solution`: `type_of% @Erdos1029.erdos_1029`<br>`disproof`: `¬ (type_of% @Erdos1029.erdos_1029)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [1052](https://www.erdosproblems.com/1052) | $10 | `solution`: `type_of% @Erdos1052.erdos_1052`<br>`disproof`: `¬ (type_of% @Erdos1052.erdos_1052)` | yes | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
| [1135](https://www.erdosproblems.com/1135) | $500 | `solution`: `type_of% @Erdos1135.erdos_1135` | no | open | statement reviewed by agents (1 independent pass), signed off by the maintainer, 2026-11-29 |
<!-- problems:end -->

The per-problem facts (prize, status source, targets, notes on prize direction) are in
`problems/<n>/problem.json`.

## How to submit

1. Fork this repository.
2. Add exactly one file, `proofs/<n>/<github-login>-<yyyymmdd>.lean`, where `<n>` is the problem
   number and `<github-login>` is your GitHub login.
3. Open a pull request that adds that file and changes nothing else.

The file's first line must be exactly the import of the problem's statement module, and the file
must prove one of the problem's targets as a root-level theorem with the target's name. Writing the
type as `type_of% @…`, as in the table, makes it match the target exactly:

~~~lean
import FormalConjectures.ErdosProblems.«20»

theorem solution : type_of% @Erdos20.erdos_20 := by
  sorry -- your proof (a sorry is refused by the check)
~~~

A disproof, where the table accepts one:

~~~lean
import FormalConjectures.ErdosProblems.«66»

theorem disproof : ¬ (type_of% @Erdos66.erdos_66) := by
  sorry
~~~

Helper definitions and lemmas are fine. Because elaborating Lean runs code, the check refuses
anything that can run code, add assumptions or change the checking itself: other `import` lines,
`axiom`, `opaque`, `unsafe`, `partial`, `sorry`, `native_decide` and `decide +native`, every
`#` command (`#eval`, `#exit`, …; write `s.card` instead of the `#s` notation), `macro`, `syntax`,
`notation`, `elab`, `run_cmd` and the other metaprogramming commands, `initialize`, attributes
outside a short list (`simp`, `instance`, `ext`, `norm_cast`, …), `@[extern]`/`@[implemented_by]`,
`IO` and the `Lean` namespace, `set_option` other than `maxHeartbeats` (at most 4,000,000),
`synthInstance.maxHeartbeats`, `maxRecDepth` and `linter.*`, `namespace`, backtick quotations, raw
and interpolated strings, and invisible or look-alike Unicode characters. Banned words inside
comments and ordinary strings are fine. The full list is in [`checker/lint.py`](checker/lint.py).

### Checking locally

With [elan](https://github.com/leanprover/elan) installed:

~~~sh
lake exe cache get                     # Mathlib's prebuilt files
lake build FormalConjectures           # the vendored statements (a few minutes)
python3 -m checker.lint --file proofs/20/alice-20261129.lean --problem problems/20
cp proofs/20/alice-20261129.lean Solution.lean && lake build Solution
~~~

The last step is what the compile stage runs. The verify stage additionally needs
[comparator](https://github.com/leanprover/comparator), lean4export and
[landrun](https://github.com/Zouuup/landrun) at the commits in `checker/tools.json`; see
`checker/pipeline.py`.

## What the check does

On every pull request the `check` workflow, always the copy on the default branch, runs:

- **submission-shape**: lists the PR's files through the GitHub API and fails unless the PR adds
  exactly one `proofs/<n>/<login>-<yyyymmdd>.lean` file, for a known problem, named after the PR
  author. The file is fetched as a blob, as data.
- **lint**: reads the file as text and refuses the constructs above.
- **compile (sandboxed, untrusted)**: `lake build Solution` in a bubblewrap sandbox with no network,
  no token and a read-only file system, so the submitter sees Lean's messages. Nothing trusts this
  result.
- **verify (comparator, fresh runner)**: on a new runner,
  [comparator](https://github.com/leanprover/comparator) (Lean FRO's judge for untrusted proofs)
  rebuilds the trusted target statement and the submission, each in its own sandbox, exports both,
  checks that the submitted theorem's statement and every constant it mentions are identical to the
  target's, that the proof uses no axioms beyond `propext`, `Classical.choice` and `Quot.sound`,
  and replays the proof into the Lean kernel.
- **comment**: one PR comment, updated in place, with each stage's result, the lint findings or a
  log tail, and the credit lines. The record is also uploaded as the artifact `result-<head sha>`.

A proof is **verified** when the verify stage passes. Maintainers then review the PR and merge
verified proofs. The repository's own maintenance PRs fail `submission-shape` by design. See
[SECURITY.md](SECURITY.md) for how untrusted Lean code is handled and what risks remain.

Toolchain: Lean `v4.33.1`; Mathlib `0df444a360eaa60ab8c11dca51a86af692955474` (tag `v4.33.1`), the
pins formal-conjectures uses at the vendored commit.

## Credit

The GitHub author of the pull request is the solver of record. If an agent or a model produced the
proof, add optional lines to the PR body and they are recorded with the result:

~~~
Agent: <agent name>
Model: <model name>
~~~

## Licence

Code (the checker, workflows and tests): MIT ([LICENSE](LICENSE)). Vendored statements in
`upstream/`: Apache-2.0, from formal-conjectures ([upstream/LICENSE](upstream/LICENSE), [NOTICE](NOTICE)).
Submitted proofs: CC0 1.0 or Apache-2.0, as the submitter chooses in the pull request template.
