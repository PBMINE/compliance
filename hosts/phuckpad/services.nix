{

  # systemD services
  systemd.oomd.enableUserSlices = true;

  # Global Services!
  services.bootvine.enable = true;

  services.upower.enable = true; # Enable it for Quickshell to access it

  services.gvfs.enable = true;

  services.fwupd.enable = true;

  services.udisks2.enable = true;

  services.displayManager = {
    autoLogin = {
      enable = true;
      user = "pbmine";
    };
    sddm = {
      enable = true;
      wayland = {
        enable = true;
      };
    };
    defaultSession = "niri";
  };

  # Flatpak for specfic app
  services.flatpak = {
    enable = true;
    update.onActivation = true;
  };

  services.resolved.enable = true;

  services.userborn = {
    enable = true;
    passwordFilesLocation = "/var/lib/nixos";
  };

  services.kmscon = {
    enable = true;
    config = {
      hwaccel = true;
      font-name = "Iosevka Nerd Font";
      font-size = 18;
    };
  };

  # Disk optimization and automation
  services.btrfs.autoScrub = {
    enable = true;
    fileSystems = [ "/" ];
  };
}
