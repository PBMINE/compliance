{ pkgs, ... }: {
  # Bootloader Stuff + Kernel

  boot.kernelParams = [
    "drm.panic_screen=qr_code"
    "video=1920x1080@60"
  ];

  # Set NixOS to use Bleeding Edge kernel (eg rc.1,rc.2)
  boot.kernelPackages = pkgs.linuxPackages_testing;

  #  move stuff from machine genarated hardware config
  boot.kernelModules = [
    "ntsync"
  ];

  # Enable ZRAM with zstd (already default to it)
  zramSwap.enable = true;
}
