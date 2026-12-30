{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [ hyprkbm ];
  systemd.packages = with pkgs; [ hyprkbm ];
  systemd.user.services.hyprkbm-watch.wantedBy = [ "graphical-session.target" ];
}
