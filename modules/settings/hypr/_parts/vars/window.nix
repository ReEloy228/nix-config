{ config, ... }:
{
  window = {
    borderSize = 3;
    gaps_in = 10;
    gaps_out = 24;
    workspace_gaps = 3;
    rounding = 10;
    single_window_gaps_out = 16;
    opacity = config.stylix.opacity.desktop;
  };
}
