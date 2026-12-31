{ config, ... }:
{
  cursor = {
    size = config.stylix.cursor.size;
    theme = config.stylix.cursor.name;
    hotspot_padding = 1;
  };
}
