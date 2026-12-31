{ config, ... }:
let
  colors = config.lib.stylix.colors;
in
{
  colors = {
    active = "rgba(${colors.base0D}e6)";
    inactive = "rgba(${colors.base03}11)";
    background = "rgb(${colors.base02})";
  };
}
