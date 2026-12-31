{ ... }:
{
  kb.windows = {
    move = {
      mouse = "SUPER + mouse:272";
      kb = "SUPER + Z";
      left = "SUPER + SHIFT + left";
      right = "SUPER + SHIFT + right";
      up = "SUPER + SHIFT + up";
      down = "SUPER + SHIFT + down";
      next = "SUPER + SHIFT + Page_Up";
      prev = "SUPER + SHIFT + Page_Down";
    };
    resize = {
      mouse = "SUPER + mouse:273";
      kb = "SUPER + X";
    };
    close = "SUPER + Q";
    fullscreen = {
      base = "SUPER + F";
      bordered = "SUPER + SHIFT + F";
    };
    floating = {
      toggle = "SUPER + ALT + Space";
      focus = "SUPER + I";
      cycle = "SUPER + ALT + Tab";
    };
    pin = "SUPER + P";
    direction = {
      left = "SUPER + left";
      right = "SUPER + right";
      up = "SUPER + up";
      down = "SUPER + down";
    };
  };
}
