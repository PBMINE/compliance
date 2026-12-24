{
  # eh not really it still needed
  environment = {
    pathsToLink = [
      "/share/applications"
      "/share/xdg-desktop-portal"
    ];
    sessionVariables = {
      SDL_VIDEO_DRIVER = "wayland"; # Make minecraft USED wayland since niri dont advert the fifo-v1 yet :(
      RUSTICL_ENABLE = "radeonsi";
      RUSTICL_FEATURES = "fp64";
    };
  };
}
