{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nodejs_22,
  nix-update-script,
}:

let
  nodejs = nodejs_22;
  version = "1.35.0";

  pkg = fetchFromGitHub {
    owner = "platers";
    repo = "obsidian-linter";
    rev = version;
    hash = "sha256-qlje7YqxxYlrsTIBhk0+2ptfU/c0twtvMYSGoDpaMRs=";
  };
in
buildNpmPackage.override { inherit nodejs; } (finalAttrs: {
  pname = "obsidian-linter";
  inherit version;
  src = pkg;

  npmDepsHash = "sha256-oo+p6V+FgMtvXU7Fc0LvW26bCdoPiPb9EnuY2RW0MG4=";

  npmPackFlags = [ "--ignore-scripts" ];
  makeCacheWritable = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp ./main.js $out/main.js
    cp ./manifest.json $out/manifest.json
    runHook postInstall
  '';

  meta = with lib; {
    description = "Formats and styles your notes with a focus on configurability and extensibility";
    homepage = "https://github.com/platers/obsidian-linter";
    license = licenses.mit;
    platforms = platforms.all;
  };

  passthru.updateScript = nix-update-script { };
})
