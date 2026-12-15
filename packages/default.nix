{
  pkgs,
  inputs,
}: {
  quickshell = pkgs.callPackage ./by-name/quickshell.nix {inherit inputs;};
  luau-lsp-latest = pkgs.callPackage ./by-name/luau-lsp.nix {};
  rojo = pkgs.callPackage ./by-name/rojo.nix {inherit (pkgs) rojo;};
  nvim-plugins = pkgs.callPackages ./by-name/nvim-plugins.nix {};
}
