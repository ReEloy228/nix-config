# ./nixpkgs-overlaid/flake.nix
{
  inputs = {
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    rust-overlay.url = "github:oxalica/rust-overlay";
    # при необходимости добавьте artcraft-nix, zed-extensions и т.д.
  };

  outputs =
    {
      nixpkgs-unstable,
      rust-overlay,
      ...
    }:
    let
      system = "x86_64-linux";
      overlays = [
        rust-overlay.overlays.default
        # ... другие оверлеи
        (final: prev: {
          rustPackages_1_100 = {
            rustPlatform = final.makeRustPlatform {
              cargo = final.rust-bin.stable.latest.default;
              rustc = final.rust-bin.stable.latest.default;
            };
          };
        })
      ];
      pkgs = import nixpkgs-unstable { inherit system overlays; };
    in
    {
      # Экспортируем lib для flake-parts
      lib = nixpkgs-unstable.lib;

      # Экспортируем legacyPackages, которые использует Serein
      legacyPackages.${system} = pkgs;
    };
}
