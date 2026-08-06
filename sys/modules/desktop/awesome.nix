{ config, pkgs, ... }:

{
  services.xserver = {
    windowManager.awesome.enable = true;
    displayManager = {
      lightdm.enable = true;
      defaultSession = "none+awesome";
    };
  };
}
