{ config, lib, ... }:
{
  stylix.targets.gtk.enable = true;
  gtk = {
    iconTheme = {
      package = lib.mkForce config.stylix.icons.package;
      name = lib.mkForce (
        if config.stylix.polarity == "dark" then config.stylix.icons.dark else config.stylix.icons.light
      );
    };
    cursorTheme = {
      package = lib.mkForce config.stylix.cursor.package;
      name = lib.mkForce config.stylix.cursor.name;
      size = lib.mkForce config.stylix.cursor.size;
    };
  };

  xdg.configFile."gtk-3.0/gtk.css".force = true;
  xdg.configFile."gtk-4.0/gtk.css".force = true;
}
