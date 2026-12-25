{ config, lib, inputs, ... }:

let
  partsDir = ./_parts;
  vars = import (partsDir + "/vars.nix") { inherit config lib; };
  hl = config.programs.hypr-lua.lib;
  keybinds = import (partsDir + "/keybinds") { inherit lib vars hl; };

  extraLua = lib.concatStringsSep "\n\n" [
    (import (partsDir + "/monitors.nix")    { inherit lib; })
    (import (partsDir + "/env.nix")         { inherit vars; })
    (import (partsDir + "/config/animations.nix") { inherit lib; })
    (import (partsDir + "/rules")           { inherit lib vars; })
    (import (partsDir + "/gestures.nix")    { inherit vars; })
    keybinds.extraLua
    ''
      hl.on("config.reloaded", function()
        hl.exec_cmd("cp -L --no-preserve=mode --update=none /home/user/.config/hypr/scheme/default.lua /home/user/.config/hypr/scheme/current.lua")
      end)
      hl.on("hyprland.shutdown", function()
        hl.exec_cmd("systemctl --user stop hyprland-session.target")
      end)
    ''
  ];
in
{
  imports = [
    inputs.hypr-lua.homeManagerModules.default
  ];

  wayland.windowManager.hyprland = {
    enable = true;
    configType = "lua";
    systemd.enable = true;
    xwayland.enable = true;

    settings = {
      config = import (partsDir + "/config") { inherit lib vars; };
    };

    extraConfig = extraLua;
  };

  programs.hypr-lua = {
    enable = true;

    bind = keybinds.normal;

    on.hyprland.start = [
      (hl.exec_cmd "trash-empty 30")
      (hl.exec_cmd "hyprctl setcursor ${vars.cursorTheme} ${toString vars.cursorSize}")
      (hl.exec_cmd "mpris-proxy")
      (hl.exec_cmd "caelestia resizer -d")
      (hl.exec_cmd "dbus-update-activation-environment --systemd QT_QPA_PLATFORMTHEME QT_WAYLAND_DISABLE_WINDOWDECORATION QT_AUTO_SCREEN_SCALE_FACTOR XCURSOR_THEME XCURSOR_SIZE GDK_BACKEND QT_QPA_PLATFORM SDL_VIDEODRIVER CLUTTER_BACKEND ELECTRON_OZONE_PLATFORM_HINT XDG_CURRENT_DESKTOP XDG_SESSION_TYPE XDG_SESSION_DESKTOP _JAVA_AWT_WM_NONREPARENTING && systemctl --user stop hyprland-session.target && systemctl --user start hyprland-session.target")
    ];
  };
}
