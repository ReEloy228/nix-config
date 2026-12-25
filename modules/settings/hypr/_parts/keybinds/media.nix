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
    key = "XF86AudioRaiseVolume";
    handler = hl.dsp.exec_cmd "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ ${toString vars.volumeStep}%+";
    locked = true;
    repeating = true;
  }
  {
    key = "XF86AudioLowerVolume";
    handler = hl.dsp.exec_cmd "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0; wpctl set-volume @DEFAULT_AUDIO_SINK@ ${toString vars.volumeStep}%-";
    locked = true;
    repeating = true;
  }
  {
    key = "XF86AudioMute";
    handler = hl.dsp.exec_cmd "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
    locked = true;
  }
  {
    key = "SUPER + SHIFT + M";
    handler = hl.dsp.exec_cmd "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
    locked = true;
  }
  {
    key = "XF86AudioPlay";
    handler = lua "hl.dsp.global('caelestia:mediaToggle')";
    locked = true;
  }
  {
    key = "XF86AudioPause";
    handler = lua "hl.dsp.global('caelestia:mediaToggle')";
    locked = true;
  }
  {
    key = "CTRL + SUPER + Space";
    handler = lua "hl.dsp.global('caelestia:mediaToggle')";
    locked = true;
  }
  {
    key = "XF86AudioNext";
    handler = lua "hl.dsp.global('caelestia:mediaNext')";
    locked = true;
  }
  {
    key = "CTRL + SUPER + Equal";
    handler = lua "hl.dsp.global('caelestia:mediaNext')";
    locked = true;
  }
  {
    key = "XF86AudioPrev";
    handler = lua "hl.dsp.global('caelestia:mediaPrev')";
    locked = true;
  }
  {
    key = "CTRL + SUPER + Minus";
    handler = lua "hl.dsp.global('caelestia:mediaPrev')";
    locked = true;
  }
  {
    key = "XF86AudioStop";
    handler = lua "hl.dsp.global('caelestia:mediaStop')";
    locked = true;
  }
  {
    key = "XF86MonBrightnessUp";
    handler = lua "hl.dsp.global('caelestia:brightnessUp')";
    locked = true;
  }
  {
    key = "XF86MonBrightnessDown";
    handler = lua "hl.dsp.global('caelestia:brightnessDown')";
    locked = true;
  }
]
