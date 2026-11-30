# Setting up

You need a PC with Linux on x86-64. We use Ubuntu 24.04, and tested the steps below there from an empty home
directory. We did not test Windows with WSL 2, and we did not test macOS.

| You want to | You install | Disk | Download |
|---|---|---|---|
| train and simulate the starter design and the two baselines | steps 1 and 2: Icarus Verilog and Python | 5 GB with the data | 2.5 GB |
| place, route and measure a design | also steps 3 and 4: LibreLane and the PDK | 8 GB more | 1.2 GB |
| train on an NVIDIA GPU | also step 5 | 4 GB more | 2.5 GB |

**Before you start** you need `git`, `curl`, a C compiler and Python 3.12 with its `venv` module. On Ubuntu:

    sudo apt install git curl build-essential python3.12-venv

The Python packages of the challenge are pinned and have no builds for Python 3.13. If your system has another
Python, get 3.12 in any way you like and use it in step 2.

If you install into the folders used below, `source env/env.sh` finds everything and you set no variable. The
script needs bash, and you source it again in every new terminal.

## 1. Icarus Verilog (2.5 GB on disk)

The simulator comes with the OSS CAD Suite of YosysHQ. Unpack the release of 24 October 2026 in your home directory:

    cd ~
    F=oss-cad-suite-linux-x64-20261024.tgz
    curl -fLO https://github.com/YosysHQ/oss-cad-suite-build/releases/download/2026-10-24/$F
    tar -xzf $F && rm $F

## 2. Python (0.9 GB on disk)

In the folder of the repository:

    python3 -m venv .venv
    .venv/bin/pip install numpy==1.26.4 h5py==3.16.0
    .venv/bin/pip install torch==2.2.2 --index-url https://download.pytorch.org/whl/cpu

This is PyTorch for the CPU. The data preparation, the starter design and the two baselines need nothing more.

Now `source env/env.sh`, and continue with the quick start of [`README.md`](../README.md): get the data and train
the starter design. Come back for the next steps when you want to place and route.

## 3. Nix and LibreLane (5.5 GB on disk, about 15 minutes)

LibreLane and its tools (OpenROAD, Yosys, OpenSTA) come as a Nix environment. Install Nix with the binary cache of
the FOSSi Foundation, which holds the tools ready to use. Without that cache Nix compiles them, which takes hours.
The command is the one of the [LibreLane documentation][librelane-nix]. It asks for your password once.

[librelane-nix]: https://librelane.readthedocs.io/en/stable/installation/nix_installation/installation_linux.html

    curl --proto '=https' --tlsv1.2 -fsSL https://artifacts.nixos.org/nix-installer |
      sh -s -- install --no-confirm --extra-conf "
        extra-substituters = https://nix-cache.fossi-foundation.org
        extra-trusted-public-keys = nix-cache.fossi-foundation.org:3+K59iFwXqKsL7BNu6Guy0v+uTlwsxYQxjspXzqLYQs=
        extra-experimental-features = nix-command flakes
    "

If Nix is already on your computer, add the three `extra-...` lines to `/etc/nix/nix.conf` instead and restart its
daemon with `sudo pkill nix-daemon`.

Open a new terminal. Then get LibreLane 3.0.16 and let Nix fetch its tools:

    git clone --branch 3.0.16 https://github.com/librelane/librelane ~/librelane
    nix develop ~/librelane -c librelane --version

The second command downloads 0.9 GB the first time and then prints `LibreLane v3.0.16`. If it starts to compile
tools instead, the binary cache is not set up: stop it and check the three lines above. A warning about
`builtins.derivation` is harmless.

## 4. The PDK (2.2 GB on disk)

    nix develop ~/librelane -c ciel enable --pdk-root ~/.ciel --pdk-family sky130 \
        8afc8346a57fe1ab7934ba5a6056ea8b43078e71

Check the installation with the starter design. Place and route and the power of one session take about ten
minutes:

    source env/env.sh
    flow/harden.sh  submission_template indy_20160630_01 work/starter_h
    flow/measure.sh submission_template indy_20160630_01 work/starter_h/runs/accepted work/starter_m

