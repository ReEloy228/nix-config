{ vars, ... }:
{
  decoration = {
    blur = {
      enabled = vars.blur.enabled;
      ignore_opacity = vars.blur.ignore_opacity;
      input_methods = vars.blur.inputMethods;
      new_optimizations = vars.blur.new_optimizations;
      passes = vars.blur.passes;
      popups = vars.blur.popups;
      size = vars.blur.size;
      special = vars.blur.special_ws;
      xray = vars.blur.xray;
    };
    shadow = {
      color = vars.shadow.color;
      enabled = vars.shadow.enabled;
      range = vars.shadow.range;
      render_power = vars.shadow.render_power;
    };
    rounding = vars.window.rounding;
  };
}
