{ lib, vars, ... }:
lib.foldl' lib.recursiveUpdate {} [
  (import ./general.nix    { inherit vars; })
  (import ./decoration.nix { inherit vars; })
  (import ./input.nix      { inherit vars; })
  (import ./misc.nix       { inherit vars; })
  (import ./group.nix      { inherit vars; })
]
