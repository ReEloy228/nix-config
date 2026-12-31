{ vars, ... }:
''
  hl.gesture({ fingers = ${toString vars.input.gesture.fingers.base},     direction = "down", action = function() hl.exec_cmd("caelestia toggle specialws") end })
  hl.gesture({ fingers = ${toString vars.input.gesture.fingers.more}, direction = "down", action = function() hl.exec_cmd("systemctl suspend-then-hibernate") end })
''
