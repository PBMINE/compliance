{
  pkgs,
  inputs,
  lib,
  config,
  ...
}: let
  customQuickshell = inputs.quickshell.packages.${pkgs.stdenv.hostPlatform.system}.default.withModules [
    inputs.qml-niri.packages.${pkgs.stdenv.hostPlatform.system}.default
    pkgs.kdePackages.qt5compat
    pkgs.kdePackages.qtmultimedia
    pkgs.kdePackages.qtimageformats
    pkgs.kdePackages.qtsvg
  ];
  makeSymlink = path: config.lib.file.mkOutOfStoreSymlink path;
in {
  home = {
    username = "pbmine";
    homeDirectory = "/home/pbmine";
    stateVersion = "26.11";
    pointerCursor = {
      enable = true;
      gtk.enable = true;
      package = pkgs.adwaita-icon-theme;
      name = "Adwaita";
      size = 24;
    };

    # Global Shell intergration

    shell = {
      enableFishIntegration = true;
    };
  };

  # GTK Setting duh
  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };

  # GTK Dconf
  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
      gtk-theme = "Adwaita-dark";
    };
  };

  # A packages that doesnt required for home to manage it
  home.packages = with pkgs; [
    pwvucontrol
    pfetch-rs
    nautilus
    krita
    # Opencode DOES have HM but not right now!
    android-tools
    opencode
    rust-analyzer
    # A Experimential roblox client
    inputs.quadra-roblox.packages.${pkgs.stdenv.hostPlatform.system}.quadra
    bluetui
    inputs.matugen.packages.${pkgs.stdenv.hostPlatform.system}.default
    xwayland-satellite-unstable
    sdl3.lib
    arduino-ide
    heimdall-gui
    spotify
    blockbench
    virt-viewer
  ];

  # Stylish Prompt
  programs.starship = {
    enable = true;
    settings = {
      line_break.disabled = true;
    };
  };

  programs.davinci-resolve-studio = {
    enable = true;
    gpu = "none";
  };

  # Home manage BTOP
  programs.btop.enable = true;

  # A Window Manager
  programs.niri = import ./configs/niri/niri.nix {inherit pkgs lib;};

  # A wallpaper services
  services.awww.enable = true;

  # Declare Flatpak from modules
  services.flatpak = import ./configs/flatpak/flatpak.nix;

  # Disk Mounting
  services.udiskie.enable = true;

  # Temp lock-screen services (To be replace with quickshell)
  programs.swaylock.enable = true;

  # Enable OBS for recording!
  programs.obs-studio.enable = true;

  programs.nh = {
    enable = true;
    flake = "/home/pbmine/compliance";
  };

  programs.nvf = {
    enable = true;
    # Import the settings instead of writing down here!
    settings = import ./configs/nvf/nvf.nix {inherit pkgs inputs;};
  };

  # Enable quickshell
  programs.quickshell = {
    enable = true;
    package = customQuickshell;
    # configs = {
    # "shell.qml" = ./configs/quickshell/shell.qml;
    #"Colors.qml" = ./configs/quickshell/Colors.qml;
    #};
  };

  programs.nixcord = import ./configs/nixcord/nixcord.nix;

  # a bunch of programs for user
  programs.git.enable = true;
  programs.prismlauncher.enable = true;

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting
    '';
  };

  programs.firefox.enable = true;

  programs.ghostty = {
    enable = true;
    installVimSyntax = true;
    settings = import ./configs/ghostty/ghostty.nix;
  };

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        terminal = "ghostty -e";
      };
    };
  };

  # For matugen instant use, Only flake version of the package are used

  xdg.configFile = lib.mkMerge [
    {
      "matugen" = {
        source = makeSymlink "${config.home.homeDirectory}/compliance/system/users/pbmine/configs/matugen";
        recursive = true;
      };

      "niri" = {
        source = makeSymlink "${config.home.homeDirectory}/compliance/system/users/pbmine/configs/niri/niri-configs";
      };

      "ghostty/shaders" = {
        source = makeSymlink "${config.home.homeDirectory}/compliance/system/users/pbmine/configs/ghostty/shaders";
      };

      "quickshell" = {
        source = makeSymlink "${config.home.homeDirectory}/compliance/system/users/pbmine/configs/quickshell";
        recursive = true;
      };
    }
  ];
}
