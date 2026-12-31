{ config, ... }:
{
  font = {
    family = config.stylix.fonts.monospace.name;
    size = config.stylix.fonts.sizes.applications;
  };
}
