{ config, ... }:
let
  hasTransparency = config.stylix.opacity.desktop != 1.0;
  transpartsmency = config.stylix.opacity;
in
{
  programs.caelestia-dots.caelestia.shell.settings.appearance = {
    anim.durations.scale = 1.75;
    transparency = {
      enabled = hasTransparency;
      base = transpartsmency.desktop;
      layers = transpartsmency.popups;
    };
  };
}