The first command ends with `PASS` and the place of the accepted layout, after about four minutes. The second takes
about five minutes and writes the average power, 0.553 µW, to `work/starter_m/measure.json` (`p_total_uW`).

## 5. PyTorch for an NVIDIA GPU (optional, 4.5 GB on disk)

A pipeline that trains on a GPU needs the CUDA build of PyTorch. It replaces the one of step 2, in a fresh
environment:

    rm -rf .venv && python3 -m venv .venv && .venv/bin/pip install -r env/requirements.txt

We train every submission again with this build, torch 2.2.2 for CUDA 12.1.

## The versions

We evaluate with exactly these versions. The flow gives the same numbers on every run with them.

| Tool | Version | Used for |
|---|---|---|
| LibreLane | 3.0.16, with its OpenROAD (`dcf3613`), Yosys 0.62 and OpenSTA 2.7.0 | place and route, timing, power |
| sky130A PDK | open_pdks `8afc8346a57fe1ab7934ba5a6056ea8b43078e71`, through ciel | cells, libraries, simulation models |
| OSS CAD Suite | release 2026-10-24, with Icarus Verilog 14.0 (devel, `s20260301-664-g9cfecc9c9`) | simulation |
| Python | 3.12 with numpy 1.26.4, h5py 3.16.0 and torch 2.2.2 (`env/requirements.txt`) | data, training, scoring |
| C compiler | any | one small tool of the power measurement |

Our computer has an Intel Core Ultra 9 285K with 24 cores, 64 GB of memory and an NVIDIA GeForce RTX 4060 Ti with
8 GB. An evaluation uses 10 threads there.

## Your own folders

`env/env.sh` looks for the tools in these places. To use others, export the variable before you source the script,
or write the exports into a file `env/local.sh`, which the script reads first and git ignores.

| Variable | Default | Meaning |
|---|---|---|
| `OSS_CAD_SUITE` | `~/oss-cad-suite` | the OSS CAD Suite |
| `LIBRELANE_ROOT` | `~/librelane` | the LibreLane checkout |
| `PDK_ROOT`, `PDK` | `~/.ciel`, `sky130A` | the PDK |
| `NEAT_PYTHON` | `.venv/bin/python` of the repository, else `python3` | the Python of every script |
| `NEAT_THREADS` | the number of CPUs, at most 10 | threads for place and route; the tools run at low priority |
| `NEAT_SANDBOX` | `auto` | whether submitted code runs in the sandbox ([`evaluate/README.md`](../evaluate/README.md)) |

The steps that run in the sandbox stop when the disk of the work folder or of the temporary folder runs full: below
2 GB of free space or 100 000 free inodes. If your `/tmp` is small, set `TMPDIR` to a folder on a larger disk.

## How long things take

On our computer, with 10 threads:

| Step | Starter design (8 000 cells) | Alternative baseline (62 000 cells, one SRAM22 block) | Baseline (260 000 cells) |
|---|---|---|---|
| the pipeline: training and generating | 17 s | 4 minutes | 9 minutes |
| simulation of a whole test block | 3 to 8 minutes | 10 to 34 minutes | 35 minutes to 2 hours |
| the same on the synthesis view, the three sessions at the same time | 4 to 10 minutes | 13 to 33 minutes | 3.6 to 10.4 hours |
| place and route | 4 minutes | 3.9 hours | 2 hours |
| simulation of the routed circuit, 5000 bins, and the power | 5 to 10 minutes per session | 2 to 3 hours per session | 4 to 5 hours per session |
| the whole evaluation (`evaluate/evaluate.sh`) | 32 minutes | 8 hours | 17 hours |
| memory at the peak | 2 GB | 6 GB | 21 GB |
| disk for the work folder | 1 GB | 7 GB | 27 GB |

For the two baselines, the peak comes in the power step, where the evaluation measures the three sessions at the same
time. Place and route alone needs 11 GB for the baseline, and the power of one session 7 GB. So a computer with 24 GB of
memory can evaluate the baseline, and one with 16 GB can place and route it and measure one session at a time with
`flow/measure.sh`.
