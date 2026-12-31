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
    key = vars.kb.windows.close;
    handler = hl.dsp.window.close;
  }
  {
    key = vars.kb.windows.fullscreen.base;
    handler = lua "hl.dsp.window.fullscreen({ mode = 0, action = 'toggle' })";
  }
  {
    key = vars.kb.windows.fullscreen.bordered;
    handler = lua "hl.dsp.window.fullscreen({ mode = 1, action = 'toggle' })";
  }
  {
    key = vars.kb.windows.floating.toggle;
    handler = lua "hl.dsp.window.float({ action = 'toggle' })";
  }
  {
    key = vars.kb.windows.floating.focus;
    handler = lua "hl.dsp.focus({ window = 'floating' })";
  }
  {
    key = vars.kb.windows.floating.cycle;
    handler = lua "function()
      hl.dispatch(hl.dsp.window.cycle_next())
      hl.dispatch(hl.dsp.window.alter_zorder({ mode = 'top' }))
    end";
  }
  {
    key = vars.kb.windows.pin;
    handler = lua "hl.dsp.window.pin()";
  }
  {
    key = vars.kb.windows.direction.left;
    handler = lua "hl.dsp.focus({ direction = 'left' })";
  }
  {
    key = vars.kb.windows.direction.right;
    handler = lua "hl.dsp.focus({ direction = 'right' })";
  }
  {
    key = vars.kb.windows.direction.up;
    handler = lua "hl.dsp.focus({ direction = 'up' })";
  }
  {
    key = vars.kb.windows.direction.down;
    handler = lua "hl.dsp.focus({ direction = 'down' })";
  }
  {
    key = vars.kb.windows.move.left;
    handler = lua "hl.dsp.window.move({ direction = 'left' })";
  }
  {
    key = vars.kb.windows.move.right;
    handler = lua "hl.dsp.window.move({ direction = 'right' })";
  }
  {
    key = vars.kb.windows.move.up;
    handler = lua "hl.dsp.window.move({ direction = 'up' })";
  }
  {
    key = vars.kb.windows.move.down;
    handler = lua "hl.dsp.window.move({ direction = 'down' })";
  }
]
