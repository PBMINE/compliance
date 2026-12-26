{ pkgs, inputs, ... }: {

  nixpkgs.overlays = with inputs; [
    niri.overlays.niri
    neospleen.overlays.default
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
    package = pkgs.niri-unstable;
  };

  programs.fish.enable = true;

  programs.tack.enable = true;

  #Install Fonts (Doesnt find a way to do that with home-manager yet...)
  fonts.packages = with pkgs; [
    nerd-fonts.iosevka
    nerd-fonts.iosevka-term
    neospleen
  ];
}
