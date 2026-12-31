{ lib, vars, ... }:
let
  lua = lib.generators.mkLuaInline;
  wsBinds = lib.concatMap (
    i:
    let
      key = if i == 10 then "0" else toString i;
    in
    [
      {
        key = "${vars.kb.workspaces.go_to} + ${key}";
        handler = lua "hl.dsp.focus({ workspace = ${toString i} })";
      }
      {
        key = "${vars.kb.workspaces.move_to} + ${key}";
        handler = lua "hl.dsp.window.move({ workspace = ${toString i} })";
      }
    ]
  ) (lib.range 1 10);
in
wsBinds
++ [
  {
    key = vars.kb.workspaces.special.to;
    handler = lua "hl.dsp.window.move({ workspace = 'special:special' })";
  }
  {
    key = vars.kb.workspaces.special.out;
    handler = lua "hl.dsp.window.move({ workspace = 'e+0' })";
  }
  {
    key = vars.kb.workspaces.next;
    handler = lua "hl.dsp.focus({ workspace = 'e-1' })";
    repeating = true;
  }
  {
    key = vars.kb.workspaces.prev;
    handler = lua "hl.dsp.focus({ workspace = 'e+1' })";
    repeating = true;
  }
  {
    key = vars.kb.windows.move.next;
    handler = lua "hl.dsp.window.move({ workspace = 'e-1' })";
    repeating = true;
  }
  {
    key = vars.kb.windows.move.prev;
    handler = lua "hl.dsp.window.move({ workspace = 'e+1' })";
    repeating = true;
  }
]
