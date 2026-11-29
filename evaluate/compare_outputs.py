#!/usr/bin/env python3
"""Compare the outputs of two simulations of a submission bin by bin (evaluate/evaluate.sh, step 3: the RTL and the
synthesis view, on the whole test block).

Usage: compare_outputs.py <reference out.txt> <other out.txt> -o <result.json>
Compares every line (out.txt: bin x y latency_ns t_out_ns): the outputs, the latency and the time of each output from
the start of its bin, so that the real time decided on the synthesis view holds for the RTL run too.
Writes {"equal", "bins_reference", "bins_other", "first_difference_bin"} and prints one line; the exit status is 0 when
they are equal.
"""
import argparse
import json


def bins(path):
    try:
        with open(path) as f:
            return [line.split() for line in f if line.strip()]
    except OSError:
        return []


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("reference", help="the output file of the reference run (out.txt of the RTL)")
    ap.add_argument("other", help="the output file to compare with it")
    ap.add_argument("-o", "--out", required=True, help="the result as JSON")
    a = ap.parse_args()
    ref, other = bins(a.reference), bins(a.other)
    first = next((i for i, (x, y) in enumerate(zip(ref, other)) if x != y), None)
    if first is None and (len(ref) != len(other) or not ref):        # a shorter or an empty output differs too
        first = min(len(ref), len(other))
    equal = bool(ref) and first is None
    json.dump({"equal": equal, "bins_reference": len(ref), "bins_other": len(other), "first_difference_bin": first},
              open(a.out, "w"), indent=1)
    print(f"identical to the RTL outputs on all {len(ref)} bins" if equal else
          f"DIFFERENT from the RTL outputs from bin {first} on ({len(ref)} RTL bins, {len(other)} compared)")
    raise SystemExit(0 if equal else 1)


if __name__ == "__main__":
    main()
