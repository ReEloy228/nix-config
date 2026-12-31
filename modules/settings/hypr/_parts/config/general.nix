{ vars, ... }:
{
  general = {
    allow_tearing = vars.general.allow_tearing;
    border_size = vars.window.borderSize;
    gaps_in = vars.window.gaps_in;
    gaps_out = vars.window.gaps_out;
    gaps_workspaces = vars.window.workspace_gaps;
    layout = vars.general.layout;
    col = {
      active_border = vars.colors.active;
      inactive_border = vars.colors.inactive;
    };
  };
  dwindle = {
    preserve_split = vars.general.dwindle.preserve_split;
    smart_resizing = vars.general.dwindle.smart_resizing;
    smart_split = vars.general.dwindle.smart_split;
  };
}
