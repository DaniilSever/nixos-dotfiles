{ config, pkgs, ... }:

{
  imports = [
    ./hardware/lib/desktop/hardware-configuration.nix # disk default
    ./hardware/amdOptions.nix  # или ./hardware/intelOptions.nix

    ./modules/grub.nix

    ./modules/system.nix # services + programs
    ./modules/desktop/cinnamon.nix
    ./modules/sound.nix
    # ./modules/automount.nix
    ./modules/account.nix
    ./modules/environment.nix
    ./modules/defaultApps.nix
    # ./modules/local-proxy.nix
    ./modules/zapret.nix

    ./modules/gaming/gameCore.nix
  ];

  boot = {
    supportedFilesystems = [ "ntfs" "exfat" "vfat" "ext4" ];

    loader = {
      efi = {
        canTouchEfiVariables = true;
        efiSysMountPoint = "/boot";
      };

      grub = {
        enable = true;
        efiSupport = true;
        device = "nodev";
        configurationLimit = 5;
        copyKernels = true;
        useOSProber = false;
      };

      timeout = 5;
    };
  };

  networking = {
    hostName = "nixos";
    networkmanager.enable = true;
  };

  time = {
    hardwareClockInLocalTime = true;
    timeZone = "Asia/Novosibirsk";
  };

  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "ru_RU.UTF-8";
      LC_IDENTIFICATION = "ru_RU.UTF-8";
      LC_MEASUREMENT = "ru_RU.UTF-8";
      LC_MONETARY = "ru_RU.UTF-8";
      LC_NAME = "ru_RU.UTF-8";
      LC_NUMERIC = "ru_RU.UTF-8";
      LC_PAPER = "ru_RU.UTF-8";
      LC_TELEPHONE = "ru_RU.UTF-8";
      LC_TIME = "ru_RU.UTF-8";
    };
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config = {
    allowUnfree = true;
    permittedInsecurePackages = [ "electron-39.8.10" ];
  };


  # --autoupdate--
  system.autoUpgrade = {
    enable = true;
    allowReboot = false;
    dates = "weekly";
  };

  # --autoclear system--
  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-order-than 30d";
    };

    settings = {
      auto-optimise-store = true;
      keep-outputs = false;
      keep-derivations = false;
    };
  };

  xdg.portal = {
    enable = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  system.stateVersion = "26.11";
}
