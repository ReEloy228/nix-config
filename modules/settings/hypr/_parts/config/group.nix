{ vars, ... }:
{
  group = {
    groupbar = {
      col = {
        active = vars.colors.active;
        inactive = vars.colors.inactive;
        locked_active = vars.colors.active;
        locked_inactive = vars.colors.inactive;
      };
      font_family = vars.font.family;
      font_size = vars.font.size;
      gaps_in = vars.group.bar.gaps_in;
      gaps_out = vars.group.bar.gaps_out;
      gradient_round_only_edges = vars.group.bar.gradient_round_only_edges;
      gradient_rounding = vars.group.bar.gradient_rounding;
      gradients = vars.group.bar.gradients;
      height = vars.group.bar.height;
      indicator_height = vars.group.bar.indicator_height;
      text_color = vars.colors.active;
    };
    col = {
      border_active = vars.colors.active;
      border_inactive = vars.colors.inactive;
      border_locked_active = vars.colors.active;
      border_locked_inactive = vars.colors.inactive;
    };
  };
}
