{ lib, vars, ... }:
let
  lua = lib.generators.mkLuaInline;
in
[
  {
    key = vars.kb.groups.group;
    handler = lua "hl.dsp.group.toggle()";
  }
  {
    key = vars.kb.groups.ungroup;
    handler = lua "hl.dsp.window.move({ out_of_group = true })";
  }
  {
    key = vars.kb.cycle.next.window;
    handler = lua "hl.dsp.window.cycle_next()";
    repeating = true;
  }
  {
    key = vars.kb.cycle.prev.window;
    handler = lua "hl.dsp.window.cycle_next({ prev = true })";
    repeating = true;
  }
  {
    key = vars.kb.cycle.next.group;
    handler = lua "hl.dsp.group.next()";
    repeating = true;
  }
  {
    key = vars.kb.cycle.prev.group;
    handler = lua "hl.dsp.group.prev()";
    repeating = true;
  }
]
