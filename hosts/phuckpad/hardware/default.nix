{ ... }: {
  imports = [
    ./audio.nix
    ./auto-gen.nix
    ./disks.nix
    ./bluetooth.nix
    ./bootloader.nix
    ./kernel.nix
    ./graphics.nix
    ./networks.nix
  ];

  # Peripherals
  hardware.opentabletdriver.enable = true;

  # Enable Firmware Blobs
  hardware.enableRedistributableFirmware = true;

}
