# NEAT Open Hardware Challenge: the tool environment. Usage: source env/env.sh
# The defaults are those of a fresh installation in your home directory (env/SETUP.md); a variable exported before
# sourcing this file keeps its value.
# The settings of one machine go in env/local.sh, which git does not track: when it exists, env.sh sources it first,
# and what it sets replaces the defaults below.
[ -n "${BASH_VERSION:-}" ] || { echo "env/env.sh needs bash: start bash, then source it again" >&2; return 1; }
export NEAT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
if [[ -f "$NEAT_ROOT/env/local.sh" ]]; then
  source "$NEAT_ROOT/env/local.sh"
fi
export PDK_ROOT="${PDK_ROOT:-$HOME/.ciel}"
export PDK="${PDK:-sky130A}"
export LIBRELANE_ROOT="${LIBRELANE_ROOT:-$HOME/librelane}"
export OSS_CAD_SUITE="${OSS_CAD_SUITE:-$HOME/oss-cad-suite}"

# Nix (the LibreLane flake: librelane, openroad, sta) and the OSS CAD Suite (iverilog, vvp, yosys), each added once
if [[ ":$PATH:" != *":/nix/var/nix/profiles/default/bin:"* ]]; then
  _neat_nix=/nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
  [[ -f "$_neat_nix" ]] && source "$_neat_nix"
  unset _neat_nix
  [[ ":$PATH:" == *":/nix/var/nix/profiles/default/bin:"* ]] || export PATH="/nix/var/nix/profiles/default/bin:$PATH"
fi
if [[ -d "$OSS_CAD_SUITE/bin" && ":$PATH:" != *":$OSS_CAD_SUITE/bin:"* ]]; then
  export PATH="$OSS_CAD_SUITE/bin:$PATH"
fi
# A tool that is missing is reported by the script that needs it (neat_needs below); one of another version, here.
NEAT_ICARUS="s20260301-664-g9cfecc9c9"
if command -v iverilog > /dev/null && [[ "$(iverilog -V 2>&1 | head -n 1)" != *"$NEAT_ICARUS"* ]]; then
  echo "env.sh: warning: iverilog is not the pinned version ($NEAT_ICARUS, env/SETUP.md, step 1):" \
       "$(iverilog -V 2>&1 | head -n 1)" >&2
fi
NEAT_OPEN_PDKS="8afc8346a57fe1ab7934ba5a6056ea8b43078e71"
if [[ -d "$PDK_ROOT/$PDK" ]] && ! grep -q "$NEAT_OPEN_PDKS" "$PDK_ROOT/$PDK/SOURCES" 2> /dev/null; then
  echo "env.sh: warning: $PDK_ROOT/$PDK is not open_pdks $NEAT_OPEN_PDKS (env/SETUP.md, step 4)" >&2
fi
# neat_needs <iverilog|librelane|pdk>...: what a script needs; a missing tool stops it with one line that says where to
# get it
neat_needs() {
  local tool missing
  for tool in "$@"; do
    case "$tool" in
      iverilog) command -v iverilog > /dev/null || missing="Icarus Verilog (iverilog): env/SETUP.md, step 1" ;;
      librelane) [[ -f "$LIBRELANE_ROOT/flake.nix" ]] && command -v nix > /dev/null ||
                   missing="Nix and LibreLane in $LIBRELANE_ROOT: env/SETUP.md, step 3" ;;
      pdk) [[ -d "$PDK_ROOT/$PDK" ]] || missing="the $PDK PDK in $PDK_ROOT: env/SETUP.md, step 4" ;;
    esac
    [[ -z "${missing:-}" ]] || { echo "${0#"$NEAT_ROOT"/} needs $missing" >&2; exit 1; }
  done
}

# CPU budget: LibreLane's detailed router gets NEAT_THREADS - 2 threads and STA the other two. The default is the number
# of CPUs, at most 10. Every flow and simulation process runs at low priority (NEAT_LOWPRI), on the CPUs the system
# allows it: the scripts never choose CPUs themselves.
_neat_cpus=$(nproc 2>/dev/null || echo 4)
export NEAT_THREADS="${NEAT_THREADS:-$(( _neat_cpus < 10 ? _neat_cpus : 10 ))}"
export OMP_NUM_THREADS="${OMP_NUM_THREADS:-$NEAT_THREADS}"
NEAT_LOWPRI=(nice -n 10)
unset _neat_cpus

# Python with numpy, h5py and torch (env/requirements.txt): NEAT_PYTHON, else the repository's .venv, else python3
export NEAT_PYTHON="${NEAT_PYTHON:-$NEAT_ROOT/.venv/bin/python}"
[[ -x "$NEAT_PYTHON" ]] || export NEAT_PYTHON=python3
# Python writes no byte code next to the sources: no __pycache__ folders in the repository or in your submission
export PYTHONDONTWRITEBYTECODE=1

# what was found, for the person who sources this file (the scripts discard it)
_neat_later="not installed (needed only for place and route: env/SETUP.md"
echo "NEAT Open Hardware Challenge in $NEAT_ROOT"
if [[ "$NEAT_PYTHON" == python3 ]]; then
  echo "  Python:          python3 of the system (no .venv in the repository: env/SETUP.md, step 2)"
else
  echo "  Python:          $NEAT_PYTHON"
fi
if command -v iverilog > /dev/null; then
  echo "  Icarus Verilog:  $(command -v iverilog)"
else
  echo "  Icarus Verilog:  not installed (env/SETUP.md, step 1)"
fi
if [[ -f "$LIBRELANE_ROOT/flake.nix" ]] && command -v nix > /dev/null; then
  echo "  LibreLane:       $LIBRELANE_ROOT"
else
  echo "  LibreLane:       $_neat_later, step 3)"
fi
if [[ -d "$PDK_ROOT/$PDK" ]]; then
  echo "  PDK:             $PDK_ROOT/$PDK"
else
  echo "  PDK:             $_neat_later, step 4)"
fi
echo "  CPU threads:     $NEAT_THREADS"
unset _neat_later
