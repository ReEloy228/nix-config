{ config, ... }:
let
  disk = "/dev/sda5";

  runLimited = builtins.concatStringsSep " " [
    "sudo systemd-run --scope --collect"
    "-p MemoryHigh=10G"
    "-p MemoryMax=13G"
    "-p MemorySwapMax=0"
    "-p CPUWeight=20"
    "-p IOWeight=20"
    "-p IOReadBandwidthMax='${disk} 500M'"
    "-p IOWriteBandwidthMax='${disk} 500M'"
  ];

  buildFlags = "-K --cores=2 --max-jobs=2";
  buildDir = config.nix.settings.build-dir;

  rebuildCmd = "${runLimited} nixos-rebuild --flake /etc/nixos#nixos";
  syncCmd = "sudo lua /etc/nixos/system/scripts/sync/sync.lua /home/user/Projects/nixos-config --ignore-file /etc/nixos/system/scripts/sync/sync.ignore --dontsync-file /etc/nixos/system/scripts/sync/dontsync.ignore";
  #themeCmd = "sudo -E python3 /etc/nixos/system/scripts/caelestia-theme/theme_generator.py /etc/nixos/system/software/customize/stylix/caelestia-theme.yaml";
  themeCmd = "sudo -E lua /etc/nixos/system/scripts/caelestia-theme/theme_generator.lua /etc/nixos/system/software/customize/stylix/caelestia-theme.yaml";
  linesCmd = "lua /etc/nixos/system/scripts/other/count_lines.lua /etc/nixos";
in
{
  programs.fish.shellAliases = {
    nixos-sync = syncCmd;
    nixos-theme-sync = themeCmd;
    nixos-lines = linesCmd;

    nixos-switch = "nixos-sync && nixos-switch-without-sync";
    nixos-switch-without-sync = "nixos-theme-sync && ${rebuildCmd} switch ${buildFlags}";

    nixos-switch-warn-trace =
      "sudo nixos-sync && nixos-theme-sync && "
      + "${rebuildCmd} switch ${buildFlags} --impure --show-trace "
      + "NIX_ABORT_ON_WARN=1";

    nixos-build = "nixos-sync && nixos-build-without-sync";
    nixos-build-without-sync = "nixos-theme-sync && ${rebuildCmd} build ${buildFlags}";
    nixos-build-warn-trace =
      "nixos-sync && nixos-theme-sync && "
      + "${rebuildCmd} build ${buildFlags} --impure --show-trace "
      + "NIX_ABORT_ON_WARN=1";

    nixos-boot = "nixos-sync && ${rebuildCmd} boot ${buildFlags}";
    nixos-test = "nixos-sync && ${rebuildCmd} test ${buildFlags}";

    nixos-rollback = "${rebuildCmd} switch --rollback";

    nixos-repair = "${runLimited} nix-store --verify --check-contents --repair";

    nixos-clean = "${runLimited} sh -c 'nix-collect-garbage -d && nix store optimise && rm -rf ${buildDir}/*'";
    nixos-gc = "${runLimited} nix-collect-garbage -d";
    nixos-opt = "${runLimited} nix store optimise";

    nixos-old = "${runLimited} sh -c 'nix-env -p /nix/var/nix/profiles/system --delete-generations old && nix-collect-garbage'";

    nixos-size = "du -sh /nix/store 2>/dev/null || echo 'Nix store not accessible'";
    nixos-gen = "nix-env --list-generations --profile /nix/var/nix/profiles/system";
  };
}
