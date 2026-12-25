{ vars, ... }:
''
  hl.workspace_rule({ workspace = "w[tv1]s[false]", gaps_out = ${toString vars.singleWindowGapsOut} })
  hl.workspace_rule({ workspace = "f[1]s[false]",   gaps_out = ${toString vars.singleWindowGapsOut} })
''
