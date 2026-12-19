{ config, pkgs, ... }:

{
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  services.xserver.displayManager.lightdm.enable = true;

  environment.systemPackages = with pkgs; [
    hyprpaper
    hyprlock
    waybar
    kitty
    dunst
    libnotify
  ];
}
