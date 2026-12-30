{ config, ... }:

let
  colors = config.lib.stylix.colors.withHashtag;
  polarity = config.stylix.polarity;

  theme = {
    mode = polarity;
    bgVoid = colors.base00;
    bgBase = colors.base01;
    bgSurface = colors.base02;
    bgSurfaceAlt = colors.base03;
    textPrimary = colors.base05;
    textSecondary = colors.base04;
    textTertiary = colors.base03;
    accentPrimary = colors.base0D;
    accentSecondary = colors.base0C;
    accentTertiary = colors.base0B;
    statusCritical = colors.base08;
  };
in
{
  xdg.configFile."hyprkbm/theme.json".text = builtins.toJSON theme;
}
