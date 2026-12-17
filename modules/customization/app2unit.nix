{ pkgs, ... }:
{
  home.packages = with pkgs; [ app2unit ];
}
