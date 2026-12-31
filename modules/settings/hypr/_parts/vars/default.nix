{ config, lib, ... }:
let
  parts = [
    ./colors.nix
    ./shadow.nix
    ./font.nix
    ./cursor.nix
    ./window.nix
    ./blur.nix
    ./general.nix
    ./group.nix
    ./misc.nix
    ./debug.nix
    ./input.nix
    ./apps.nix
    ./media.nix
    ./kb
  ];
in
lib.foldl' lib.recursiveUpdate { } (map (f: import f { inherit config lib; }) parts)
