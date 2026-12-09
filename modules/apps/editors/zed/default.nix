{ pkgs, inputs, ... }:
{
  imports = [ inputs.zed-extensions.homeManagerModules.default ];

  home.packages = with pkgs; [
    zed-editor
    nodejs
  ];

  programs.zed-editor = {
    enable = true;
    userSettings.vim_mode = false;
  };

  programs.zed-editor-extensions.enable = true;
}
