{ lib, hl, ... }:
let
  lua = lib.generators.mkLuaInline;
in
[
  {
    key = "SUPER + SHIFT + S";
    handler = lua "hl.dsp.global('caelestia:screenshotFreeze')";
  }
  {
    key = "SUPER + SHIFT + ALT + S";
    handler = lua "hl.dsp.global('caelestia:screenshot')";
  }
  {
    key = "SUPER + ALT + R";
    handler = hl.dsp.exec_cmd "caelestia record -s";
  }
  {
    key = "CTRL + ALT + R";
    handler = hl.dsp.exec_cmd "caelestia record";
  }
  {
    key = "SUPER + SHIFT + ALT + R";
    handler = hl.dsp.exec_cmd "caelestia record -r";
  }
  {
    key = "SUPER + SHIFT + C";
    handler = hl.dsp.exec_cmd "hyprpicker -a";
  }
  {
    key = "SUPER + V";
    handler = hl.dsp.exec_cmd "pkill fuzzel || caelestia clipboard";
  }
  {
    key = "SUPER + ALT + V";
    handler = hl.dsp.exec_cmd "pkill fuzzel || caelestia clipboard -d";
  }
  {
    key = "SUPER + Period";
    handler = hl.dsp.exec_cmd "pkill fuzzel || caelestia emoji -p";
  }
  {
    key = "Print";
    handler = hl.dsp.exec_cmd "caelestia screenshot";
    locked = true;
  }
]
