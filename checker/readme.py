"""Render the README's problem table from problems/*/problem.json (test-only problems are left out).

    python -m checker.readme          # rewrite the table in README.md
    python -m checker.readme --check  # exit 1 if README.md is out of date
"""

from __future__ import annotations

import argparse
import sys

from .problems import REPO_ROOT, all_problems

START, END = "<!-- problems:start -->", "<!-- problems:end -->"


def money(p: dict) -> str:
    if p["prize"].get("unclear"):
        return f"prize unclear (site shows ${p['prize']['usd']:,})"
    s = f"${p['prize']['usd']:,}"
    extra = [p["prize"]["original"]] if p["prize"].get("original") else []
    if p["prize"].get("site_shows_usd"):
        extra.append(f"site shows ${p['prize']['site_shows_usd']:,}")
    if extra:
        s += f" ({'; '.join(extra)})"
    return s


def target_cell(p: dict, t: dict) -> str:
    cell = f"`{t['theorem']}`: `{t['type']}`"
    if t.get("uses_answer"):
        cell += f" with an explicit `answer : {p['answer']['type']}`"
    if t.get("label"):
        cell += f" ({t['label']})"
    return cell


def statement_cell(p: dict) -> str:
    if p["statement"]["source"] == "this repository":
        return f"[ours]({p['statement']['file']})"
    return "formal-conjectures"


def table(problems: list[dict]) -> str:
    rows = [
        "| # | prize | targets (theorem name: statement) | disproof accepted | statement | status |",
        "|---|---:|---|---|---|---|",
    ]
    for p in problems:
        targets = "<br>".join(target_cell(p, t) for t in p["targets"])
        rows.append(
            f"| [{p['number']}]({p['url']}) | {money(p)} | {targets} | {'yes' if p['accepts_negation'] else 'no'} "
            f"| {statement_cell(p)} | {p['status']['value']} |"
        )
    return "\n".join(rows)


def render(text: str) -> str:
    head, _, rest = text.partition(START)
    _, _, tail = rest.partition(END)
    return f"{head}{START}\n{table(all_problems())}\n{END}{tail}"


def main(argv: list[str] | None = None) -> int:
    p = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    p.add_argument("--check", action="store_true")
    a = p.parse_args(argv)
    path = REPO_ROOT / "README.md"
    text = path.read_text()
    new = render(text)
    if a.check:
        if new != text:
            print("README.md is out of date: run python -m checker.readme")
            return 1
        return 0
    path.write_text(new)
    return 0


if __name__ == "__main__":
    sys.exit(main())
