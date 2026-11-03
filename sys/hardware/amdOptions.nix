{ pkgs, nix-cachyos-kernel, ...}:

{
  boot = {
    kernelPackages = pkgs.cachyosKernels.linuxPackages-cachyos-latest;
    kernelModules = [ "kvm-amd" ];
    kernelParams = [
      "amdgpu.ppfeaturemask=0xffffffff"
      "amdgpu.tmz=0"           # Trusted Memory Zone — бажит на RDNA3
      "amdgpu.sg_display=0"    # Отключает scatter-gather для дисплея
      "amdgpu.dcdebugmask=0x10" # Отключает дебаг Display Core
      "iommu=soft"             # Программный IOMMU вместо аппаратного
      "amdgpu.gpu_recovery=1"  # Включает восстановление после зависаний
      "amd_pstate=active"
    ];

    kernel.sysctl = {
      "net.ipv4.ip_forward" = 1;
      "net.ipv6.conf.all.forwarding" = 1;
    };
  };

  # nix.settings.substituters = [ "https://attic.xuyh0120.win/lantian" ];
  # nix.settings.trusted-public-keys = [ "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc=" ];

  services.xserver = {
    videoDrivers = [ "amdgpu" ];
    deviceSection = ''
      Option "TearFree" "true"
    '';
  };
  hardware = {
  	bluetooth.enable = true;
    enableRedistributableFirmware = true;
    firmware = [ pkgs.linux-firmware ];
    graphics = {
      enable = true;
      enable32Bit = true;
    };
  };
}
