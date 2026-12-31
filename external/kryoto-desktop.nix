{
  appimageTools,
  fetchurl,
  lib,
  nix-update-script,
}:

let
  pname = "kryoto-desktop";
  version = "0.5.0";

  src = fetchurl {
    url = "https://github.com/Kryoto-Dev/kryoto-desktop/releases/download/v${version}/Kryoto-Desktop_${version}_amd64.AppImage";
    hash = "sha256-M+l3KyRl1mcB2mUq2TdRPWbwF5ayEuC0PvOQWLHqM4E=";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--use-github-releases"
      "--version-regex=^v([0-9]+\\.[0-9]+\\.[0-9]+)$"
    ];
  };

  extraInstallCommands = ''
    install -Dm444 "${appimageContents}/usr/share/applications/Kryoto Desktop.desktop" \
      $out/share/applications/kryoto-desktop.desktop

    if [ -d "${appimageContents}/usr/share/icons" ]; then
      cp -r ${appimageContents}/usr/share/icons $out/share/
    fi
  '';

  meta = with lib; {
    description = "Desktop client for Kryoto game library";
    homepage = "https://github.com/Kryoto-Dev/kryoto-desktop";
    license = licenses.mit;
    platforms = platforms.linux;
  };
}
