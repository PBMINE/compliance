{
  pkgs,
  inputs,
  ...
}:
{
  imports = [
    ./hardware
  ];

  nixpkgs.overlays = with inputs; [
    niri.overlays.niri
    neospleen.overlays.default
  ];

  system.replaceDependencies.replacements = [
    {
      oldDependency = pkgs.libinput.out;
      newDependency =
        (pkgs.libinput.overrideAttrs (_: {
          version = "1.32.0";
          src = pkgs.fetchFromGitLab {
            domain = "gitlab.freedesktop.org";
            owner = "libinput";
            repo = "libinput";
            tag = "1.32.0";
            hash = "sha256-nPvnFqb/t+1IKbdDzmr5ht/BG2OAl1AJm1c24lBULoM=";
          };
        })).out;
    }
  ];

  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      dates = "*-*-1/3 00:00:00";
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
        "https://mirror.sjtu.edu.cn/nix-channels/store"
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        "https://cache.nixos.org/"
      ];
      connect-timeout = 5;
      fallback = true;
      auto-optimise-store = true;
    };
  };
  # Set nixpkgs to allow proprietary packages on nixpkgs
  nixpkgs = {
    config = {
      allowUnfree = true;
    };
  };

  # Bootloader Stuff + Kernel
  boot.kernelParams = [ "drm.panic_screen=qr_code" ];

  # Set NixOS to use Bleeding Edge kernel (eg rc.1,rc.2)
  boot.kernelPackages = pkgs.linuxPackages_testing;

  #  move stuff from machine genarated hardware config
  boot.kernelModules = [
    "ntsync"
  ];

  boot.loader.limine = {
    enable = true;
    efiSupport = true;
  };

  boot.loader.efi = {
    efiSysMountPoint = "/boot";
    canTouchEfiVariables = true;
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
      Policy = {
        AutoEnable = true;
      };
    };
  };

  hardware.graphics = {
    enable = true;
    enable32Bit = true;
    extraPackages = with pkgs; [
      mesa.opencl
    ];
  };

  zramSwap.enable = true;

  time.timeZone = "Asia/Bangkok";

  networking.hostName = "phuckpad";
  networking.wireless.iwd = {
    enable = true;
    settings = {
      General = {
        AddressRandomization = "network";
      };
    };
  };
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };
  networking.nftables.enable = true;

  users.users.pbmine = {
    isNormalUser = true;
    home = "/home/pbmine";
    description = "Its PBMINE!";
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "uinput"
      "dialout"
      "tss"
    ];
  };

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
  security.pam.services.swaylock = { };

  # Use TPM 2.0
  security.tpm2 = {
    enable = true;
    pkcs11.enable = true;
    tctiEnvironment.enable = true;
  };

  # For keyring
  security.pam.services.sddm-autologin.enableGnomeKeyring = true;

  # Replacing C based sudo with rust based sudo
  security.sudo-rs.enable = true;

  # Disk optimization and automation
  services.btrfs.autoScrub = {
    enable = true;
    fileSystems = [ "/" ];
  };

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
    neospleen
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

  # systemd stuff
  systemd.oomd.enableUserSlices = true;

  # experimental
  system.etc.overlay = {
    enable = true;
    mutable = true;
  };

  system.stateVersion = "26.11";
}
