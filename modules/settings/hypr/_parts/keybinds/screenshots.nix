{ vars, hl, ... }:
[
  {
    key = vars.kb.screenshot.range;
    handler = hl.dsp.exec_cmd "slurp -d | grim -g - - | wl-copy";
  }
  {
    key = vars.kb.screenshot.picker;
    handler = hl.dsp.exec_cmd "hyprpicker -a";
  }
  {
    key = vars.kb.clipboard.pick;
    handler = hl.dsp.exec_cmd "caelestia clipboard pick";
  }
  {
    key = vars.kb.clipboard.delete;
    handler = hl.dsp.exec_cmd "caelestia clipboard delete";
  }
  {
    key = vars.kb.screenshot.fullscreen.base;
    handler = hl.dsp.exec_cmd "caelestia screenshot -c";
    locked = true;
  }
  {
    key = vars.kb.screenshot.fullscreen.with_edit;
    handler = hl.dsp.exec_cmd "caelestia screenshot -c -e";
  }
]
