{ vars, ... }:
let
  gaps_out = toString vars.window.single_window_gaps_out;
in
''
  hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = ${gaps_out} })
  hl.workspace_rule({ workspace = "f[1]s[false]",   gaps_out = ${gaps_out} })
''
