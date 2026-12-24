{ pkgs, ... }:
{
  home.packages = with pkgs; [ serein ];
}
