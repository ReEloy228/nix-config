{ inputs, lib, ... }:
let
  customOverlay = final: prev: {
    godot-mono-unstable = inputs.nixpkgs-unstable.legacyPackages.${prev.stdenv.hostPlatform.system}.godot_4_8-mono;
    soundcloud-desktop = final.callPackage ../external/soundcloud-desktop.nix { };
    palera1n = final.callPackage ../external/palera1n.nix { };
    v2raya = final.callPackage ../external/v2raya.nix { };
    yt-dlp = final.callPackage ../external/yt-dlp.nix { };
    obsidianPlugins = final.callPackage ../external/obsidian { };
    kryoto-desktop = final.callPackage ../external/kryoto-desktop.nix { };
    serein = final.callPackage ../external/serein.nix { };
    caelestia-shell = prev.caelestia-shell.overrideAttrs (old: {
      postPatch = (old.postPatch or "") + ''
        for f in $(find share/caelestia-shell -name '*.qml'); do
          substituteInPlace "$f" \
            --replace-fail 'asynchronous: true' 'asynchronous: false'
        done
      '';
    });
  };
in
{
  flake.overlays = {
    inherit customOverlay;

    default = lib.composeManyExtensions [
      inputs.rust-overlay.overlays.default
      inputs.artcraft-nix.overlays.default
      inputs.zed-extensions.overlays.default
      customOverlay
    ];
  };
}
