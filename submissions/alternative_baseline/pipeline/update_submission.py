#!/usr/bin/env python3
"""Copy the read-out constants of a session (affine.json, written by gen_weights.py) into submission.json.

Usage: update_submission.py <submission.json> <session> <affine.json>
"""
import json
import sys


def main():
    if len(sys.argv) != 4:
        sys.exit(__doc__)
    submission_path, session, affine_path = sys.argv[1:4]
    with open(submission_path) as f:
        submission = json.load(f)
    with open(affine_path) as f:
        affine = json.load(f)["affine"]
    submission.setdefault("sessions", {}).setdefault(session, {})["affine"] = affine
    with open(submission_path, "w") as f:
        json.dump(submission, f, indent=1, ensure_ascii=False)
        f.write("\n")
    print(f"{submission_path}: sessions.{session}.affine = {affine}")


if __name__ == "__main__":
    main()
