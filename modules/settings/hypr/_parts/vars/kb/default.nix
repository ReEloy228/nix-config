{ config, lib, ... }:
let
  parts = [
    ./session.nix
    ./screenshot.nix
    ./clipboard.nix
    ./workspaces.nix
    ./windows.nix
    ./groups.nix
    ./cycle.nix
    ./layout.nix
    ./media.nix
    ./brightness.nix
  ];
in
lib.foldl' lib.recursiveUpdate { } (map (f: import f { inherit config lib; }) parts)
