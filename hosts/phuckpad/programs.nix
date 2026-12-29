{ pkgs, inputs, ... }: {

  nixpkgs.overlays = with inputs; [
    niri.overlays.niri
  ];

  # Disabled perl based packages
  programs.command-not-found.enable = false;

  # Another NIX helper
  programs.nh = {
    enable = true;
    clean = {
      enable = true;
      dates = "*-*-1/3 00:00:00";
      extraArgs = "--keep-since 3d --keep 3";
    };
  };

  # Install Steam
  programs.steam.enable = true;

  # Install gamemode
  programs.gamemode.enable = true;

  # Programs require for home to work
  programs.niri = {
    enable = true;
    package = inputs.niri.packages.${pkgs.stdenv.hostPlatform.system}.niri-unstable;
  };

  programs.fish.enable = true;

  programs.tack.enable = true;

  #Install Fonts (Doesnt find a way to do that with home-manager yet...)
  fonts = {
    packages = with pkgs; [
      nerd-fonts.iosevka
      # Only good thai font here
      (google-fonts.override {
        fonts = [ "Mitr" ];
      })
    ];
    fontconfig = {
      defaultFonts = {
        serif = [
          "Iosevka Nerd Font"
          "Mitr"
        ];
        sansSerif = [
          "Iosevka Nerd Font"
          "Mitr"
        ];
        monospace = [
          "Iosevka Nerd Font"
          "Mitr"
        ];
      };
    };
  };
}
