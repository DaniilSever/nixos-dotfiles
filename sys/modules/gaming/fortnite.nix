{ ... }:

{
  cachyos-eac.enableBootloader = true;

  specialisation.eac-gaming.configuration = {
    cachyos-eac.enable = true;
    services.epic-eac.enable = true;
  };
}
