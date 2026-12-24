{ inputs, self, withSystem, ... }:
let
  system = "x86_64-linux";
  obsidianPlugins = withSystem system ({ pkgs, ... }: pkgs.obsidianPlugins);
in
{
  flake.nixosConfigurations.nixos = inputs.nixpkgs.lib.nixosSystem {
    inherit system;

    specialArgs = {
      nixpkgs = inputs.nixpkgs;
      inherit inputs self;
    };

    modules = [
      ../configuration.nix
      {
        nixpkgs.overlays = [ self.overlays.default ];
        nixpkgs.config = {
          allowUnfree = true;
          permittedInsecurePackages = [ "pnpm-10.34.0" ];
        };
        home-manager.extraSpecialArgs = {
          inherit inputs obsidianPlugins;
        };
      }
    ];
  };
}
