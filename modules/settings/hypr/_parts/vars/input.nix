{ ... }:
{
  input = {
    kb = {
      layout = "us,ru";
      options = "grp:caps_toggle";
      repeat = {
        delay = 350;
        rate = 25;
      };
    };
    ms = {
      sensitivity = -0.85;
      scroll_event_delay = 300;
      accel_profile = "flat";
    };
    touchpad = {
      disable_while_typing = true;
      natural_scroll = true;
      scroll_factor = 0.3;
    };
    gesture = {
      fingers = {
        base = 3;
        more = 4;
      };
    };
    focus.on_close = 0;
    numlock.by_default = false;
  };
}
