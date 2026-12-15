{ ... }:

{
  services.zapret-discord-youtube = {
    enable = true;

    configName = "general (ALT)";

    gameFilter = "null";
    youtubeWs = null;

    ipv6 = false;

    listGeneral = [];
    listExclude = [];

    ipsetAll = [];
    ipsetExclude = [];
  };
}
