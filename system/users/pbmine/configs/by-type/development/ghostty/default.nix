{config, ...}: let
  flakeDirectory = "${config.home.homeDirectory}/compliance";
  makeSymlink = path: config.lib.file.mkOutOfStoreSymlink "${flakeDirectory}/${path}";
in {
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
    makeSymlink "system/users/pbmine/configs/by-type/development/ghostty/shaders";
}
