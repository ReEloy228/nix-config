{ pkgs, ... }:
{
  home.packages = with pkgs; [ gnome-software ];
}
