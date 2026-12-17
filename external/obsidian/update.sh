#!/usr/bin/env bash
set -euo pipefail

plugins=$(nix eval --raw .#legacyPackages.x86_64-linux.obsidianPlugins \
  --apply 'set: builtins.concatStringsSep "\n" (builtins.attrNames set)')

for plugin in $plugins; do
  echo "=== Обновление $plugin ==="
  nix-update --flake --build \
    "legacyPackages.x86_64-linux.obsidianPlugins.$plugin"
done
