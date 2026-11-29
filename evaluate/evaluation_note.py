#!/usr/bin/env python3
"""Write EVALUATION.md of a folder in submissions/ from its leaderboard entry: where the submission comes from and what
the evaluation found. The same note for the teams' submissions (written by evaluate/submit.sh) and the baselines of
this repository.

Usage: evaluation_note.py <leaderboard/entries/<id>.json> <submissions/<folder>/EVALUATION.md>
"""
import argparse
import json

from leaderboard import text


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("entry", help="the leaderboard entry, leaderboard/entries/<id>.json")
    ap.add_argument("out", help="the note to write, submissions/<id>/EVALUATION.md")
    a = ap.parse_args()
    out = a.out
    e = json.load(open(a.entry))
    organisers = e.get("organisers", False)
    score, power = e.get("score_r2_mean"), e.get("p_avg_uW_mean")
    die, util = e.get("die_area_um2"), e.get("utilisation_pct")
    if e["eligible"] and e.get("baseline"):
        verdict = "yes (the baseline: the first record, which wins no prize)"
    elif e["eligible"]:
        verdict = "yes" + (" (an entry of the organisers: listed, sets no record and wins no prize)" if organisers
                           else "")
    else:
        verdict = "no: " + "; ".join(e.get("problems", []))
    rows = [("team", text(e["team"]))]
    if e.get("members"):                                  # the names are optional (RULES.md, section 6)
        rows.append(("members", ", ".join(text(m) for m in e["members"])))
    rows += [("design", text(e.get("design", ""))),
             ("source", f"{e['repository']}, commit `{e['commit']}`" if e.get("commit") else "this repository"),
             ("evaluated on", e["evaluated"] + (f" with challenge repository `{e['challenge_commit']}`"
                                                if e.get("challenge_commit") else "")),
             ("score (mean test R²)", "-" if score is None else f"{score:.4f}"),
             ("average power", "-" if power is None else f"{power:.2f} µW"),
             ("cells", "-" if e.get("cells") is None else f"{e['cells']:,}".replace(",", " ")),
             ("area of the die", "-" if die is None else f"{die / 1e6:.2f} mm²"
                                                        + ("" if util is None else f" at {util:g} % utilisation")),
             ("eligible", verdict)]
    if e.get("no_record"):
        rows.append(("record", f"none, by the committee's finding: {e['no_record']} (RULES.md, section 3)"))
    if e.get("regenerated_copy_evaluated"):
        rows.append(("regeneration", "the regenerated files differed from the submitted ones; the submitted files were "
                                     "evaluated with the regenerated rtl/gen/ and read-out constants, which are the "
                                     "ones in this folder"))
    lines = [f"# Evaluation: {text(e['team'])}", "", "| | |", "|---|---|"] + [f"| {k} | {v} |" for k, v in rows]
    lines += ["", "The files of this folder are the evaluated submission. `evaluation/` holds the full report "
                  "(`report.md`), the results per session (`results.json`) and the result of our retraining on the "
                  "sandbox data (`regenerate.json`)."]
    open(out, "w").write("\n".join(lines) + "\n")
    print(f"wrote {out}")


if __name__ == "__main__":
    main()
