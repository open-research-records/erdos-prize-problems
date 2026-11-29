"""The problem files are complete and consistent with the vendored statements and the README."""

import json
import re

import pytest

from checker.challenge import challenge_source, config
from checker.problems import PROBLEMS, REPO_ROOT, all_problems, load
from checker.readme import main as readme_main

LAUNCH = {19, 20, 28, 30, 39, 41, 50, 52, 64, 66, 78, 86, 89, 101, 104, 107, 114, 120, 128, 159, 241, 564,
          588, 595, 647, 661, 713, 1029, 1052, 1135, 7, 18, 99, 470, 552}


def test_launch_set():
    assert {p["number"] for p in all_problems()} == LAUNCH


def test_test_problem_hidden():
    assert all(not p.get("test_only") for p in all_problems())
    assert load(PROBLEMS / "test-0")["test_only"] is True
    assert "test-0" not in (REPO_ROOT / "README.md").read_text()


@pytest.mark.parametrize("p", all_problems(), ids=lambda p: str(p["number"]))
def test_problem_file(p):
    n = p["number"]
    assert p["url"] == f"https://www.erdosproblems.com/{n}"
    assert p["prize"]["usd"] > 0 and p["prize"]["paid_by_this_repository"] is False
    assert p["status"]["commit"] == "3d9fd1caec27bb400ff4a92a513a29965bd99695"
    assert p["statement"]["commit"] == "7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc"
    assert p["statement"]["module"] == f"FormalConjectures.ErdosProblems.«{n}»"
    src = (REPO_ROOT / p["statement"]["file"]).read_text()
    assert "Copyright" in src.split("\n", 3)[1]  # licence header kept
    names = [t["theorem"] for t in p["targets"]]
    assert names[0] == "solution" and len(set(names)) == len(names)
    assert p["accepts_negation"] == any(t["kind"] == "disproof" for t in p["targets"])
    assert p["review"].startswith("statement reviewed by agents (") and "signed off by the maintainer, 2026-11-29" in p["review"]
    for t in p["targets"]:
        ns, _, short = t["upstream"].partition(".")
        assert ns == f"Erdos{n}"
        assert re.search(rf"^theorem {re.escape(short)}\b", src, re.M), t["upstream"]
        assert "answer" not in short
        expect = f"type_of% @{t['upstream']}"
        assert t["type"] == (f"¬ ({expect})" if t["negated"] else expect)
        assert re.fullmatch(r"[a-z_]+", t["theorem"])


def test_review_choices():
    by = {p["number"]: p for p in all_problems()}
    assert by[7]["targets"][0]["negated"] and by[7]["targets"][0]["upstream"] == "Erdos7.erdos_7"
    assert by[18]["targets"][0]["upstream"] == "Erdos18.erdos_18a"
    assert by[470]["targets"][0]["upstream"] == "Erdos470.erdos_470.parts.i"
    assert by[552]["targets"][0]["upstream"] == "Erdos552.erdos_552.parts.ii"
    assert {t["kind"] for t in by[99]["targets"]} == {"proof", "disproof"}
    for n in (66, 159, 107, 99):
        assert by[n]["accepts_negation"]
    assert not by[595]["accepts_negation"]  # not disprovable


def test_challenge_source():
    p = load(PROBLEMS / "66")
    src = challenge_source(p, "disproof")
    assert src.startswith("import FormalConjectures.ErdosProblems.«66»\n")
    assert "theorem disproof : ¬ (type_of% @Erdos66.erdos_66) := sorry" in src
    c = config("disproof")
    assert c["theorem_names"] == ["disproof"]
    assert c["permitted_axioms"] == ["propext", "Quot.sound", "Classical.choice"]


def test_readme_in_sync():
    assert readme_main(["--check"]) == 0


def test_notice_and_vendored_licence():
    assert "7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc" in (REPO_ROOT / "NOTICE").read_text()
    assert "Apache License" in (REPO_ROOT / "upstream" / "LICENSE").read_text()


def test_toolchain_pins():
    assert (REPO_ROOT / "lean-toolchain").read_text().strip() == "leanprover/lean4:v4.33.1"
    manifest = json.loads((REPO_ROOT / "lake-manifest.json").read_text())
    mathlib = next(p for p in manifest["packages"] if p["name"] == "mathlib")
    assert mathlib["rev"] == "0df444a360eaa60ab8c11dca51a86af692955474"
    tools = json.loads((REPO_ROOT / "checker" / "tools.json").read_text())
    assert tools["lean"]["version"] == "v4.33.1"
