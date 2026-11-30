"""The problem files are complete and consistent with the vendored statements and the README."""

import json
import re

import pytest

from checker.challenge import challenge_source, config
from checker.problems import PROBLEMS, REPO_ROOT, all_problems, load
from checker.readme import main as readme_main

LAUNCH = {19, 20, 28, 30, 39, 41, 50, 52, 64, 66, 78, 86, 89, 101, 104, 107, 114, 120, 128, 159, 241, 564,
          588, 595, 647, 661, 713, 1029, 1052, 1135, 7, 18, 99, 470, 552}
# Added 2026-11-30: statements fixed here instead of delisted (problems/<n>/problem.json says how).
FIXED = {142, 687, 40, 161, 712, 592, 77, 500, 165, 32, 711, 710, 1191, 132, 708, 604}
# Deliberately not listed (README "Not listed").
NOT_LISTED = {3, 138, 593, 671, 601, 474, 634}


def test_launch_set():
    assert {p["number"] for p in all_problems()} == LAUNCH | FIXED
    assert not NOT_LISTED & {p["number"] for p in all_problems()}
    readme = (REPO_ROOT / "README.md").read_text()
    for n in NOT_LISTED:
        assert f"| [{n}](https://www.erdosproblems.com/{n}) |" in readme.split("## Not listed")[1], n


def test_test_problem_hidden():
    assert all(not p.get("test_only") for p in all_problems())
    assert load(PROBLEMS / "test-0")["test_only"] is True
    assert "test-0" not in (REPO_ROOT / "README.md").read_text()


@pytest.mark.parametrize("p", all_problems(), ids=lambda p: str(p["number"]))
def test_problem_file(p):
    n = p["number"]
    assert p["url"] == f"https://www.erdosproblems.com/{n}"
    assert p["prize"]["usd"] > 0 and p["prize"]["paid_by_this_repository"] is False
    assert p["prize"].get("unclear", False) in (True, False)
    assert p["status"]["commit"] == "3d9fd1caec27bb400ff4a92a513a29965bd99695"
    st = p["statement"]
    src = (REPO_ROOT / st["file"]).read_text()
    assert "Copyright" in src.split("\n", 3)[1]  # licence header kept
    sources = [src]
    if st["source"] == "this repository":
        assert st["module"] == f"statements.«{n}»" and st["file"] == f"statements/{n}.lean"
        assert st["reason"]
        assert "Apache License" in src.split("-/", 1)[0]
        if "corrects" in st:
            assert st["corrects"]["commit"] == "7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc"
            up = (REPO_ROOT / st["corrects"]["file"]).read_text()
            assert f"import FormalConjectures.ErdosProblems.«{n}»" in src and st["corrects"]["file"] in src
            sources.append(up)
    else:
        assert st["source"] == "google-deepmind/formal-conjectures"
        assert st["commit"] == "7efc6d1bc4e8a3ade51d63269ac108058fd6f3cc"
        assert st["module"] == f"FormalConjectures.ErdosProblems.«{n}»"
    names = [t["theorem"] for t in p["targets"]]
    assert names[0] == "solution" and len(set(names)) == len(names)
    assert p["accepts_negation"] == any(t["kind"] == "disproof" for t in p["targets"])
    for t in p["targets"]:
        ns, _, short = t["upstream"].partition(".")
        assert ns == f"Erdos{n}"
        assert re.fullmatch(r"[a-z_]+", t["theorem"])
        if t.get("uses_answer"):
            assert short == "Target" and st["source"] == "this repository"
            assert re.search(r"^def Target \(answer : ", src, re.M)
            assert p["answer"]["target"] == t["upstream"] and t["type"] == f"{t['upstream']} answer"
            assert not t["negated"] and t["kind"] == "proof"
            continue
        assert any(re.search(rf"^theorem {re.escape(short)}\b", x, re.M) for x in sources), t["upstream"]
        assert "answer" not in short
        expect = f"type_of% @{t['upstream']}"
        assert t["type"] == (f"¬ ({expect})" if t["negated"] else expect)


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
    # second wave (2026-11-30): agreed upstream variants
    assert by[40]["targets"][0]["upstream"] == "Erdos40.erdos_40.variants.weaker" and by[40]["accepts_negation"]
    assert by[500]["targets"][0]["upstream"] == "Erdos500.erdos_500.variants.turan_conjecture"
    assert by[165]["targets"][0]["upstream"] == "Erdos165.erdos_165.variants.conjecture"
    # a disproof of the conjectured value is accepted, labelled as claiming no prize (owner ruling 2026-11-30)
    for n in (500, 165):
        neg = [t for t in by[n]["targets"] if t["negated"]]
        assert len(neg) == 1 and "no prize claimed" in neg[0]["label"] and by[n]["accepts_negation"]
    assert by[604]["prize"]["unclear"] and by[604]["targets"][0]["upstream"] == "Erdos604.erdos_604.variants.sqrt_log"
    assert by[32]["targets"][0]["upstream"] == "Erdos32.erdos_32.variants.log_bound" and by[32]["accepts_negation"]
    assert by[711]["targets"][0]["upstream"] == "Erdos711.erdos_711.parts.i"
    assert any(t["upstream"] == "Erdos161.erdos_161.parts.ii" for t in by[161]["targets"])
    assert any(t["upstream"] == "Erdos687.erdos_687.parts.iii" and t["negated"] for t in by[687]["targets"])
    # every sorry'd-answer main theorem is replaced by an answer target
    for n in (142, 687, 161, 712, 592, 77, 500, 165, 710, 1191):
        assert any(t.get("uses_answer") for t in by[n]["targets"]), n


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
