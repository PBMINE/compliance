{
  config,
  inputs,
  pkgs,
  ...
}:
let
  quickshellPackage = pkgs.callPackage ./package.nix { inherit inputs; };
  compDirectory = "${config.home.homeDirectory}/compliance";
in
{
  programs.quickshell = {
    enable = true;
    package = quickshellPackage;
  };

  xdg.configFile."quickshell" = {
    source = config.lib.file.mkOutOfStoreSymlink "${compDirectory}/home/pbmine/configs/quickshell";
    recursive = true;
  };
}
