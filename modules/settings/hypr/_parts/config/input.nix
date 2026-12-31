{ vars, ... }:
{
  input = {
    kb_layout = vars.input.kb.layout;
    kb_options = vars.input.kb.options;
    sensitivity = vars.input.ms.sensitivity;
    repeat_delay = vars.input.kb.repeat.delay;
    repeat_rate = vars.input.kb.repeat.rate;
    numlock_by_default = vars.input.numlock.by_default;
    focus_on_close = vars.input.focus.on_close;
    accel_profile = vars.input.ms.accel_profile;
    touchpad = {
      disable_while_typing = vars.input.touchpad.disable_while_typing;
      natural_scroll = vars.input.touchpad.natural_scroll;
      scroll_factor = vars.input.touchpad.scroll_factor;
    };
  };
  cursor.hotspot_padding = vars.cursor.hotspot_padding;
  binds.scroll_event_delay = vars.input.ms.scroll_event_delay;
}
