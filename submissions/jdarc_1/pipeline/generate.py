#!/usr/bin/env python3
"""Generate rtl/gen/<session>/ (neat_config.vh, neat_weights.vh, neat_weights.hex, affine.json)
and update submission.json read-out constants from models/gam_pot3.npz.
"""
import argparse
import json
import sys
from pathlib import Path
import numpy as np

sys.path.insert(0, str(Path(__file__).resolve().parent))
import gam_pot3_int as g


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("session", type=str)
    a = ap.parse_args()
    s = a.session

    root = Path(__file__).resolve().parent.parent
    ckpt = np.load(root / "models" / "gam_pot3.npz", allow_pickle=False)
    meta = json.loads(str(ckpt["meta_json"]))

    W1  = ckpt["W1"]
    W2  = ckpt["W2"]
    Win = ckpt[f"{s}__Win"]
    Wd0 = ckpt[f"{s}__Wd0"]
    Wd3 = ckpt[f"{s}__Wd3"]
    Wd5 = ckpt[f"{s}__Wd5"]
    Wb  = ckpt[f"{s}__Wb"]
    a_c = [float(ckpt[f"{s}__a"][0]), float(ckpt[f"{s}__a"][1])]

    gen_dir = root / "rtl" / "gen" / s
    gen_dir.mkdir(parents=True, exist_ok=True)

    # Identical across all 3 sessions (fixed shared PoT3 trunk + filterbank config)
    g.write_neat_config_vh(gen_dir / "neat_config.vh", meta["H1"], meta["H2"], meta["ks"], meta["qs"],
                           rk3=meta["rk3"], rk5=meta["rk5"], khp=meta["khp"])
    g.write_neat_weights_vh(gen_dir / "neat_weights.vh", W1, W2)

    # Session-specific configuration image (loaded through configuration port)
    g.write_neat_weights_hex(gen_dir / "neat_weights.hex", Win, Wd0, Wd3, Wd5, Wb)

    # Zero-bias read-out scale constants
    aff = {"x": [float(f"{a_c[0]:.10g}"), 0.0], "y": [float(f"{a_c[1]:.10g}"), 0.0]}
    (gen_dir / "affine.json").write_text(json.dumps(aff, indent=1) + "\n")

    sub_path = root / "submission.json"
    sub = json.loads(sub_path.read_text())
    sub.setdefault("sessions", {}).setdefault(s, {})["affine"] = aff
    sub_path.write_text(json.dumps(sub, indent=1, ensure_ascii=False) + "\n")
    print(f"Generated {gen_dir} and updated {sub_path} for {s}")


if __name__ == "__main__":
    main()
