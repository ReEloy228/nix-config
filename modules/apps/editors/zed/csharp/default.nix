{
  lib,
  pkgs,
  ...
}:

let
  csharp-ls-net10 = pkgs.buildDotnetGlobalTool {
    pname = "csharp-ls";
    version = "0.24.0";
    nugetSha256 = "sha256-hpLTqgxwXiycfTaSd3nliS1quNB3VHLpSDBo+V18a9A=";

    dotnet-sdk = pkgs.dotnet-sdk_10;
    dotnet-runtime = pkgs.dotnet-sdk_10;

    meta = with lib; {
      description = "Roslyn-based LSP language server for C#";
      homepage = "https://github.com";
      license = licenses.mit;
      maintainers = [ ];
      platforms = platforms.linux;
      mainProgram = "csharp-ls";
    };
  };

  lsp-proxy = pkgs.buildGoModule {
    pname = "lsp-proxy";
    version = "0.2.0";

    src = pkgs.fetchFromGitHub {
      owner = "zerx-lab";
      repo = "LspProxy";
      rev = "v0.2.0";
      hash = "sha256-EAcLlWFGQZPp3E+m2vDLnrGHjgzh0qpNusoYu6tVDIo=";
    };

    vendorHash = "sha256-gdNqQMx6lpZwT8ibz+URhAO0t1jqXo9LBk/v5BLcka4=";
    doCheck = false;

    meta = {
      mainProgram = "LspProxy";
    };
  };
in
{
  home.packages = with pkgs; [
    csharp-ls-net10
    dotnet-sdk_10
    lsp-proxy
  ];

  xdg.configFile."lsp-proxy/config.yaml".text = ''
    translate:
      engine: openai
      openai:
        base_url: http://localhost:11434/v1
        api_key: "ollama"
        model: qwen2.5-coder:3b
    proxy:
      target_lang: ru-RU
      cache_size: 30
      translation_timeout: 3000
  '';

  programs.zed-editor.userSettings = {
    languages.CSharp.language_servers = [
      "csharp-ls"
      "!roslyn"
      "!omnisharp"
    ];
    lsp.csharp-ls = {
      binary = {
        path = lib.getExe lsp-proxy;
        arguments = [
          "--"
          (lib.getExe csharp-ls-net10)
        ];
      };
      settings.csharp.locale = "ru-RU";
    };
  };

  programs.zed-editor-extensions.packages = with pkgs.zed-extensions; [ csharp ];
}
