{inputs, ...}: {
  nixpkgs.overlays = [
    inputs.niri.overlays.niri
    inputs.rs-pug.overlays.default
    (final: prev: let
      inherit (prev.stdenv.hostPlatform) system;
      customPackages = import ../packages {
        pkgs = prev;
        inherit inputs;
      };
    in
      (removeAttrs customPackages ["nvim-plugins"])
      // {
        quadra = inputs.quadra-roblox.packages.${system}.default;
        matugen = inputs.matugen.packages.${system}.default;
        qml-language-server = inputs.qml-language-server.packages.${system}.default;

        vimPlugins = prev.vimPlugins.extend (_: _: customPackages.nvim-plugins);
      })
  ];
}
