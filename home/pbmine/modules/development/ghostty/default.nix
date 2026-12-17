{ config, ... }:
let
  compDirectory = "${config.home.homeDirectory}/compliance";
in
{
  programs.ghostty = {
    enable = true;
    installVimSyntax = true;
    settings = {
      theme = "Matugen";
      font-family = "IosevkaTerm Nerd Font";
      font-size = 14;
      custom-shader = "shaders/cursor_warp.glsl";
      custom-shader-animation = "always";
      window-padding-x = 30;
      window-padding-y = 30;
      background-opacity = 0.85;
    };
  };

  xdg.configFile."ghostty/shaders".source =
    config.lib.file.mkOutOfStoreSymlink "${compDirectory}/home/pbmine/configs/ghostty/shaders";
}
