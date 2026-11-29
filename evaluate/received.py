#!/usr/bin/env python3
"""Keep the list of received submissions, leaderboard/received.json: one item per submitted repository and commit,
with its id, team, arrival time and status. evaluate/leaderboard.py lists it on the leaderboard page and marks a record
provisional while a submission received before it is waiting or in evaluation; evaluate/submit.sh takes the arrival
time from it and sets the status as the evaluation goes.

Usage: received.py add <id> --team <name> --received <YYYY-MM-DDTHH:MM:SSZ> [--organisers]
       received.py status <id> <status>
       received.py start <id>
       received.py get <id> team|received|status|organisers
add records a submission as waiting, with the arrival time of its e-mail in UTC. A known id is refused. A team has one
submission waiting at a time: a waiting submission of the same team becomes replaced. --organisers marks a submission
of the organisers themselves: its entry is listed, sets no record and wins no prize (RULES.md, section 4), and it makes
no record provisional. get prints one field of a submission (organisers as true or false). status sets the status of a
submission: waiting, in evaluation, evaluated, replaced (the team sent a newer one while this one waited), withdrawn
(by the team) or refused (it failed the check before anything of it ran). start is the first step of
evaluate/submit.sh: the submission must be waiting, or in evaluation when a stopped run is repeated; it is set in
evaluation and its arrival time is printed.
"""
import argparse
import json
import re
import sys
from datetime import datetime
from pathlib import Path

STATUSES = ("waiting", "in evaluation", "evaluated", "replaced", "withdrawn", "refused")
PENDING = ("waiting", "in evaluation")      # a record received after such a submission is provisional
ID = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]*")
RESERVED = ("baseline", "alternative_baseline")   # the ids of the baselines of this repository begin so
TIME = "%Y-%m-%dT%H:%M:%SZ"


def load(path):
    """The list, [] when the file does not exist."""
    return json.loads(path.read_text()) if path.exists() else []


def save(path, items):
    path.write_text(json.dumps(items, indent=1, ensure_ascii=False) + "\n")


def find(items, sid):
    for item in items:
        if item["id"] == sid:
            return item
    sys.exit(f"received.py: {sid} is not in the list of received submissions")


def same_team(a, b):
    return " ".join(a.split()).casefold() == " ".join(b.split()).casefold()


def arrival(text):
    """The arrival time as given, after checking that it is a time in UTC with seconds."""
    try:
        datetime.strptime(text, TIME)
    except ValueError:
        raise argparse.ArgumentTypeError("the arrival time of the e-mail in UTC, YYYY-MM-DDTHH:MM:SSZ") from None
    return text


def submission_id(text):
    if not ID.fullmatch(text) or text.startswith(RESERVED):
        raise argparse.ArgumentTypeError("letters, digits, '.', '_' and '-', not beginning with '.', '_', '-', "
                                         "'baseline' or 'alternative_baseline'")
    return text


def main():
    root = Path(__file__).resolve().parent.parent
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("--file", type=Path, default=root / "leaderboard" / "received.json",
                    help="the list (default: leaderboard/received.json of this repository)")
    actions = ap.add_subparsers(dest="action", required=True, metavar="add | status | start | get")
    add = actions.add_parser("add", help="record a submission as waiting")
    add.add_argument("id", type=submission_id, help="the id of the submission, also its folder in submissions/")
    add.add_argument("--team", required=True, help="the name of the team")
    add.add_argument("--received", required=True, type=arrival, help="the arrival time of the e-mail in UTC")
    add.add_argument("--organisers", action="store_true", help="a submission of the organisers: it sets no record")
    status = actions.add_parser("status", help="set the status of a submission")
    status.add_argument("id", help="the id of the submission")
    status.add_argument("status", choices=STATUSES, help="the new status")
    start = actions.add_parser("start", help="evaluate/submit.sh: set a submission in evaluation, print its arrival "
                                             "time")
    start.add_argument("id", help="the id of the submission")
    get = actions.add_parser("get", help="print one field of a submission")
    get.add_argument("id", help="the id of the submission")
    get.add_argument("field", choices=("team", "received", "status", "organisers"), help="the field")
    a = ap.parse_args()

    items = load(a.file)
    if a.action == "add":
        if any(item["id"] == a.id for item in items):
            sys.exit(f"received.py: {a.id} is already in the list of received submissions")
        for item in items:
            if item["status"] == "waiting" and same_team(item["team"], a.team):
                item["status"] = "replaced"
                print(f"{item['id']}: replaced by {a.id}")
        items.append({"id": a.id, "team": a.team, "received": a.received, "status": "waiting"})
        if a.organisers:
            items[-1]["organisers"] = True
        print(f"{a.id}: waiting ({a.team}, received {a.received})")
    elif a.action == "status":
        find(items, a.id)["status"] = a.status
        print(f"{a.id}: {a.status}")
    elif a.action == "get":
        value = find(items, a.id).get(a.field, False)
        print(str(value).lower() if a.field == "organisers" else value)
        return
    else:
        item = find(items, a.id)
        if item["status"] not in PENDING:
            sys.exit(f"received.py: {a.id} is {item['status']}; only a waiting submission, or one in evaluation, is "
                     "evaluated")
        item["status"] = "in evaluation"
        print(item["received"])
    save(a.file, items)


if __name__ == "__main__":
    main()
