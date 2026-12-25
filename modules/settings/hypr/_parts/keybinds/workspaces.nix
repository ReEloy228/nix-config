{ lib, vars, ... }:
let
  lua = lib.generators.mkLuaInline;
  wsBinds = lib.concatLists (
    map (
      i:
      let
        key = if i == 10 then "0" else toString i;
      in
      [
        {
          key = "${vars.kbGoToWs} + ${key}";
          handler = lua "hl.dsp.focus({ workspace = ${toString i} })";
        }
        {
          key = "${vars.kbMoveWinToWs} + ${key}";
          handler = lua "hl.dsp.window.move({ workspace = ${toString i} })";
        }
      ]
    ) (lib.range 1 10)
  );
in
wsBinds
++ [
  {
    key = "SUPER + mouse_down";
    handler = lua "hl.dsp.focus({ workspace = 'e-1' })";
  }
  {
    key = "SUPER + mouse_up";
    handler = lua "hl.dsp.focus({ workspace = 'e+1' })";
  }
  {
    key = "SUPER + ALT + mouse_down";
    handler = lua "hl.dsp.window.move({ workspace = 'e-1' })";
  }
  {
    key = "SUPER + ALT + mouse_up";
    handler = lua "hl.dsp.window.move({ workspace = 'e+1' })";
  }
  {
    key = vars.kbToggleSpecialWs;
    handler = lua "hl.dsp.exec_cmd('caelestia toggle specialws')";
  }
  {
    key = "CTRL + SUPER + SHIFT + up";
    handler = lua "hl.dsp.window.move({ workspace = 'special:special' })";
  }
  {
    key = "CTRL + SUPER + SHIFT + down";
    handler = lua "hl.dsp.window.move({ workspace = 'e+0' })";
  }
  {
    key = "SUPER + ALT + S";
    handler = lua "hl.dsp.window.move({ workspace = 'special:special' })";
  }
  {
    key = vars.kbPrevWs;
    handler = lua "hl.dsp.focus({ workspace = 'e-1' })";
    repeating = true;
  }
  {
    key = vars.kbNextWs;
    handler = lua "hl.dsp.focus({ workspace = 'e+1' })";
    repeating = true;
  }
  {
    key = "SUPER + Page_Up";
    handler = lua "hl.dsp.focus({ workspace = 'e-1' })";
    repeating = true;
  }
  {
    key = "SUPER + Page_Down";
    handler = lua "hl.dsp.focus({ workspace = 'e+1' })";
    repeating = true;
  }
  {
    key = "SUPER + ALT + Page_Up";
    handler = lua "hl.dsp.window.move({ workspace = 'e-1' })";
    repeating = true;
  }
  {
    key = "SUPER + ALT + Page_Down";
    handler = lua "hl.dsp.window.move({ workspace = 'e+1' })";
    repeating = true;
  }
  {
    key = "CTRL + SUPER + SHIFT + right";
    handler = lua "hl.dsp.window.move({ workspace = 'e+1' })";
    repeating = true;
  }
  {
    key = "CTRL + SUPER + SHIFT + left";
    handler = lua "hl.dsp.window.move({ workspace = 'e-1' })";
    repeating = true;
  }
]
