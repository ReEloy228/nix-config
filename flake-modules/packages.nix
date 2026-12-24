{ withSystem, ... }:
{
  perSystem = { pkgs, ... }: {
    packages = {
      inherit (pkgs)
        v2raya
        palera1n
        kryoto-desktop
        soundcloud-desktop
        serein
        ;
    };
  };

  flake.legacyPackages.x86_64-linux = withSystem "x86_64-linux" ({ pkgs, ... }: pkgs);
}
