{ vars, ... }:
{
  group = {
    groupbar = {
      col = {
        active      =    vars.activeWindowBorderColour;
        inactive        = vars.inactiveWindowBorderColour;
        locked_active   = vars.activeWindowBorderColour;
        locked_inactive = vars.inactiveWindowBorderColour;
      };
      font_family              = "JetBrains Mono NF";
      font_size                = 15;
      gaps_in                  = 3;
      gaps_out                 = 3;
      gradient_round_only_edges = false;
      gradient_rounding        = 5;
      gradients                = true;
      height                   = 25;
      indicator_height         = 0;
      text_color               = vars.activeWindowBorderColour;
    };
    col = {
      border_active          = vars.activeWindowBorderColour;
      border_inactive        = vars.inactiveWindowBorderColour;
      border_locked_active   = vars.activeWindowBorderColour;
      border_locked_inactive = vars.inactiveWindowBorderColour;
    };
  };
}
