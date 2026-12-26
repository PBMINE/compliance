{
  boot.loader.limine = {
    enable = true;
    efiSupport = true;
    maxGenerations = 5;
    resolution = "1920x1080";
    style = {
      interface = {
        resolution = "1920x1080";
      };
    };
  };

  boot.loader.efi = {
    efiSysMountPoint = "/boot";
    canTouchEfiVariables = true;
  };
}
