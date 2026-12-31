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
    key = vars.kb.session.show;
    handler = lua "hl.dsp.global('caelestia:session')";
  }
  {
    key = vars.kb.session.panels;
    handler = lua "hl.dsp.global('caelestia:showall')";
  }
  {
    key = vars.kb.session.lock;
    handler = lua "hl.dsp.global('caelestia:lock')";
  }
  {
    key = vars.kb.session.clear;
    handler = lua "hl.dsp.global('caelestia:clearNotifs')";
    locked = true;
  }
  {
    key = vars.kb.session.stop;
    handler = hl.dsp.exec_cmd "systemctl --user stop caelestia";
    release = true;
  }
  {
    key = vars.kb.session.start;
    handler = hl.dsp.exec_cmd "systemctl --user restart caelestia";
    release = true;
  }
]
