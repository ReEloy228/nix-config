{ lib, vars, ... }:
let
  lua = lib.generators.mkLuaInline;

  windowOps = {
    move   = { dsp = "hl.dsp.window.drag()";   keys = vars.kb.windows.move;   };
    resize = { dsp = "hl.dsp.window.resize()"; keys = vars.kb.windows.resize; };
  };
in
lib.concatLists (lib.mapAttrsToList (_: op: [
  {
    key     = op.keys.mouse;
    handler = lua op.dsp;
    mouse   = true;
  }
  {
    key     = op.keys.kb;
    handler = lua op.dsp;
  }
]) windowOps)
