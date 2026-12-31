{
  appimageTools,
  fetchurl,
  nix-update-script,
}:

let
  pname = "palera1n";
  version = "3.0.0-beta.5";

  src = fetchurl {
    url = "https://github.com/palera1n/palera1n/releases/download/v${version}/palera1n-linux-x86_64.AppImage";
    hash = "sha256-ERIx3rbS6QLxcnjSs+E4mPxn+aX9JtjRHrehjITOXiM=";
  };

in
appimageTools.wrapType2 {
  inherit pname version src;

  passthru.updateScript = nix-update-script {
    extraArgs = [
      "--version=unstable"
      "--version-regex"
      "^v([0-9]+\\.[0-9]+\\.[0-9]+-beta\\.[0-9]+)$"
    ];
  };
}
