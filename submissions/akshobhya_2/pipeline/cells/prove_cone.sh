#!/usr/bin/env bash
# SAT proof with LibreLane's Yosys: the two branches of the module hyb_pnrn_cone in rtl/hyb_fb.v, the drive-1 netlist
# under NEAT_SYNTH (118 cells) and the code that simulation reads, compute the same function for every input
# (acc[15:0], code[2:0], d_sign, d_mag[7:0], reset).
# Usage (from the challenge repository, after `source env/env.sh`): <submission>/pipeline/cells/prove_cone.sh <work dir>
set -euo pipefail
C="$(cd "$(dirname "$0")" && pwd)"
mkdir -p "$1"; W="$(cd "$1" && pwd)"
LIB="$PDK_ROOT/$PDK/libs.ref/sky130_fd_sc_hd/lib/sky130_fd_sc_hd__tt_025C_1v80.lib"
[[ -s "$W/drive1.lib" ]] || "${NEAT_PYTHON:-python3}" "$C/drive1_lib.py" "$LIB" "$W/drive1.lib" > /dev/null
# the module alone (the rest of hyb_fb.v is not needed, and instantiates cells that are not in the drive-1 library)
awk '/^module hyb_pnrn_cone/{p=1} p{print} /^endmodule/{if(p){exit}}' "$C/../../rtl/hyb_fb.v" > "$W/cone_module.v"
grep -q "^endmodule" "$W/cone_module.v" || { echo "could not extract hyb_pnrn_cone"; exit 1; }
cat > "$W/prove_cone.ys" <<YS
read_liberty $W/drive1.lib
read_verilog -sv $W/cone_module.v
rename hyb_pnrn_cone reference
read_verilog -sv -DNEAT_SYNTH $W/cone_module.v
rename hyb_pnrn_cone design
proc
flatten
opt_clean
miter -equiv -flatten -make_assert reference design miter
hierarchy -top miter
sat -verify -prove-asserts miter
YS
if nix --extra-experimental-features "nix-command flakes" develop --accept-flake-config "$LIBRELANE_ROOT" -c \
     yosys -q -l "$W/prove_cone.log" "$W/prove_cone.ys" > /dev/null 2>&1; then
  echo "hyb_pnrn_cone (AW=16, DB=8): netlist under NEAT_SYNTH equivalent to the simulation code"
else
  echo "hyb_pnrn_cone: NOT EQUIVALENT (see $W/prove_cone.log)"; exit 1
fi
