{ ... }:
''
  hl.window_rule({ name = "ws_sysmon", match = { class = "btop" }, workspace = "special:sysmon" })
  hl.window_rule({ name = "ws_music", match = { class = "feishin|Spotify|Supersonic|Cider" }, workspace = "special:music" })
  hl.window_rule({ name = "ws_music_title", match = { initial_title = "Spotify( Free)?" }, workspace = "special:music" })
  hl.window_rule({ name = "ws_comm", match = { class = "discord|equibop|vesktop|whatsapp" }, workspace = "special:communication" })
  hl.window_rule({ name = "ws_todo", match = { class = "Todoist" }, workspace = "special:todo" })
''
