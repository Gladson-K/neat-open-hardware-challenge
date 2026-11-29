#!/usr/bin/env python3
"""Write the leaderboard entry of an evaluated submission (leaderboard/entries/<id>.json) from the results of
evaluate/evaluate.sh and the submission's submission.json. evaluate/submit.sh calls it for the teams' submissions; the
baselines of this repository use it with --organisers, and the baseline, the first record, also with --baseline.

Usage: entry.py <results.json> <submission.json> <out.json> --id <id> --repository <url> --received <time>
                [--commit <sha>] [--challenge-commit <describe>] [--team <name>] [--organisers] [--baseline]
                [--regenerated] [--no-record <reason>]
--received is the arrival time of the submission in UTC, YYYY-MM-DDTHH:MM:SSZ (a date for the baselines); --team
replaces the team name of submission.json; --regenerated records that the regenerated rtl/gen/ and read-out constants
were evaluated (RULES.md, section 8); --no-record records the committee's finding that the entry differs from an
earlier one only in its seeds or in which trained model it ships (RULES.md, section 3): it sets no record. Missing
numbers (an ineligible submission) are written as null. The entry names the team and its members; the contact
address of submission.json is not copied into it.
"""
import argparse
import json
import re
import subprocess
from datetime import datetime, timezone
from pathlib import Path


def describe(root):
    """The commit of this repository, with "-dirty" when a tracked file differs from it; leaderboard/ and
    LEADERBOARD.md aside, which every evaluation changes (evaluate/received.py sets the status of the submission)."""
    def git(*args):
        return subprocess.run(["git", "-C", str(root), *args], capture_output=True, text=True).stdout.strip()
    commit = git("describe", "--always")
    changed = git("status", "--porcelain", "--untracked-files=no", "--", ".", ":!leaderboard", ":!LEADERBOARD.md")
    return (commit + ("-dirty" if changed else "")) or None


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("results", help="results.json of evaluate/evaluate.sh")
    ap.add_argument("submission", help="the evaluated submission.json")
    ap.add_argument("out", help="the entry to write, leaderboard/entries/<id>.json")
    ap.add_argument("--id", required=True, help="the id of the submission, also its folder in submissions/")
    ap.add_argument("--repository", required=True, help="the URL of the team's repository")
    ap.add_argument("--received", required=True,
                    help="the arrival time of the submission, UTC, YYYY-MM-DDTHH:MM:SSZ (orders the tables)")
    ap.add_argument("--commit", default=None, help="the evaluated commit of the team's repository")
    ap.add_argument("--challenge-commit", default=None,
                    help="the commit of this repository the evaluation ran with (default: git describe, with -dirty "
                         "when a file outside leaderboard/ differs from it)")
    ap.add_argument("--team", default=None, help="the team name to show, instead of that of submission.json")
    ap.add_argument("--organisers", action="store_true",
                    help="an entry of the organisers, such as the baselines: listed, sets no record, wins no prize")
    ap.add_argument("--baseline", action="store_true", help="the baseline: the first record of the tables")
    ap.add_argument("--regenerated", action="store_true", help="the regenerated files were evaluated")
    ap.add_argument("--no-record", default=None, metavar="REASON",
                    help="the committee's finding that the entry changes only seeds or the choice of trained model")
    a = ap.parse_args()
    if not re.fullmatch(r"\d{4}-\d{2}-\d{2}(T\d{2}:\d{2}:\d{2}Z)?", a.received):
        raise SystemExit(f"--received {a.received}: YYYY-MM-DDTHH:MM:SSZ (UTC), or a date for the baselines")

    r, s = json.load(open(a.results)), json.load(open(a.submission))
    h = r.get("harden") or {}
    challenge_commit = a.challenge_commit or describe(Path(__file__).resolve().parent.parent)
    entry = {
        "id": a.id, "team": a.team or s.get("team"), "members": s.get("members", []), "repository": a.repository,
        "commit": a.commit, "folder": f"submissions/{a.id}", "organisers": a.organisers,
        "baseline": a.baseline,
        "received": a.received, "evaluated": datetime.now(timezone.utc).date().isoformat(),
        "design": s.get("design"), "clock_period_ns": s.get("clock_period_ns"),
        "score_r2_mean": r["score_r2_mean"], "p_avg_uW_mean": r["p_avg_uW_mean"],
        "cells": h.get("cells"), "cell_area_um2": h.get("cell_area_um2"),
        "die_area_um2": h.get("die_area_um2"), "utilisation_pct": h.get("utilisation_pct"),
        "eligible": r["eligible"], "problems": r["problems"],
        "regeneration": r.get("regeneration"), "regenerated_copy_evaluated": a.regenerated,
        "no_record": a.no_record,
        "sessions": {k: {"r2": v["r2"], "p_avg_uW": v.get("p_avg_uW"), "e_bin_nJ": v.get("e_bin_nJ")}
                     for k, v in r["sessions"].items()},
        "challenge_commit": challenge_commit,
    }
    json.dump(entry, open(a.out, "w"), indent=1)
    number = lambda value, digits: "-" if value is None else f"{value:.{digits}f}"
    print(f"{a.out}: score {number(r['score_r2_mean'], 4)}, P_avg {number(r['p_avg_uW_mean'], 3)} µW, "
          f"eligible {r['eligible']}")


if __name__ == "__main__":
    main()
