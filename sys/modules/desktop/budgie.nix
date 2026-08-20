{ config, pkgs, ... }:

{
  services.xserver = {
    enable = true;
    displayManager = {
      gdm.enable = true;
      budgie.enable = true;
      defaultSession = "budgie";
    };
  };

  environment.systemPackages = with pkgs; [
    nautilus
  ];
}
