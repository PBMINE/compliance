{
  inputs,
  pkgs,
  lib,
  ...
}:
{

  # systemD services
  systemd.oomd.enableUserSlices = true;

  # Global Services!
  services.bootvine.enable = true;

  services.upower.enable = true; # Enable it for Quickshell to access it

  services.gvfs.enable = true;

  # Better keyring
  services.oo7.enable = true;

  services.gnome.gnome-keyring.enable = lib.mkForce false;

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

  xdg = {
    terminal-exec = {
      enable = true;
      settings = {
        niri = [
          "com.mitchellh.ghostty.desktop"
        ];
        default = [
          "com.mitchellh.ghostty.desktop"
        ];
      };
    };
    portal =
      let
        inherit (pkgs.stdenv.hostPlatform) system;
      in
      {
        enable = true;

        extraPortals = [
          inputs.luciole.packages.${system}.default
          pkgs.xdg-desktop-portal-gtk
        ];

        config = {
          common = {
            default = [ "gtk" ];

            "org.freedesktop.impl.portal.FileChooser" = [
              "luciole"
              "gtk"
            ];
          };

          niri = {
            default = [
              "gnome"
              "gtk"
            ];

            "org.freedesktop.impl.portal.Access" = [ "gtk" ];
            "org.freedesktop.impl.portal.Notification" = [ "gtk" ];
            "org.freedesktop.impl.portal.Secret" = [ "oo7-portal" ];

            "org.freedesktop.impl.portal.FileChooser" = [
              "luciole"
              "gtk"
            ];
          };
        };
      };
  };
}
