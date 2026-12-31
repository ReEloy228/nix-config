{
  appimageTools,
  fetchurl,
  lib,
  nix-update-script,
}:

let
  pname = "serein";
  version = "1.0.0-nightly.20261230.151";

  src = fetchurl {
    url = "https://github.com/ViceVerse-cz/Serein/releases/download/v${version}/serein-v${version}-Linux-X64.AppImage";
    hash = "sha256-erYXJ9poXze+N56mu3o/321VU74CJxlVDdUx4fNKZ94=";
  };

  appimageContents = appimageTools.extract { inherit pname version src; };
in
appimageTools.wrapType2 {
  inherit pname version src;

  extraPkgs = pkgs: with pkgs; [
    gtk4
    webkitgtk_6_0
    libsoup_3
  ];

  extraInstallCommands = ''
    mkdir -p $out/share/applications
    for f in "${appimageContents}/usr/share/applications"/*.desktop; do
      [ -e "$f" ] || continue
      install -Dm444 "$f" "$out/share/applications/$(basename "$f")"
    done

    if [ -d "${appimageContents}/usr/share/icons" ]; then
      cp -r "${appimageContents}/usr/share/icons" "$out/share/"
    fi
  '';

  meta = with lib; {
    description = "Tiny, performant & 100% native Discord client made in Rust";
    homepage = "https://github.com/ViceVerse-cz/Serein";
    license = licenses.mit;
    platforms = platforms.linux;
  };

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version=unstable"
      "--version-regex"
      "^v([0-9]+\\.[0-9]+\\.[0-9]+-nightly\\.[0-9]+\\.[0-9]+)$"
    ];
  };
}
