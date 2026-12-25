{ lib, vars, ... }:
let
  lua = lib.generators.mkLuaInline;
in
[
  {
    key = "SUPER + mouse:272";
    handler = lua "hl.dsp.window.drag()";
    mouse = true;
  }
  {
    key = vars.kbMoveWindow;
    handler = lua "hl.dsp.window.drag()";
    mouse = true;
  }
  {
    key = "SUPER + mouse:273";
    handler = lua "hl.dsp.window.resize()";
    mouse = true;
  }
  {
    key = vars.kbResizeWindow;
    handler = lua "hl.dsp.window.resize()";
    mouse = true;
  }
]
