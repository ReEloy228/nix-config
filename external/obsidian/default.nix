{ callPackage }:
{
  advanced-tables = callPackage ./plugins/advanced-tables.nix { };
  calendar = callPackage ./plugins/calendar.nix { };
  dataview = callPackage ./plugins/dataview.nix { };
  editing-toolbar = callPackage ./plugins/editing-toolbar.nix { };
  excalidraw = callPackage ./plugins/excalidraw.nix { };
  image-converter = callPackage ./plugins/image-converter.nix { };
  kanban = callPackage ./plugins/kanban.nix { };
  linter = callPackage ./plugins/linter.nix { };
  obsidian-encrypt = callPackage ./plugins/obsidian-encrypt.nix { };
  obsidian-git = callPackage ./plugins/obsidian-git.nix { };
  ollama-assistant = callPackage ./plugins/ollama-assistant.nix { };
  rss-dashboard = callPackage ./plugins/rss-dashboard.nix { };
  tasks = callPackage ./plugins/tasks.nix { };
}
