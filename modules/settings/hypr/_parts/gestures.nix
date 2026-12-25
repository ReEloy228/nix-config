{ vars, ... }:
''
  hl.gesture({ fingers = ${toString vars.gestureFingers},     direction = "down", action = function() hl.exec_cmd("caelestia toggle specialws") end })
  hl.gesture({ fingers = ${toString vars.gestureFingersMore}, direction = "down", action = function() hl.exec_cmd("systemctl suspend-then-hibernate") end })
''
