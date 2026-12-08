#!/usr/bin/env python3
"""Keep the list of received submissions, leaderboard/received.json: one item per submitted repository and commit,
with its id, team, arrival time, status and, when known, the name of the design, the repository and the commit.
evaluate/leaderboard.py shows it on the leaderboard page as the queue and marks a record provisional while a
submission received before it is waiting, in evaluation or in review; evaluate/submit.sh takes the arrival time from
it and sets the status as the evaluation goes.

Usage: received.py add <id> --team <name> --received <YYYY-MM-DDTHH:MM:SSZ> [--design <name>] [--repository <url>]
                       [--commit <hash>] [--organisers]
       received.py set <id> [--design <name>] [--repository <url>] [--commit <hash>] [--organisers yes|no]
       received.py status <id> <status>
       received.py start <id>
       received.py get <id> team|received|status|organisers|design|repository|commit
add records a submission as waiting, with the arrival time of its e-mail in UTC. A known id is refused. A team has one
submission waiting at a time: a waiting submission of the same team becomes replaced. --organisers marks a submission
of the organisers themselves: its entry is listed, sets no record and wins no prize (RULES.md, section 4), and it makes
no record provisional. set fills in or corrects the design, the repository, the commit or the mark of the organisers.
get prints one field of a submission (organisers as true or false). status sets the status of a submission: waiting,
in evaluation, in review (evaluated, the organisers review the result before it is published), evaluated (reviewed and
published), replaced (the team sent a newer one while this one waited), withdrawn (by the team) or refused (it failed
the check before anything of it ran). start is the first step of evaluate/submit.sh: the submission must be waiting,
or in evaluation when a stopped run is repeated; it is set in evaluation and its arrival time is printed.
A change reads and writes the list under a lock on the file, so that two scripts that change it at the same moment
wait for each other and no change is lost.
"""
import argparse
import fcntl
import json
import os
import re
import sys
from contextlib import contextmanager
from datetime import datetime
from pathlib import Path

STATUSES = ("waiting", "in evaluation", "in review", "evaluated", "replaced", "withdrawn", "refused")
PENDING = ("waiting", "in evaluation", "in review")      # a record received after such a submission is provisional
STARTABLE = ("waiting", "in evaluation")                 # in evaluation: a stopped run is repeated
FIELDS = ("design", "repository", "commit")
ID = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]*")
RESERVED = ("baseline", "alternative_baseline")   # the ids of the baselines of this repository begin so
TIME = "%Y-%m-%dT%H:%M:%SZ"


def load(path):
    """The list, [] when the file does not exist or is empty; read under a shared lock, so never half written."""
    if not path.exists():
        return []
    with open(path, encoding="utf-8") as f:
        fcntl.flock(f, fcntl.LOCK_SH)
        text = f.read()
    return json.loads(text) if text.strip() else []


@contextmanager
def changed(path):
    """The list to change, read and written again under an exclusive lock on the file. Nothing is written when the
    change stops with an error."""
    with open(path, "a+", encoding="utf-8") as f:                     # created when it does not exist
        fcntl.flock(f, fcntl.LOCK_EX)
        f.seek(0)
        text = f.read()
        items = json.loads(text) if text.strip() else []
        yield items
        f.seek(0)
        f.truncate()
        f.write(json.dumps(items, indent=1, ensure_ascii=False) + "\n")
        f.flush()
        os.fsync(f.fileno())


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
    actions = ap.add_subparsers(dest="action", required=True, metavar="add | set | status | start | get")
    add = actions.add_parser("add", help="record a submission as waiting")
    add.add_argument("id", type=submission_id, help="the id of the submission, also its folder in submissions/")
    add.add_argument("--team", required=True, help="the name of the team")
    add.add_argument("--received", required=True, type=arrival, help="the arrival time of the e-mail in UTC")
    add.add_argument("--organisers", action="store_true", help="a submission of the organisers: it sets no record")
    for field, text in (("design", "the name of the design"), ("repository", "the address of the repository"),
                        ("commit", "the submitted commit")):
        add.add_argument(f"--{field}", help=text)
    change = actions.add_parser("set", help="fill in or correct fields of a submission")
    change.add_argument("id", help="the id of the submission")
    for field, text in (("design", "the name of the design"), ("repository", "the address of the repository"),
                        ("commit", "the submitted commit")):
        change.add_argument(f"--{field}", help=text)
    change.add_argument("--organisers", choices=("yes", "no"), help="whether it is a submission of the organisers")
    status = actions.add_parser("status", help="set the status of a submission")
    status.add_argument("id", help="the id of the submission")
    status.add_argument("status", choices=STATUSES, help="the new status")
    start = actions.add_parser("start", help="evaluate/submit.sh: set a submission in evaluation, print its arrival "
                                             "time")
    start.add_argument("id", help="the id of the submission")
    get = actions.add_parser("get", help="print one field of a submission")
    get.add_argument("id", help="the id of the submission")
    get.add_argument("field", choices=("team", "received", "status", "organisers") + FIELDS, help="the field")
    a = ap.parse_args()

    if a.action == "get":
        value = find(load(a.file), a.id).get(a.field, False if a.field == "organisers" else "")
        print(str(value).lower() if a.field == "organisers" else value)
        return
    with changed(a.file) as items:
        if a.action == "add":
            if any(item["id"] == a.id for item in items):
                sys.exit(f"received.py: {a.id} is already in the list of received submissions")
            for item in items:
                if item["status"] == "waiting" and same_team(item["team"], a.team):
                    item["status"] = "replaced"
                    print(f"{item['id']}: replaced by {a.id}")
            items.append({"id": a.id, "team": a.team, "received": a.received, "status": "waiting"})
            items[-1].update({field: getattr(a, field) for field in FIELDS if getattr(a, field)})
            if a.organisers:
                items[-1]["organisers"] = True
            print(f"{a.id}: waiting ({a.team}, received {a.received})")
        elif a.action == "set":
            item = find(items, a.id)
            item.update({field: getattr(a, field) for field in FIELDS if getattr(a, field) is not None})
            if a.organisers == "yes":
                item["organisers"] = True
            elif a.organisers == "no":
                item.pop("organisers", None)
            print(f"{a.id}: " + ", ".join(f"{k} {v}" for k, v in item.items() if k not in ("id",)))
        elif a.action == "status":
            find(items, a.id)["status"] = a.status
            print(f"{a.id}: {a.status}")
        else:
            item = find(items, a.id)
            if item["status"] not in STARTABLE:
                sys.exit(f"received.py: {a.id} is {item['status']}; only a waiting submission, or one in evaluation, "
                         "is evaluated")
            item["status"] = "in evaluation"
            print(item["received"])


if __name__ == "__main__":
    main()
