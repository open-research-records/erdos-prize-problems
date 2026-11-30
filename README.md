# Erdős prize problems in Lean

Fifty-one open problems from [erdosproblems.com](https://www.erdosproblems.com) that carry a prize
offered by Paul Erdős, each with a Lean 4 statement: most from
[google-deepmind/formal-conjectures](https://github.com/google-deepmind/formal-conjectures), and,
where that statement is wrong or unusable, one written here. Anyone can submit a Lean proof (or,
where accepted, a disproof) by pull request; GitHub Actions in this repository checks it against the
pinned statement and reports whether the Lean kernel accepts it. Fifteen of the problems ask for a
formula or a description ("find the asymptotic formula", "determine which"); for those the submission
also gives the answer, and the check accepts only an explicit one (see
[Problems that ask for a formula](#problems-that-ask-for-a-formula)).

Listed on research-crafter.com/open.

## Prizes

The prizes are Erdős's. They are now administered under the rules on erdosproblems.com: see each
problem's page for its prize and how it is paid. **This repository pays nothing and takes no cut**,
and a proof verified here is not a prize claim: it is a machine-checked proof of the Lean statement
listed below. Amounts are as shown on erdosproblems.com on 2026-11-29, and on 2026-11-30 for the
fifteen problems added then (£25 for #647 is shown there as $44; 2000 rupees for #710 is shown as $78; for #711 the site
shows $78 for both parts, 1000 rupees each, and since part (ii) is solved we show about $39 for the
open part (i)). #77's $250 is shown on the site without saying what it is for; reading it as the
prize for the value is ours (Erdős's stated offers are $100 for existence and $1,000, later
$10,000, for non-existence). For #604 the site shows $500 but says it is unclear which form of
the question it is for, so the table shows "prize unclear": the listed open form (n/√log n) does
not claim it. Where the prize is for a different or wider question than a
target settles, the problem's note says so. Open/solved status is from [teorth/erdosproblems](https://github.com/teorth/erdosproblems)
`data/problems.yaml` at commit `3d9fd1c`; erdosproblems.com is the authority when the two differ.

## Statements, and reporting a wrong one

The formal-conjectures statements are vendored, unchanged, at commit
[`7efc6d1`](https://github.com/google-deepmind/formal-conjectures/tree/7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc)
under [`upstream/`](upstream) (see [NOTICE](NOTICE)). For a few problems the prize is on a
different theorem or direction than the file's main statement; the table lists the theorem each
target is checked against.

Where the formal-conjectures statement is wrong or unusable, this repository has its own, in
[`statements/<n>.lean`](statements) (column "statement": ours). Each file says which upstream
theorem it corrects and why, and builds on the upstream definitions unchanged. The reasons:

- **A `sorry` answer.** "Find the formula" questions are stated upstream as `LHS ~ erdos_N.answer`
  with `def erdos_N.answer := sorry`. Whoever fills in the answer can take the left-hand side
  itself (or `Classical.choose` of a limit), and the theorem closes by `rfl`. Here the answer is a
  parameter, `Target answer`, and the check accepts only an explicit one (#77, 142, 161, 165, 500,
  592, 687, 710, 712, 1191).
- **The wrong question.** #712's prize is for one fixed pair k > r > 2, not all; #77 mixes the
  value ($250) with existence ($100); #592's open case is narrower than the main theorem; #1191's
  prize is for the optimal function, which upstream does not state (we require it to be
  regularly varying, since spike or step functions meet the liminf conditions for free).
- **No upstream file.** #132 and #708 (following open formal-conjectures pull requests).

If a target does not say what Erdős asked, please open an issue: we fix the statement (here, if
needed) rather than drop the problem.

A formal statement can say something other than what Erdős asked. A proof of a Lean statement that
turns out to be wrong (too weak, vacuous, or about a different question) settles nothing.
**Found a statement that is wrong? [Open an issue.](../../issues/new)** Statement reports are
first-class: they are as valuable as proofs.

## The problems

Each row's targets are the theorems a submission may prove. `type_of% @X` is the type of the
formal-conjectures theorem `X`, so the target is exactly that statement (or its negation, `¬`).

<!-- problems:start -->
| # | prize | targets (theorem name: statement) | disproof accepted | statement | status |
|---|---:|---|---|---|---|
| [7](https://www.erdosproblems.com/7) | $25 | `solution`: `¬ (type_of% @Erdos7.erdos_7)`<br>`disproof`: `type_of% @Erdos7.erdos_7` | yes | formal-conjectures | verifiable |
| [18](https://www.erdosproblems.com/18) | $250 | `solution`: `type_of% @Erdos18.erdos_18a`<br>`disproof`: `¬ (type_of% @Erdos18.erdos_18a)` | yes | formal-conjectures | open |
| [19](https://www.erdosproblems.com/19) | $500 | `solution`: `type_of% @Erdos19.erdos_19` | no | formal-conjectures | decidable |
| [20](https://www.erdosproblems.com/20) | $1,000 | `solution`: `type_of% @Erdos20.erdos_20` | no | formal-conjectures | open |
| [28](https://www.erdosproblems.com/28) | $500 | `solution`: `type_of% @Erdos28.erdos_28` | no | formal-conjectures | open |
| [30](https://www.erdosproblems.com/30) | $1,000 | `solution`: `type_of% @Erdos30.erdos_30`<br>`disproof`: `¬ (type_of% @Erdos30.erdos_30)` | yes | formal-conjectures | open |
| [32](https://www.erdosproblems.com/32) | $50 | `solution`: `type_of% @Erdos32.erdos_32.variants.log_bound`<br>`disproof`: `¬ (type_of% @Erdos32.erdos_32.variants.log_bound)` | yes | formal-conjectures | open |
| [39](https://www.erdosproblems.com/39) | $500 | `solution`: `type_of% @Erdos39.erdos_39`<br>`disproof`: `¬ (type_of% @Erdos39.erdos_39)` | yes | formal-conjectures | open |
| [40](https://www.erdosproblems.com/40) | $500 | `solution`: `type_of% @Erdos40.erdos_40.variants.weaker`<br>`disproof`: `¬ (type_of% @Erdos40.erdos_40.variants.weaker)` | yes | formal-conjectures | open |
| [41](https://www.erdosproblems.com/41) | $500 | `solution`: `type_of% @Erdos41.erdos_41`<br>`disproof`: `¬ (type_of% @Erdos41.erdos_41)` | yes | formal-conjectures | open |
| [50](https://www.erdosproblems.com/50) | $250 | `solution`: `type_of% @Erdos50.erdos_50` | no | formal-conjectures | open |
| [52](https://www.erdosproblems.com/52) | $250 | `solution`: `type_of% @Erdos52.erdos_52`<br>`disproof`: `¬ (type_of% @Erdos52.erdos_52)` | yes | formal-conjectures | open |
| [64](https://www.erdosproblems.com/64) | $1,000 | `solution`: `type_of% @Erdos64.erdos_64`<br>`disproof`: `¬ (type_of% @Erdos64.erdos_64)` | yes | formal-conjectures | falsifiable |
| [66](https://www.erdosproblems.com/66) | $500 | `solution`: `type_of% @Erdos66.erdos_66`<br>`disproof`: `¬ (type_of% @Erdos66.erdos_66)` | yes | formal-conjectures | open |
| [77](https://www.erdosproblems.com/77) | $250 | `solution`: `Erdos77.Target answer` with an explicit `answer : ℝ`<br>`limit_exists`: `type_of% @Erdos77.erdos_77.limit_exists`<br>`no_limit`: `¬ (type_of% @Erdos77.erdos_77.limit_exists)` | yes | [ours](statements/77.lean) | open |
| [78](https://www.erdosproblems.com/78) | $100 | `solution`: `type_of% @Erdos78.erdos_78` | no | formal-conjectures | open |
| [86](https://www.erdosproblems.com/86) | $100 | `solution`: `type_of% @Erdos86.erdos_86` | no | formal-conjectures | open |
| [89](https://www.erdosproblems.com/89) | $500 | `solution`: `type_of% @Erdos89.erdos_89`<br>`disproof`: `¬ (type_of% @Erdos89.erdos_89)` | yes | formal-conjectures | open |
| [99](https://www.erdosproblems.com/99) | $100 | `solution`: `type_of% @Erdos99.erdos_99`<br>`disproof`: `¬ (type_of% @Erdos99.erdos_99)` | yes | formal-conjectures | open |
| [101](https://www.erdosproblems.com/101) | $100 | `solution`: `type_of% @Erdos101.erdos_101` | no | formal-conjectures | open |
| [104](https://www.erdosproblems.com/104) | $100 | `solution`: `type_of% @Erdos104.erdos_104`<br>`disproof`: `¬ (type_of% @Erdos104.erdos_104)` | yes | formal-conjectures | open |
| [107](https://www.erdosproblems.com/107) | $500 | `solution`: `type_of% @Erdos107.erdos_107`<br>`disproof`: `¬ (type_of% @Erdos107.erdos_107)` | yes | formal-conjectures | falsifiable |
| [114](https://www.erdosproblems.com/114) | $250 | `solution`: `type_of% @Erdos114.erdos_114` | no | formal-conjectures | falsifiable |
| [120](https://www.erdosproblems.com/120) | $100 | `solution`: `type_of% @Erdos120.erdos_120` | no | formal-conjectures | open |
| [128](https://www.erdosproblems.com/128) | $250 | `solution`: `type_of% @Erdos128.erdos_128` | no | formal-conjectures | falsifiable |
| [132](https://www.erdosproblems.com/132) | $100 | `solution`: `type_of% @Erdos132.erdos_132.parts.i`<br>`disproof`: `¬ (type_of% @Erdos132.erdos_132.parts.i)`<br>`part_ii`: `type_of% @Erdos132.erdos_132.parts.ii`<br>`part_ii_disproof`: `¬ (type_of% @Erdos132.erdos_132.parts.ii)` | yes | [ours](statements/132.lean) | open |
| [142](https://www.erdosproblems.com/142) | $10,000 | `solution`: `Erdos142.Target answer` with an explicit `answer : ℕ → ℕ → ℝ` | no | [ours](statements/142.lean) | open |
| [159](https://www.erdosproblems.com/159) | $100 | `solution`: `type_of% @Erdos159.erdos_159`<br>`disproof`: `¬ (type_of% @Erdos159.erdos_159)` | yes | formal-conjectures | open |
| [161](https://www.erdosproblems.com/161) | $500 | `solution`: `Erdos161.Target answer` with an explicit `answer : ℕ → Set (ℝ × ℝ)`<br>`part_ii`: `type_of% @Erdos161.erdos_161.parts.ii`<br>`part_ii_disproof`: `¬ (type_of% @Erdos161.erdos_161.parts.ii)` | yes | [ours](statements/161.lean) | open |
| [165](https://www.erdosproblems.com/165) | $250 | `solution`: `type_of% @Erdos165.erdos_165.variants.conjecture`<br>`formula`: `Erdos165.Target answer` with an explicit `answer : ℕ → ℝ`<br>`disproof`: `¬ (type_of% @Erdos165.erdos_165.variants.conjecture)` (rules the conjectured value out; no prize claimed) | yes | [ours](statements/165.lean) | open |
| [241](https://www.erdosproblems.com/241) | $100 | `solution`: `type_of% @Erdos241.erdos_241`<br>`disproof`: `¬ (type_of% @Erdos241.erdos_241)` | yes | formal-conjectures | open |
| [470](https://www.erdosproblems.com/470) | $10 | `solution`: `type_of% @Erdos470.erdos_470.parts.i`<br>`disproof`: `¬ (type_of% @Erdos470.erdos_470.parts.i)` | yes | formal-conjectures | open |
| [500](https://www.erdosproblems.com/500) | $500 | `solution`: `type_of% @Erdos500.erdos_500.variants.turan_conjecture`<br>`value`: `Erdos500.Target answer` with an explicit `answer : ℝ`<br>`disproof`: `¬ (type_of% @Erdos500.erdos_500.variants.turan_conjecture)` (rules the conjectured value out; no prize claimed) | yes | [ours](statements/500.lean) | open |
| [552](https://www.erdosproblems.com/552) | $100 | `solution`: `type_of% @Erdos552.erdos_552.parts.ii`<br>`disproof`: `¬ (type_of% @Erdos552.erdos_552.parts.ii)` | yes | formal-conjectures | open |
| [564](https://www.erdosproblems.com/564) | $500 | `solution`: `type_of% @Erdos564.erdos_564` | no | formal-conjectures | open |
| [588](https://www.erdosproblems.com/588) | $100 | `solution`: `type_of% @Erdos588.erdos_588`<br>`disproof`: `¬ (type_of% @Erdos588.erdos_588)` | yes | formal-conjectures | open |
| [592](https://www.erdosproblems.com/592) | $1,000 | `solution`: `Erdos592.Target answer` with an explicit `answer : Ordinal.{0} → Ordinal.{0} → Ordinal.{0} → Prop` | no | [ours](statements/592.lean) | open |
| [595](https://www.erdosproblems.com/595) | $250 | `solution`: `type_of% @Erdos595.erdos_595` | no | formal-conjectures | not disprovable |
| [604](https://www.erdosproblems.com/604) | prize unclear (site shows $500) | `solution`: `type_of% @Erdos604.erdos_604.variants.sqrt_log`<br>`disproof`: `¬ (type_of% @Erdos604.erdos_604.variants.sqrt_log)` | yes | formal-conjectures | open |
| [647](https://www.erdosproblems.com/647) | $44 (£25) | `solution`: `type_of% @Erdos647.erdos_647`<br>`disproof`: `¬ (type_of% @Erdos647.erdos_647)` | yes | formal-conjectures | verifiable |
| [661](https://www.erdosproblems.com/661) | $50 | `solution`: `type_of% @Erdos661.erdos_661` | no | formal-conjectures | open |
| [687](https://www.erdosproblems.com/687) | $1,000 | `solution`: `Erdos687.Target answer` with an explicit `answer : ℕ → ℝ`<br>`part_iii`: `type_of% @Erdos687.erdos_687.parts.iii`<br>`part_iii_disproof`: `¬ (type_of% @Erdos687.erdos_687.parts.iii)` | yes | [ours](statements/687.lean) | open |
| [708](https://www.erdosproblems.com/708) | $100 (or ₹1000, whichever is more) | `solution`: `type_of% @Erdos708.erdos_708.parts.i`<br>`disproof`: `¬ (type_of% @Erdos708.erdos_708.parts.i)`<br>`part_ii`: `type_of% @Erdos708.erdos_708.parts.ii`<br>`part_ii_disproof`: `¬ (type_of% @Erdos708.erdos_708.parts.ii)` | yes | [ours](statements/708.lean) | open |
| [710](https://www.erdosproblems.com/710) | $78 (₹2000) | `solution`: `Erdos710.Target answer` with an explicit `answer : ℕ → ℝ` | no | [ours](statements/710.lean) | open |
| [711](https://www.erdosproblems.com/711) | $39 (₹1000 for part (i); site shows $78) | `solution`: `type_of% @Erdos711.erdos_711.parts.i`<br>`disproof`: `¬ (type_of% @Erdos711.erdos_711.parts.i)` | yes | formal-conjectures | open |
| [712](https://www.erdosproblems.com/712) | $500 | `solution`: `Erdos712.Target answer` with an explicit `answer : ℕ × ℕ × ℝ` | no | [ours](statements/712.lean) | open |
| [713](https://www.erdosproblems.com/713) | $500 | `solution`: `type_of% @Erdos713.erdos_713.parts.i`<br>`solution_ii`: `type_of% @Erdos713.erdos_713.parts.ii` | no | formal-conjectures | open |
| [1029](https://www.erdosproblems.com/1029) | $100 | `solution`: `type_of% @Erdos1029.erdos_1029`<br>`disproof`: `¬ (type_of% @Erdos1029.erdos_1029)` | yes | formal-conjectures | open |
| [1052](https://www.erdosproblems.com/1052) | $10 | `solution`: `type_of% @Erdos1052.erdos_1052`<br>`disproof`: `¬ (type_of% @Erdos1052.erdos_1052)` | yes | formal-conjectures | open |
| [1135](https://www.erdosproblems.com/1135) | $500 | `solution`: `type_of% @Erdos1135.erdos_1135` | no | formal-conjectures | open |
| [1191](https://www.erdosproblems.com/1191) | $1,000 | `solution`: `Erdos1191.Target answer` with an explicit `answer : ℕ → ℝ`<br>`part_i`: `type_of% @Erdos1191.erdos_1191.parts.i`<br>`part_i_disproof`: `¬ (type_of% @Erdos1191.erdos_1191.parts.i)`<br>`part_ii`: `type_of% @Erdos1191.erdos_1191.parts.ii`<br>`part_ii_disproof`: `¬ (type_of% @Erdos1191.erdos_1191.parts.ii)` | yes | [ours](statements/1191.lean) | open |
<!-- problems:end -->

The per-problem facts (prize, status source, targets, notes on prize direction, and for "ours" why
the statement differs from upstream) are in `problems/<n>/problem.json`.

## Problems that ask for a formula

For the targets marked "with an explicit `answer`", the submission has two files: an answer file
that defines `answer` (of the type shown), and the proof file, which proves `Target answer`. A
proof is verified only if comparator accepts it **and** the answer passes the **answer audit**
([`checker/answercheck/AnswerAudit.lean`](checker/answercheck/AnswerAudit.lean), with the list in
[`checker/answer_allowlist.json`](checker/answer_allowlist.json)). It is a grammar check on the
elaborated answer. The answer file's own definitions are unfolded and `let`s and β-redexes are
reduced away. What is left must be a formula in the answer's parameters:

- variables, numerals, and allowlisted operations: casts; `+`, `−`, `×`, `/`, powers (also real
  powers), `Real.log`, `Real.exp`, `Real.sqrt`, `Real.pi`, `|·|`, `max`, `min`; comparisons, `∧`,
  `∨`, `¬` and if-then-else on them. A problem may add a few, e.g. ordinal arithmetic for #592,
  or a set-builder over pairs for #161;
- every operation **fully applied**, at **base types** (ℕ, ℤ, ℚ, ℝ and the problem's extras), with
  the **standard instances** (the ones Lean infers), and comparisons only between numbers;
- operations on the constants-only list only where they do not involve the answer's parameters:
  `Finset.sum`/`Finset.prod` over `range`/`Icc`/`Ico`, `Nat.factorial`, `Nat.choose`, floor and
  ceiling, ℕ subtraction and division, `%`, `sin`, `cos`, `Γ`, …. So `∑ i ∈ range 10, 1 / i !` is
  fine and `∑ i ∈ range N, …` is not: sums, rounding and remainders over the parameters would let a
  brute-force computation of the quantity pass as a formula;
- a power whose exponent involves the parameters only over a base that is `≥ 0` by construction
  (a positive numeral, `π`, `exp`, `sqrt`, `|·|`, a cast from ℕ, `log` of a cast from ℕ, and sums,
  products and quotients of these). `(-1) ^ t` is `cos (π t)` for real `t`, and `(-1) ^ n` is the
  parity of `n`; write `b ^ t` as `Real.exp (t * Real.log b)`;
- no `fun` except the answer's own parameters, the body of such a constant sum, and (for #161) the
  set-builder at the top. So there are no quantifiers (not even disguised as `P = fun _ => True`),
  no `let`, and no function-valued terms such as iterates.

The answer file may not declare instances, attributes or new types.

Everything else is refused, in particular the problem's own definitions (`r`, `Y`, `f`, `ex`, …),
`Classical.choose` and `Classical.epsilon`, `sSup`/`sInf`/`iSup`, `Nat.find`, limits and infinite
sums, cardinalities, `Finset.filter`, recursion and pattern matching, `∃` and other quantifiers, and
`sorry`. The answer must have exactly the type the target expects. The audit runs in the same
sandbox as the build. An answer that needs a constant the list lacks (a special function, say):
open an issue and we will consider adding it; until then such a problem is judged by a maintainer,
not by the check.

The first version of the audit checked constants one at a time, and a red-team review broke it
with aliases, `let`, `P = fun _ => True` quantifiers, a function-power iterate and the instance
`Prop.linearOrder`. Those six answers are now tests (`tests/lean/attacks/`), and each must be refused.

A second review found that real powers of a negative base put `cos` and parity back on the
parameters (and with them spikes on a sparse set); the power rule above closes that, and those
answers are tests too.

What the audit cannot do: it decides whether an answer is *explicit*, not whether it is the answer
Erdős would have wanted (the proof decides whether it is *right*). A formula that is explicit but
unilluminating would pass; we think that is the honest line for a machine check. The other way
round: if the true answer involves a constant with no closed form in the list (a limit, say), a
correct solution has no answer the audit accepts. Open an issue; such a case is for a maintainer.

**#142.** The target is one formula for every k ≥ 3. A formula for a single k, even k = 3, does
not claim the $10,000 through this repository; whether it earns anything is for erdosproblems.com
to say.

## Not listed

Open prize problems on erdosproblems.com that are not in the table, and why:

| # | prize | why not listed |
|---|---:|---|
| [3](https://www.erdosproblems.com/3) | $5,000 | Solved: erdosproblems.com links a formal proof (openai/math); formal-conjectures marks it solved. |
| [138](https://www.erdosproblems.com/138) | $500 | Solved: erdosproblems.com links a formal proof of W(k)^(1/k) → ∞; formal-conjectures marks it solved. |
| [593](https://www.erdosproblems.com/593) | $500 | Solved by the claimants' account, with two independent Lean proofs of the characterisation (E. Li, arXiv:2606.24882, and S. Petkov); not yet marked on erdosproblems.com. |
| [671](https://www.erdosproblems.com/671) | $250 | Solved by the claimants' account, with a Lean proof (forum, June–July 2026); not yet marked on erdosproblems.com. |
| [601](https://www.erdosproblems.com/601) | $500 | Independent of ZFC at the ordinal the prizes name (Baumgartner–Larson under ◇, Larson under Martin's axiom); no Lean statement can be proved or refuted. |
| [474](https://www.erdosproblems.com/474) | $100 | Independent of ZFC (true under CH; consistently false by Shelah); the prize question is about models of set theory, which Lean cannot state as a theorem to prove. |
| [634](https://www.erdosproblems.com/634) | $25 | The answer is a set of integers whose expected description needs bounded quantifiers ("n = k² or …"), which the answer audit does not allow yet. |

Problems with a prize that erdosproblems.com lists as solved are not listed either.

## How to submit

1. Fork this repository.
2. Add exactly one file, `proofs/<n>/<github-login>-<yyyymmdd>.lean`, where `<n>` is the problem
   number and `<github-login>` is your GitHub login (for a target with an explicit answer, also its
   `.answer.lean` file, below).
3. Open a pull request that adds that file (or those two files) and changes nothing else.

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

For a target with an explicit answer, add a second file with the same name and the extension
`.answer.lean`, `proofs/<n>/<github-login>-<yyyymmdd>.answer.lean`. It starts with the statement
import and defines `answer` at the root; the proof file then starts with `import Answer`:

~~~lean
-- proofs/710/alice-20261130.answer.lean
import statements.«710»

noncomputable def answer : ℕ → ℝ := fun n => Real.sqrt 2 / Real.exp 1 * n * Real.sqrt (Real.log n)
~~~

~~~lean
-- proofs/710/alice-20261130.lean
import Answer

theorem solution : Erdos710.Target answer := by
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
# for a target with an answer, also:
python3 -m checker.answer --problem problems/710 --file proofs/710/alice-20261130.answer.lean --no-sandbox
~~~

The last step is what the compile stage runs. The verify stage additionally needs
[comparator](https://github.com/leanprover/comparator), lean4export and
[landrun](https://github.com/Zouuup/landrun) at the commits in `checker/tools.json`; see
`checker/pipeline.py`.

## What the check does

On every pull request the `check` workflow, always the copy on the default branch, runs:

- **submission-shape**: lists the PR's files through the GitHub API and fails unless the PR adds
  exactly one `proofs/<n>/<login>-<yyyymmdd>.lean` file (and, for a problem with an answer, at
  most its `.answer.lean` file), for a known problem, named after the PR author. The files are
  fetched as blobs, as data.
- **lint**: reads the file (and the answer file, if any) as text and refuses the constructs above.
- **compile (sandboxed, untrusted)**: `lake build Solution` in a bubblewrap sandbox with no network,
  no token and a read-only file system, so the submitter sees Lean's messages. Nothing trusts this
  result.
- **verify (comparator, fresh runner)**: on a new runner,
  [comparator](https://github.com/leanprover/comparator) (Lean FRO's judge for untrusted proofs)
  rebuilds the trusted target statement and the submission, each in its own sandbox, exports both,
  checks that the submitted theorem's statement and every constant it mentions are identical to the
  target's, that the proof uses no axioms beyond `propext`, `Classical.choice` and `Quot.sound`,
  and replays the proof into the Lean kernel.
- **answer audit** (targets with an explicit answer, in the verify job): builds the answer file in
  the sandbox and runs the audit described above; a failed audit means the proof is not verified,
  whatever comparator says.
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
Statements written here, in `statements/`: Apache-2.0 (each file's header).
Submitted proofs: CC0 1.0 or Apache-2.0, as the submitter chooses in the pull request template.
