{
  pkgs ? import <nixpkgs> { },
  nix-update-script,
}:

let
  pname = "soundcloud-desktop";
  version = "10.3.0";

  src = pkgs.fetchurl {
    url = "https://github.com/zxcloli666/SoundCloud-Desktop/releases/download/${version}/soundcloud-desktop_amd64.AppImage";
    hash = "sha256-4UYkJLMRuF/YDoo6cyOFVxTihyMol9npCeayMKUXbuw=";
  };

  appimageContents = pkgs.appimageTools.extract {
    inherit pname version src;
  };
in
pkgs.appimageTools.wrapType2 {
  inherit pname version src;

  passthru.updateScript = nix-update-script { };

  extraPkgs =
    pkgs: with pkgs; [
      webkitgtk_4_1
      libsoup_3
      glib
      gtk4
      libayatana-appindicator
      alsa-lib
      opus
      ffmpeg
      gst_all_1.gstreamer
      gst_all_1.gst-plugins-base
      gst_all_1.gst-plugins-good
      gst_all_1.gst-plugins-bad
    ];

  extraInstallCommands = ''
    install -Dm644 ${appimageContents}/soundcloud-desktop.desktop $out/share/applications/soundcloud-desktop.desktop
    install -Dm644 ${appimageContents}/soundcloud-desktop.png $out/share/icons/hicolor/128x128/apps/soundcloud-desktop.png

    substituteInPlace $out/share/applications/soundcloud-desktop.desktop \
      --replace-warn 'Exec=soundcloud-desktop' 'Exec=${pname}'
  '';

  meta = with pkgs.lib; {
    description = "Unofficial SoundCloud desktop client";
    homepage = "https://github.com/zxcloli666/SoundCloud-Desktop";
    license = licenses.mit;
    platforms = [ "x86_64-linux" ];
  };
}
