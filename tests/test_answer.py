"""Unit tests for the answer path: shape, lint and report for problems that ask for an explicit answer.

The answer audit itself (checker/answercheck/AnswerAudit.lean) needs Lean; its end-to-end cases
(an honest answer passes; the left-hand side, a hand-built brute-force sum and Classical.choose
fail) are in tests/lean/cases.json and run in warm-cache.yml.
"""

import json

from checker.answer import config, lean_string, parse, run_source
from checker.challenge import challenge_source
from checker.lint import lint, lint_answer
from checker.problems import PROBLEMS, all_problems, load
from checker.report import build
from checker.shape import judge

T1 = load(PROBLEMS / "test-1")
HEADER = "import TestProblems.One\n"
ANSWER = HEADER + "noncomputable def answer : ℕ → ℝ := fun n => (n : ℝ) ^ 2\n"
PROOF = "import Answer\n\ntheorem solution : TestOne.Target answer := by\n  exact foo\n"


def f(name, status="added", sha="abc"):
    return {"filename": name, "status": status, "sha": sha}


def test_shape_answer_file_accepted_with_same_stem():
    v = judge([f("proofs/test-1/alice-20261130.lean"), f("proofs/test-1/alice-20261130.answer.lean", sha="def")],
              "alice", {"test-1", "20"}, {"test-1"})
    assert v["ok"], v
    assert v["submission"]["answer_blob_sha"] == "def"


def test_shape_answer_file_for_problem_without_answer():
    v = judge([f("proofs/20/alice-20261130.lean"), f("proofs/20/alice-20261130.answer.lean")],
              "alice", {"test-1", "20"}, {"test-1"})
    assert not v["ok"] and "takes no answer file" in v["errors"][0]


def test_shape_answer_file_with_other_stem_is_an_extra_file():
    v = judge([f("proofs/test-1/alice-20261130.lean"), f("proofs/test-1/alice-20261129.answer.lean")],
              "alice", {"test-1"}, {"test-1"})
    assert not v["ok"] and "also changed" in v["errors"][0]


def test_shape_answer_file_alone():
    v = judge([f("proofs/test-1/alice-20261130.answer.lean")], "alice", {"test-1"}, {"test-1"})
    assert not v["ok"]


def test_lint_answer_and_proof_ok():
    assert lint_answer(ANSWER, T1)["ok"]
    r = lint(PROOF, T1, with_answer=True)
    assert r["ok"], r["findings"] and r["direction"] == "solution"


def test_lint_answer_needs_def_answer_and_statement_header():
    assert not lint_answer(HEADER + "def other : ℕ := 1\n", T1)["ok"]
    assert not lint_answer("import Answer\nnoncomputable def answer : ℕ → ℝ := fun _ => 0\n", T1)["ok"]


def test_lint_answer_file_has_the_same_bans():
    r = lint_answer(HEADER + "noncomputable def answer : ℕ → ℝ := fun _ => sorry\n", T1)
    assert not r["ok"] and any("sorry" in x for x in r["findings"])
    r = lint_answer(HEADER + "axiom a : ℝ\nnoncomputable def answer : ℕ → ℝ := fun _ => a\n", T1)
    assert not r["ok"]


def test_lint_answer_file_may_not_declare_the_target():
    r = lint_answer(ANSWER + "theorem solution : TestOne.Target answer := by\n  exact foo\n", T1)
    assert not r["ok"]


def test_lint_answer_target_without_answer_file():
    r = lint(HEADER + "theorem solution : TestOne.Target answer := by\n  exact foo\n", T1)
    assert not r["ok"] and any("needs an answer file" in x for x in r["findings"])


def test_lint_proof_with_answer_must_import_answer():
    r = lint(HEADER + "theorem solution : TestOne.Target answer := by\n  exact foo\n", T1, with_answer=True)
    assert not r["ok"] and any("import Answer" in x for x in r["findings"])


