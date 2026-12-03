{
  pkgs,
  ...
}:
{
  home.packages = with pkgs; [
    netcoredbg
  ];

  programs.zed-editor.userSettings = {
    dap.netcoredbg = {
      binary = "${pkgs.netcoredbg}/bin/netcoredbg";
    };
  };

  home.file.".config/zed/csharp/debug/clr-template.json".text = ''
    [
      {
        "label": "Attach to .NET (Interactive Terminal)",
        "adapter": "netcoredbg",
        "request": "attach"
      },
      {
        "label": "Launch .NET Core App (No stdin)",
        "adapter": "netcoredbg",
        "request": "launch",
        "program": "''${ZED_WORKTREE_ROOT}/bin/Debug/net10.0/YourProject.dll",
        "cwd": "''${ZED_WORKTREE_ROOT}",
        "build": {
          "command": "dotnet",
          "args": ["build", "''${ZED_WORKTREE_ROOT}/YourProject.csproj", "-p:Configuration=Debug"]
        }
      }
    ]
  '';
}
