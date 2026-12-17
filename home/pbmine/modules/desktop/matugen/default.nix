{ config, ... }:
let
  compDirectory = "${config.home.homeDirectory}/compliance";
in
{
  xdg.configFile."matugen" = {
    source = config.lib.file.mkOutOfStoreSymlink "${compDirectory}/home/pbmine/configs/matugen";
    recursive = true;
  };
}
