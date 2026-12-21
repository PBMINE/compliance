{ ... }: {
  imports = [
    ./audio
    ./auto-gen
    ./disks
    ./bluetooth
    ./bootloader
    ./kernel
    ./graphics
    ./networks
  ];

  # Peripherals
  hardware.opentabletdriver.enable = true;

  # Enable Firmware Blobs
  hardware.enableRedistributableFirmware = true;

}
