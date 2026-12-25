{ vars, ... }:
{
  decoration = {
    blur = {
      enabled           = vars.blurEnabled;
      ignore_opacity    = true;
      input_methods     = vars.blurInputMethods;
      new_optimizations = true;
      passes            = vars.blurPasses;
      popups            = vars.blurPopups;
      size              = vars.blurSize;
      special           = vars.blurSpecialWs;
      xray              = vars.blurXray;
    };
    shadow = {
      color        = vars.shadowColour;
      enabled      = vars.shadowEnabled;
      range        = vars.shadowRange;
      render_power = vars.shadowRenderPower;
    };
    rounding = vars.windowRounding;
  };
}
