{ vars, ... }:
{
  misc = {
    allow_session_lock_restore    = true;
    animate_manual_resizes        = false;
    animate_mouse_windowdragging  = false;
    background_color              = vars.backgroundColor;  # ← теперь rgb(RRGGBB), не rgba(...)
    disable_hyprland_logo         = true;
    focus_on_activate             = true;
    force_default_wallpaper       = 0;
    key_press_enables_dpms        = true;
    middle_click_paste            = false;
    mouse_move_enables_dpms       = true;
    session_lock_xray             = true;
    vrr                           = 1;
  };
  debug = {
    error_position = 1;
    vfr            = true;
  };
}
