{ pkgs, lib, ... }:
{
  #programs.zed-editor-extensions.packages = with pkgs.zed-extensions; [
  #  mcp-server-godot
  #];

  programs.zed-editor = {
    enable = true;

    userSettings = {
      context_servers = {
        godot = {
          command = "${pkgs.nodejs}/bin/npx";
          args = [ "-y" "@yanhuifair/godot-mcp" "-p" "." ];
          env = {
            GODOT_PATH = lib.getExe pkgs.godot-mono-unstable;
          };
        };
      };

      agent = {
        profiles = {
          write = {
            name = "Write";
            enable_all_context_servers = true;
          };
        };

        tool_permissions = {
          tools = {
            "mcp:godot:*" = {
              default = "allow";
            };
          };
        };
      };
    };
  };
}
