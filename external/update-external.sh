#!/usr/bin/env bash
set -euo pipefail

packages=(
  kryoto-desktop
  palera1n
  serein
  soundcloud-desktop
  v2raya
  yt-dlp
)

for pkg in "${packages[@]}"; do
  echo "--- UPDATING $pkg ---"
  nix-update --flake --use-update-script --build \
    "legacyPackages.x86_64-linux.$pkg"
done
