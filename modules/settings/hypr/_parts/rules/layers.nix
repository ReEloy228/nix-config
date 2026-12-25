{ ... }:
''
  hl.layer_rule({ match = { namespace = "hyprpicker" },      animation = "fade" })
  hl.layer_rule({ match = { namespace = "logout_dialog" },   animation = "fade" })
  hl.layer_rule({ match = { namespace = "selection" },       animation = "fade" })
  hl.layer_rule({ match = { namespace = "wayfreeze" },       animation = "fade" })
  hl.layer_rule({ match = { namespace = "launcher" },        animation = "popin 80%" })
  hl.layer_rule({ match = { namespace = "launcher" },        blur = true })
  hl.layer_rule({ match = { namespace = "caelestia-(border-exclusion|area-picker)" }, no_anim = true })
  hl.layer_rule({ match = { namespace = "caelestia-(drawers|background)" }, animation = "fade" })
  hl.layer_rule({ match = { namespace = "caelestia-drawers" }, blur = true })
  hl.layer_rule({ match = { namespace = "caelestia-drawers" }, ignore_alpha = 0.57 })
''
