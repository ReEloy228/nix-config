{ inputs, self, withSystem, ... }:
let
  system = "x86_64-linux";
  obsidianPlugins = withSystem system ({ pkgs, ... }: pkgs.obsidianPlugins);
  insecureAllowed = [ "pnpm-10.34.0" ];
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
          allowInsecurePredicate = pkg:
            (builtins.match "ventoy.*" (pkg.pname or pkg.name or "") != null)
            || (builtins.elem (pkg.name or "") insecureAllowed);
        };
        home-manager.extraSpecialArgs = {
          inherit inputs obsidianPlugins;
        };
      }
    ];
  };
}
