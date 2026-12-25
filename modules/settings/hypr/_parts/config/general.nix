{ vars, ... }:
{
  general = {
    allow_tearing   = false;
    border_size     = vars.windowBorderSize;
    gaps_in         = vars.windowGapsIn;
    gaps_out        = vars.windowGapsOut;
    gaps_workspaces = vars.workspaceGaps;
    layout          = "dwindle";
    col = {
      active_border   = vars.activeWindowBorderColour;
      inactive_border = vars.inactiveWindowBorderColour;
    };
  };
  dwindle = {
    preserve_split = true;
    smart_resizing = true;
    smart_split    = false;
  };
}
