{ vars, ... }:
{
  misc = {
    allow_session_lock_restore = vars.misc.allow_session_lock_restore;
    animate_manual_resizes = vars.misc.animate_manual_resizes;
    animate_mouse_windowdragging = vars.misc.animate_mouse_windowdragging;
    background_color = vars.colors.background;
    disable_hyprland_logo = vars.misc.disable_hyprland_logo;
    focus_on_activate = vars.misc.focus_on_activate;
    force_default_wallpaper = vars.misc.force_default_wallpaper;
    key_press_enables_dpms = vars.misc.key_press_enables_dpms;
    middle_click_paste = vars.misc.middle_click_paste;
    mouse_move_enables_dpms = vars.misc.mouse_move_enables_dpms;
    session_lock_xray = vars.misc.session_lock_xray;
    vrr = vars.misc.vrr;
  };
  debug = {
    error_position = vars.debug.error_position;
    vfr = vars.debug.vfr;
  };
}
