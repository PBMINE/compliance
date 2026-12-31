{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;

  flakePackages = {
    quadra = inputs.quadra-roblox.packages.${system}.default;
    matugen = inputs.matugen.packages.${system}.default;
    rs-pug = inputs.rs-pug.packages.${system}.rs-pug;
    bedrockonlinux = inputs.bedrockonlinux.packages.${system}.default;
  };
in
{
  imports = [
    ./modules/applications/flatpak.nix
    ./modules/applications/nixcord.nix
    ./modules/desktop/matugen
    ./modules/desktop/luciole
    ./modules/desktop/niri
    ./modules/desktop/quickshell
    ./modules/development/ghostty
    ./modules/development/git
    ./modules/development/nvf
    ./modules/development/ssh
  ];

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

    # Global Shell integration
    shell = {
      enableFishIntegration = true;
    };
  };

  # GTK Settings
  gtk = {
    enable = true;
    theme = {
      name = "Adwaita-dark";
      package = pkgs.gnome-themes-extra;
    };
    iconTheme = {
      name = "Tela-dark";
      package = pkgs.tela-icon-theme;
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
      icon-theme = "Tela-dark";
    };
  };

  # Packages that don't require Home Manager modules
  home.packages = with pkgs; [
    pwvucontrol
    pfetch-rs
    krita
    # Opencode DOES have HM but not right now!
    android-tools
    opencode
    rust-analyzer
    # Experimental Roblox client
    flakePackages.quadra
    bluetui
    flakePackages.matugen
    xwayland-satellite-unstable
    flakePackages.rs-pug
    sdl3.lib
    arduino-ide
    heimdall-gui
    spotify
    blockbench
    virt-viewer
    dix
    rom
    tty-clock
    cowsay
    deadlock-mod-manager
    flakePackages.bedrockonlinux
  ];

  programs.starship = {
    enable = true;
    settings = {
      line_break.disabled = true;
    };
  };

  programs.nix-index = {
    enable = true;
  };

  programs.davinci-resolve-studio = {
    enable = true;
    gpu = "mesa";
  };

  programs.btop.enable = true;

  # Wallpaper service
  services.awww.enable = true;

  # Disk mounting
  services.udiskie.enable = true;

  # Temp lock-screen service (to be replaced with quickshell)
  programs.swaylock.enable = true;

  # Enable OBS for recording
  programs.obs-studio.enable = true;

  programs.nh = {
    enable = true;
    flake = "/home/pbmine/compliance";
  };

  # User programs
  programs.prismlauncher.enable = true;

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting

      function nh --wraps nh --description "nh with tack update for os --update"
        set -l clean_args
        set -l saw_update 0
        set -l saw_os 0
        for a in $argv
          if test "$a" = "--update" -o "$a" = "-u"
            set saw_update 1
          else
            set -a clean_args $a
            if test "$a" = "os"
              set saw_os 1
            end
          end
        end
        if test $saw_update -eq 1 -a $saw_os -eq 1
          pushd /home/pbmine/compliance
          tack update
          set -l st $status
          popd
          if test $st -ne 0
            return $st
          end
        end
        command nh $clean_args
      end
    '';
  };

  programs.firefox.enable = true;

  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        terminal = "ghostty -e";
      };
    };
  };

  programs.yazi.enable = true;
}
