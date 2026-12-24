{
  lib,
  buildNpmPackage,
  fetchFromGitHub,
  nix-update-script,
  zip,
}:

buildNpmPackage (finalAttrs: {
  pname = "obsidian-encrypt";
  version = "3.1.1";

  src = fetchFromGitHub {
    owner = "meld-cp";
    repo = "obsidian-encrypt";
    rev = finalAttrs.version;
    hash = "sha256-GJ3QB2dEV0WrPkp2WO3nUAEHKwkN0A8r/2BHczqYmQY=";
  };

  npmDepsHash = "sha256-Hb7JCLsnnm30Mcd56NG0R9eNkCbyxOe3pRFL2AJatx8=";

  nativeBuildInputs = [ zip ];

  npmBuildScript = "build";

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp ./dist/meld-encrypt-${finalAttrs.version}/meld-encrypt/main.js $out/main.js
    cp ./dist/meld-encrypt-${finalAttrs.version}/meld-encrypt/manifest.json $out/manifest.json
    cp ./dist/meld-encrypt-${finalAttrs.version}/meld-encrypt/styles.css $out/styles.css
    runHook postInstall
  '';

  meta = with lib; {
    description = "Encrypted notes for Obsidian (whole notes and inline selections)";
    homepage = "https://github.com/meld-cp/obsidian-encrypt";
    license = licenses.mit;
    platforms = platforms.all;
  };

  passthru.updateScript = nix-update-script { };
})
