{ lib, vars, ... }:
let
  lua = lib.generators.mkLuaInline;
in
[
  {
    key = vars.kbToggleGroup;
    handler = lua "hl.dsp.group.toggle()";
  }
  {
    key = vars.kbUngroup;
    handler = lua "hl.dsp.window.move({ out_of_group = true })";
  }
  {
    key = "SUPER + SHIFT + Comma";
    handler = lua "hl.dsp.group.lock({ action = 'toggle' })";
  }
  {
    key = "ALT + Tab";
    handler = lua "hl.dsp.window.cycle_next()";
    repeating = true;
  }
  {
    key = "SHIFT + ALT + Tab";
    handler = lua "hl.dsp.window.cycle_next({ prev = true })";
    repeating = true;
  }
  {
    key = "CTRL + ALT + Tab";
    handler = lua "hl.dsp.group.next()";
    repeating = true;
  }
  {
    key = "CTRL + SHIFT + ALT + Tab";
    handler = lua "hl.dsp.group.prev()";
    repeating = true;
  }
]