def test_lint_answer_file_with_non_answer_target():
    p = load(PROBLEMS / "687")
    plain = [t["theorem"] for t in p["targets"] if not t.get("uses_answer")][0]
    r = lint(f"import Answer\ntheorem {plain} : True := by\n  exact foo\n", p, with_answer=True)
    assert not r["ok"] and any("submit it without an answer file" in x for x in r["findings"])


def test_challenge_imports_answer_for_answer_targets():
    src = challenge_source(T1, "solution")
    assert src.startswith("import Answer\n") and "theorem solution : TestOne.Target answer := sorry" in src


def test_run_source_embeds_config_as_lean_string():
    src = run_source(T1)
    assert src.startswith("import Answer\nimport AnswerAudit\n")
    assert "AnswerAudit.run `TestOne.Target `answer" in src
    cfg = config(T1)
    assert "Real.log" in cfg["free"] and "Classical.choose" in cfg["forbidden"]
    assert lean_string('a"b\\c') == '"a\\"b\\\\c"'


def test_parse_takes_the_last_marker_line():
    log = 'ANSWER-AUDIT {"ok": true}\nnoise\nANSWER-AUDIT {"ok": false, "findings": ["x"]}\n'
    assert parse(log) == {"ok": False, "findings": ["x"]}
    assert parse("nothing") is None


def test_report_needs_the_answer_audit():
    stages = {"lint": "success", "compile": "success", "verify": "success"}
    ok = {"ok": True, "findings": [], "direction": "solution"}
    rec = build(T1, ok, stages, {}, {}, {"ok": True, "findings": [], "constants": ["Real.log"]})
    assert rec["verified"] and rec["stages"]["answer"] == "success"
    rec = build(T1, ok, stages, {}, {}, {"ok": False, "findings": ["`Classical.choose` is not allowed"]})
    assert not rec["verified"] and rec["answer_findings"]
    rec = build(T1, ok, stages, {}, {}, None)
    assert not rec["verified"] and rec["stages"]["answer"] == "skipped"


def test_every_answer_problem_is_consistent():
    for p in all_problems(include_tests=True):
        uses = [t for t in p["targets"] if t.get("uses_answer")]
        if uses:
            assert "answer" in p and p["answer"]["target"], p["number"]
            for t in uses:
                assert "answer" in t["type"].split(), (p["number"], t["type"])
        else:
            assert "answer" not in p, p["number"]
    json.loads((PROBLEMS.parent / "checker" / "answer_allowlist.json").read_text())


def test_lint_answer_file_may_not_declare_instances_or_types():
    for bad in ("instance : Inhabited ℝ := ⟨0⟩\n", "attribute [simp] Nat.add_comm\n",
                "@[reducible] def g : ℕ := 1\n", "structure S where\n  x : ℕ\n", "abbrev g : ℕ := 1\n"):
        assert not lint_answer(ANSWER + bad, T1)["ok"], bad


def test_run_source_passes_problem_extras():
    src = run_source(load(PROBLEMS / "161"))
    assert "[`Prod, `Set] [] [`setOf, `Set.ofPred]" in src
    cfg = config(load(PROBLEMS / "592"))
    assert "Ordinal" in cfg["typed"]["HAdd.hAdd"] and "Eq" in cfg["comparisons"]


def test_attack_registry_points_at_answer_problems():
    reg = json.loads((PROBLEMS.parent / "tests" / "lean" / "attacks" / "attacks.json").read_text())["cases"]
    assert len(reg) >= 6
    for name, n in list(reg.items()) + list(json.loads((PROBLEMS.parent / "tests" / "lean" / "attacks" / "attacks.json").read_text()).get("honest", {}).items()):
        assert (PROBLEMS.parent / "tests" / "lean" / "attacks" / name).is_file()
        assert "answer" in load(PROBLEMS / n)
        assert lint_answer((PROBLEMS.parent / "tests" / "lean" / "attacks" / name).read_text(), load(PROBLEMS / n))["ok"]
