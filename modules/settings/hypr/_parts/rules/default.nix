{ lib, vars, ... }:
lib.concatStringsSep "\n\n" [
  (import ./layers.nix    { inherit lib; })
  (import ./floating.nix  { inherit lib vars; })
  (import ./special.nix   { inherit lib; })
  (import ./workspaces.nix { inherit lib vars; })
]
