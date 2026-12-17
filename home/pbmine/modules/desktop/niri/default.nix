{
  config,
  lib,
  pkgs,
  ...
}:
let
  compDirectory = "${config.home.homeDirectory}/compliance";
in
{
  programs.niri = {
    settings = {
      xwayland-satellite = {
        path = "${lib.getExe pkgs.xwayland-satellite-unstable}";
      };
    };

    config = null;
  };

  xdg.configFile."niri".source =
    config.lib.file.mkOutOfStoreSymlink "${compDirectory}/home/pbmine/configs/niri";
}
