{config, ...}: let
  flakeDirectory = "${config.home.homeDirectory}/compliance";
  makeSymlink = path: config.lib.file.mkOutOfStoreSymlink "${flakeDirectory}/${path}";
in {
  xdg.configFile."matugen" = {
    source = makeSymlink "system/users/pbmine/configs/by-type/desktop/matugen/configs";
    recursive = true;
  };
}
