{
  lib,
  stdenv,
  fetchFromGitHub,
  fetchPnpmDeps,
  pnpmConfigHook,
  pnpm_11,
  nodejs_24,
  nix-update-script,
}:

let
  version = "2.45.0";

  pkg = fetchFromGitHub {
    owner = "Vinzent03";
    repo = "obsidian-git";
    rev = version;
    hash = "sha256-IieBSBFbaP3VesCQfz5sv8SRzs4mUCTXBDsdBk+wQiw=";
  };
in
stdenv.mkDerivation (finalAttrs: {
  pname = "obsidian-git";
  inherit version;
  src = pkg;

  nativeBuildInputs = [
    nodejs_24
    pnpm_11
    pnpmConfigHook
  ];

  pnpmDeps = fetchPnpmDeps {
    inherit (finalAttrs) pname version src;
    pnpm = pnpm_11;
    fetcherVersion = 4;
    hash = "sha256-fMWmMJxJUeeAAhV9aqg3dja1h+6zEuWeKCAGVFbUWMA=";
  };

  buildPhase = ''
    runHook preBuild
    pnpm run build
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp ./main.js $out/main.js
    cp ./manifest.json $out/manifest.json
    cp ./styles.css $out/styles.css
    runHook postInstall
  '';

  meta = with lib; {
    description = "Integrate Git version control with automatic backup and other advanced features in Obsidian";
    homepage = "https://github.com/Vinzent03/obsidian-git";
    license = licenses.mit;
    platforms = platforms.all;
  };

  passthru.updateScript = nix-update-script { };
})
