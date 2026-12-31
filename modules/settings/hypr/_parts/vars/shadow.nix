{ config, ... }:
let
  colors = config.lib.stylix.colors;
in
{
  shadow = {
    color = "rgba(${colors.base00}d4)";
    enabled = true;
    range = 10;
    render_power = 2;
  };
}
