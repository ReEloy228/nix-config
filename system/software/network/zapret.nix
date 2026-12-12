{ inputs, ... }:
{
  imports = [ inputs.zapret-discord-youtube.nixosModules.withTestTools ];

  services.zapret-discord-youtube = {
    enable = true;
    configName = "general (ALT12)";

    gameFilter = "all";
    ipv6 = false;
    youtubeWs = "disabled";

    listGeneral = [
      #Roblox
      "roblox.com"
      "rbxcdn.com"
      "tr.rbxcdn.com"
      "https://rbxcdn.com"
      "assetdelivery.roblox.com"
      "https://roblox.com"
      "rbxtrk.com"
      #GitHub
      "github.com"
      "api.github.com"
      "https://githubusercontent.com"
      "https://githubusercontent.com"
      "https://github.com"
      "githubassets.com"
      #Other
      "cache.nixos.org"
      "cpan.metacpan.org"
    ];

    listExclude = [
      "steampowered.com"
      "steamcommunity.com"
      "steamstatic.com"
      "steamserver.net"
      "steamcontent.com"
      "steamconnecttest.com"
      "valvesoftware.com"
      "akamaihd.net"
      "ipv6check-http.steamserver.net"
      "ipv6check-udp.steamserver.net"
    ];

    ipsetExclude = [
      "23.0.0.0/8"
      "92.122.0.0/15"
      "2.16.0.0/13"
    ];
  };
}
