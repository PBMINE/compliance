{config, ...}: let
  flakeDirectory = "${config.home.homeDirectory}/compliance";
  makeSymlink = path: config.lib.file.mkOutOfStoreSymlink "${flakeDirectory}/${path}";
in {
  programs.quickshell.enable = true;

  xdg.configFile."quickshell" = {
    source = makeSymlink "system/users/pbmine/configs/by-type/desktop/quickshell/configs";
    recursive = true;
  };
}
