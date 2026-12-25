{
  lib,
  vars,
  hl,
  ...
}:
let
  lua = lib.generators.mkLuaInline;
in
[
  {
    key = vars.kbCloseWindow;
    handler = hl.dsp.window.close;
  }
  {
    key = vars.kbWindowFullscreen;
    handler = lua "hl.dsp.window.fullscreen({ mode = 0, action = 'toggle' })";
  }
  {
    key = vars.kbWindowBorderedFullscreen;
    handler = lua "hl.dsp.window.fullscreen({ mode = 1, action = 'toggle' })";
  }
  {
    key = vars.kbToggleWindowFloating;
    handler = lua "hl.dsp.window.float({ action = 'toggle' })";
  }
  {
    key = vars.kbPinWindow;
    handler = lua "hl.dsp.window.pin()";
  }
  {
    key = vars.kbWindowPip;
    handler = hl.dsp.exec_cmd "caelestia resizer pip";
  }
  {
    key = "SUPER + left";
    handler = lua "hl.dsp.focus({ direction = 'left' })";
  }
  {
    key = "SUPER + right";
    handler = lua "hl.dsp.focus({ direction = 'right' })";
  }
  {
    key = "SUPER + up";
    handler = lua "hl.dsp.focus({ direction = 'up' })";
  }
  {
    key = "SUPER + down";
    handler = lua "hl.dsp.focus({ direction = 'down' })";
  }
  {
    key = "SUPER + SHIFT + left";
    handler = lua "hl.dsp.window.move({ direction = 'left' })";
  }
  {
    key = "SUPER + SHIFT + right";
    handler = lua "hl.dsp.window.move({ direction = 'right' })";
  }
  {
    key = "SUPER + SHIFT + up";
    handler = lua "hl.dsp.window.move({ direction = 'up' })";
  }
  {
    key = "SUPER + SHIFT + down";
    handler = lua "hl.dsp.window.move({ direction = 'down' })";
  }
]
