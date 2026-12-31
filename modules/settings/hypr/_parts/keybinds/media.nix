{ lib, hl, vars, ... }:
let
  lua = lib.generators.mkLuaInline;

  mediaActions = {
    volumeUp   = { cmd = "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ ${toString vars.media.volume.step}%+"; locked = true; repeating = true; };
    volumeDown = { cmd = "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ ${toString vars.media.volume.step}%-"; locked = true; repeating = true; };
    mute       = { cmd = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"; locked = true; };
    playPause  = { global = "caelestia:mediaToggle"; locked = true; };
    next       = { global = "caelestia:mediaNext"; locked = true; };
    prev       = { global = "caelestia:mediaPrev"; locked = true; };
    stop       = { global = "caelestia:mediaStop"; locked = true; };
  };

  mediaBinds = lib.mapAttrsToList (name: action: {
    key = vars.kb.media.${name};
    handler =
      if action ? global
      then lua ''hl.dsp.global("${action.global}")''
      else hl.dsp.exec_cmd action.cmd;
    locked    = action.locked    or false;
    repeating = action.repeating or false;
  }) mediaActions;
in
mediaBinds ++ [
  { key = vars.kb.brightness.up;   handler = lua ''hl.dsp.global("caelestia:brightnessUp")'';   locked = true; }
  { key = vars.kb.brightness.down; handler = lua ''hl.dsp.global("caelestia:brightnessDown")''; locked = true; }
]
