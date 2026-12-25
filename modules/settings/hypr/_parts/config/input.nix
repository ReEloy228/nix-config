{ vars, ... }:
{
  input = {
    kb_layout          = "us,ru";
    kb_options         = vars.kbOptions;
    sensitivity        = -0.85;
    repeat_delay       = 250;
    repeat_rate        = 35;
    numlock_by_default = false;
    focus_on_close     = 1;
    accel_profile      = "flat";
    touchpad = {
      disable_while_typing = vars.touchpadDisableTyping;
      natural_scroll       = true;
      scroll_factor        = vars.touchpadScrollFactor;
    };
  };
  cursor = { hotspot_padding = 1; };
  binds  = { scroll_event_delay = 0; };
}
