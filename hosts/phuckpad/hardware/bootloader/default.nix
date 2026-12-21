{
  boot.loader.limine = {
    enable = true;
    efiSupport = true;
  };

  boot.loader.efi = {
    efiSysMountPoint = "/boot";
    canTouchEfiVariables = true;
  };
}
