{ lib, ... }:
let
  lua = lib.generators.mkLuaInline;
in
[
  {
    key = "SUPER + Minus";
    handler = lua "hl.dsp.layout('mfact -0.1')";
    repeating = true;
  }
  {
    key = "SUPER + Equal";
    handler = lua "hl.dsp.layout('mfact +0.1')";
    repeating = true;
  }
]
