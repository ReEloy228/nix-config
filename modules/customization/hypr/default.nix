{ ... }:
{
  wayland.windowManager.hyprland = {
    enable = true;
    #configType = "lua";
    systemd.enable = true;
    xwayland.enable = true;
  };
}
