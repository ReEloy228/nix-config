{
  config,
  lib,
  pkgs,
  ...
}:

let
  extensionsDir = "${config.home.homeDirectory}/.local/share/zed/extensions/installed";
  extensionName = "unity-engine-ex";

  extensionSrc = pkgs.fetchFromGitHub {
    owner = "Namey5";
    repo = "zed-unity-extension";
    rev = "main";
    hash = "sha256-tv6Ysysz96+slfGQmjTPT3roQzmuUoutJPETUmat+04=";
  };

  installExtension = pkgs.writeShellScript "install-zed-unity-extension" ''
    set -e
    mkdir -p "${extensionsDir}/${extensionName}"
    cp -r ${extensionSrc}/* "${extensionsDir}/${extensionName}/"
    chmod -R u+w "${extensionsDir}/${extensionName}"
  '';

  unity-dap-wrapper = pkgs.writeScriptBin "unity-dap-wrapper" ''
    #!${pkgs.python3}/bin/python3
    import sys, subprocess, json, threading

    # Вычисляем актуальный порт Unity прямо в момент нажатия F5
    try:
        out = subprocess.check_output(["${pkgs.procps}/bin/pgrep", "-f", "Unity -projectpath"], text=True)
        pid = int(out.strip().splitlines()[0])
        port = 56000 + (pid % 1000)
    except Exception:
        port = 56000

    # Запускаем оригинальный mono с адаптером UnityDAP
    proc = subprocess.Popen(
        ["${pkgs.mono}/bin/mono"] + sys.argv[1:],
        stdin=subprocess.PIPE,
        stdout=subprocess.PIPE
    )

    def forward_in():
        while True:
            header = sys.stdin.buffer.readline()
            if not header:
                break
            if header.lower().startswith(b"content-length:"):
                length = int(header.split(b":")[1].strip())
                sys.stdin.buffer.readline() # пустая строка
                body = sys.stdin.buffer.read(length).decode("utf-8")
                msg = json.loads(body)
                if msg.get("command") == "attach" and "arguments" in msg:
                    msg["arguments"]["port"] = port
                new_body = json.dumps(msg).encode("utf-8")
                proc.stdin.write(f"Content-Length: {len(new_body)}\r\n\r\n".encode("ascii") + new_body)
                proc.stdin.flush()

    def forward_out():
        while True:
            data = proc.stdout.read1(4096)
            if not data:
                break
            sys.stdout.buffer.write(data)
            sys.stdout.buffer.flush()

    threading.Thread(target=forward_in, daemon=True).start()
    forward_out()
  '';
in
{
  home.packages = with pkgs; [
    mono
  ];

  home.activation.installZedUnityExtension = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
    ${installExtension}
  '';

  programs.zed-editor.userSettings = {
    dap = {
      UnityDAP = {
        binary = "${unity-dap-wrapper}/bin/unity-dap-wrapper";
      };
    };
  };

  home.file.".config/zed/csharp/debug/mono-template.json".text = ''
    [
      {
        "label": "Attach to Unity (Mono)",
        "adapter": "UnityDAP",
        "request": "attach",
        "monoPath": "${pkgs.mono}/bin/mono",
        "address": "127.0.0.1",
        "port": 56000,
        "logLevel": "warn"
      }
    ]
  '';
}
