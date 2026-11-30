#!/usr/bin/env bash
# Fetch the macro views that are too large for git (the GDS of the SRAM22 block, 125 MB) from the release assets of the
# challenge repository, and check them. LibreLane checks every file a configuration names, so a design with an SRAM22
# macro needs the GDS even though the flow stops before streamout; flow/harden.sh runs this script when it is missing.
# Usage: flow/macros/fetch.sh
set -euo pipefail
usage() {          # <exit status>
  cat << 'EOF'
usage: flow/macros/fetch.sh
Fetches the layout (GDS) of the SRAM22 macro from the release of the challenge repository and checks it.
EOF
  exit "$1"
}
case "${1:-}" in -h|--help) usage 0 ;; esac
[[ $# -eq 0 ]] || usage 2
cd "$(dirname "$0")"
REPO="neat-symposium/neat-open-hardware-challenge"
declare -A SHA256=(
  [sram22_2048x32m8w8/sram22_2048x32m8w8.gds]=87ea02986172745517e66c6c83a115384cdedc441fbe9026f8022c12e5646953
)
for f in "${!SHA256[@]}"; do
  if [[ ! -f "$f" ]]; then
    echo "fetching $(basename "$f")"
    curl -fL --retry 3 -o "$f.part" "https://github.com/$REPO/releases/download/macro-views-v1/$(basename "$f")"
    mv "$f.part" "$f"
  fi
  sum=$(sha256sum "$f" | cut -d' ' -f1)
  [[ "$sum" == "${SHA256[$f]}" ]] ||
    { echo "$f: SHA-256 $sum differs from ${SHA256[$f]}; delete it and rerun"; exit 1; }
  echo "$f: SHA-256 ok"
done
