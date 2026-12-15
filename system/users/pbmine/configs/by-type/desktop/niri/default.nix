{
  lib,
  pkgs,
  config,
  ...
}: let
  flakeDirectory = "${config.home.homeDirectory}/compliance";
  makeSymlink = path: config.lib.file.mkOutOfStoreSymlink "${flakeDirectory}/${path}";
in {
  programs.niri = {
    settings = {
      xwayland-satellite = {
        path = "${lib.getExe pkgs.xwayland-satellite-unstable}";
      };
    };

    config = null;
  };

  xdg.configFile."niri".source =
    makeSymlink "system/users/pbmine/configs/by-type/desktop/niri/configs";
}
