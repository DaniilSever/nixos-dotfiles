{ config, pkgs, ... }:

{
  services.xserver = {
    enable = true;
    desktopManager.cinnamon.enable = true;
    displayManager = {
      lightdm.enable = true;
      defaultSession = "budgie-desktop";
    };
  };

  environment.systemPackages = with pkgs; [
    nautilus
  ];
}
