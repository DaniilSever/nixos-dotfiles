{ ... }:

{
  services.zapret-discord-youtube = {
    enable = true;

    configName = "general (ALT7)";

    gameFilter = "all";
    youtubeWs = null;

    ipv6 = false;

    listGeneral = [
      "epicgames.com"
      "epicgames.dev"
      "epicgamescdn.com"
      "unrealengine.com"
      "egdownload.fastly-edge.com"
      "epicgames-download1.akamaized.net"
    ];


    listExclude = [];
    ipsetAll = [];
    ipsetExclude = [];
  };
}
