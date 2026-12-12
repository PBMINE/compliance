{pkgs, ...}: {
  imports = [
    ./hardware/hardware-configuration.nix
    ./disko/disk-config.nix
  ];

  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      dates = "3d";
      extraArgs = "--keep-since 3d --keep 3";
    };
  };

  nix = {
    settings = {
      # Enabled Flake and it Required Command
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      # Add Chinese nix-channels location to speedup rebuilding for asian (Like ME!)
      substituters = [
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
        "https://mirror.sjtu.edu.cn/nix-channels/store"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        "https://cache.nixos.org/"
      ];

      # http-connections = 64;
      # max-substitution-jobs = 64;
      auto-optimise-store = true;
    };
  };
  # Set nixpkgs to allow proprietary packages on nixpkgs
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  # For who wanted virtualization support
  # virtualisation.virtualbox.host.enable = true;
  # users.extraGroups.vboxusers.members = ["pbmine"];

  # Bootloader Stuff + Kernel

  boot.kernelParams = ["drm.panic_screen=qr_code"];

  # Set NixOS to use Bleeding Edge kernel (eg rc.1,rc.2)
  boot.kernelPackages = pkgs.linuxPackages_testing;

  #  move stuff from machine genarate hardware config
  boot.kernelModules = ["uinput" "ntsync"];

  boot.loader.grub = {
    enable = true;
    efiSupport = true;
    efiInstallAsRemovable = true;
    device = "nodev";
  };

  boot.loader.efi = {
    efiSysMountPoint = "/boot";
  };

  # Hardware Related Settings

  hardware.opentabletdriver.enable = true;

  hardware.amdgpu.initrd.enable = true;

  hardware.uinput.enable = true;

  hardware.enableRedistributableFirmware = true;

  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
    settings = {
      General = {
        Experimental = true;
        FastConnectable = true;
      };
      policy = {
        AutoEnable = true;
      };
    };
  };

  mesa-git = {
    enable = true;
    drivers = ["amd"];
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      mesa.opencl
      vulkan-loader
    ];
  };

  zramSwap.enable = true;

  time.timeZone = "Asia/Bangkok";

  networking.hostName = "phuckpad";
  networking.wireless.iwd.enable = true;
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };

  users.users.pbmine = {
    isNormalUser = true;
    home = "/home/pbmine";
    description = "Its PBMINE!";
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "dialout"
    ];
  };

  # Location service declaration...?
  location.provider = "geoclue2";

  services.geoclue2 = {
    enable = true;
  };

  # Global Services!
  services.bootvine.enable = true;

  services.upower.enable = true; # Enable it for Quickshell to access it

  services.gvfs.enable = true;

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

  # Sound Services
  # Enable Real-Time access for pipewire
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa = {
      enable = true;
      support32Bit = true;
    };
    wireplumber.enable = true;
    pulse.enable = true;
  };

  # Enable PAM for swaylock to work (Will be removed soon)
  security.pam.services.swaylock = {};

  services.btrfs.autoScrub = {
    enable = true;
    fileSystems = ["/"];
  };

  services.fstrim.enable = true;

  # Programs require for home to work
  programs.niri = {
    enable = true;
    package = pkgs.niri-unstable;
  };

  programs.fish.enable = true;

  #Install Fonts (Doesnt find a way to do that with home-manager yet...)
  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
    nerd-fonts.iosevka-term
  ];

  # Install Steam
  programs.steam.enable = true;

  # Install gamemode
  programs.gamemode.enable = true;

  # eh not really it still needed
  environment = {
    pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];
    sessionVariables = {
      SDL_VIDEO_DRIVER = "wayland"; # Make minecraft USED wayland since niri dont advert the fifo-v1 yet :(
      RUSTICL_ENABLE = "radeonsi";
      RUSTICL_FEATURES = "fp64";
    };
  };
  system.stateVersion = "26.11";
}
