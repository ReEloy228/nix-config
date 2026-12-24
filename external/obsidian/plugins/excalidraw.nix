{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nix-update-script,
}:

buildNpmPackage (finalAttrs: {
  pname = "obsidian.plugins.excalidraw";
  version = "2.30.1";

  src = fetchFromGitHub {
    owner = "zsviczian";
    repo = "obsidian-excalidraw-plugin";
    rev = finalAttrs.version;
    hash = "sha256-qqdCBvoFiZMgaFr3yM1usnPdQFHa0TL0sRX86qwNdqg=";
  };

  npmDepsHash = "sha256-O38//YK6UQmbZDX6JLWj/Nwnzm1ylbNzQioGOCLLsa0=";
  npmPackFlags = [ "--ignore-scripts" ];

  # Нужно, если npm ругается на права к кэшу
  makeCacheWritable = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp ./dist/manifest.json $out/manifest.json
    cp ./dist/main.js $out/main.js
    cp ./dist/styles.css $out/styles.css
    runHook postInstall
  '';

  meta = with lib; {
    description = "Edit and view Excalidraw drawings in Obsidian";
    homepage = "https://github.com/zsviczian/obsidian-excalidraw-plugin";
    license = licenses.mit;
    platforms = platforms.all;
  };

  passthru.updateScript = nix-update-script { };
})
