{
  description = "Re Eloy Configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager/release-26.11";

    flake-parts.url = "github:hercules-ci/flake-parts";

    hypr-lua.url = "github:SatelliteDish/hypr-lua";

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix.url = "github:nix-community/stylix/release-26.11";

    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";

    waydroid-script.url = "github:casualsnek/waydroid_script";

    zapret-discord-youtube.url = "github:kartavkun/zapret-discord-youtube";

    quickshell = {
      url = "github:quickshell-mirror/quickshell";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    caelestia-cli = {
      url = "github:caelestia-dots/cli";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
      inputs.quickshell.follows = "quickshell";
      inputs.caelestia-cli.follows = "caelestia-cli";
    };

    caelestia-nixos = {
      url = "github:reeloy228/caelestia-nixos";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };

    hyprkbm = {
      url = "github:phos-org/hyprKBM";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };

    freesmlauncher = {
      url = "github:FreesmTeam/FreesmLauncher";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    kopuz.url = "github:temidaradev/kopuz";

    artcraft-nix = {
      url = "github:ipeglin/artcraft-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    effectcraft = {
      url = "github:storytold/effectcraft";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zed-extensions = {
      url = "github:DuskSystems/nix-zed-extensions";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ flake-parts, ... }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      imports = [
        ./flake-modules/overlays.nix
        ./flake-modules/nixpkgs.nix
        ./flake-modules/packages.nix
        ./flake-modules/nixos.nix
      ];
    };
}
