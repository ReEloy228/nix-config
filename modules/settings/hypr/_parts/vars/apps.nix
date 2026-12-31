{ ... }:
{
  apps = {
    terminal = {
      exec = "foot";
      bind = "SUPER + T";
      app2unit = true;
    };
    browser = {
      exec = "zen-beta";
      bind = "SUPER + W";
      app2unit = true;
    };
    editor = {
      exec = "zeditor";
      bind = "SUPER + C";
      app2unit = true;
    };
    explorer = {
      exec = "foot yazi";
      bind = "SUPER + E";
      app2unit = true;
    };
    binds = {
      exec = "hyprkbm";
      bind = "SUPER + F1";
      app2unit = false;
    };
    search = {
      exec = "fuzzel";
      bind = "SUPER + SPACE";
      app2unit = false;
    };
  };
}
