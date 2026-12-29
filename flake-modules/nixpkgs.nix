{ inputs, self, ... }:
{
  perSystem = { system, ... }: {
    _module.args.pkgs = import inputs.nixpkgs {
      inherit system;
      overlays = [ self.overlays.default ];
      config = {
        allowUnfree = true;
        permittedInsecurePackages = [
          "pnpm-10.34.0"
        ];
      };
    };
  };
}
