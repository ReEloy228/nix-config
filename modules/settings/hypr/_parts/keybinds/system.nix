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
    key = vars.kbSession;
    handler = lua "hl.dsp.global('caelestia:session')";
  }
  {
    key = vars.kbShowPanels;
    handler = lua "hl.dsp.global('caelestia:showall')";
  }
  {
    key = vars.kbLock;
    handler = lua "hl.dsp.global('caelestia:lock')";
  }
  {
    key = vars.kbClearNotifs;
    handler = lua "hl.dsp.global('caelestia:clearNotifs')";
    locked = true;
  }
  {
    key = vars.kbRestoreLock;
    handler = hl.dsp.exec_cmd "systemctl --user start caelestia";
    locked = true;
  }
  {
    key = "SUPER + SHIFT + L";
    handler = hl.dsp.exec_cmd "systemctl suspend-then-hibernate";
  }
  {
    key = "CTRL + SUPER + SHIFT + R";
    handler = hl.dsp.exec_cmd "systemctl --user stop caelestia";
    release = true;
  }
  {
    key = "CTRL + SUPER + ALT + R";
    handler = hl.dsp.exec_cmd "systemctl --user restart caelestia";
    release = true;
  }
]
