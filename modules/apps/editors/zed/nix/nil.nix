{ pkgs, ... }:
{
  home.packages = with pkgs; [ nil ];

  programs.zed-editor.userSettings.lsp.nil.settings.nix.flake.autoArchive = false;
}
