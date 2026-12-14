{inputs, ...}: {
  nixpkgs.overlays = [
    inputs.niri.overlays.niri
    inputs.rs-pug.overlays.default
    (
      final: prev: let
        system = prev.stdenv.hostPlatform.system;
        baseQuickshell = inputs.quickshell.packages.${system}.default;
        qmlNiri = inputs.qml-niri.packages.${system}.default;
      in {
        quickshell = baseQuickshell.withModules (
          [qmlNiri]
          ++ (with final.kdePackages; [
            qt5compat
            qtmultimedia
            qtimageformats
            qtsvg
          ])
        );

        quadra = inputs.quadra-roblox.packages.${system}.default;
        matugen = inputs.matugen.packages.${system}.default;
        qml-language-server = inputs.qml-language-server.packages.${system}.default;

        rojo = prev.rojo.overrideAttrs (old: {
          buildInputs =
            (old.buildInputs or [])
            ++ [
              final.zstd
            ];
        });

        luau-lsp-latest = prev.luau-lsp.overrideAttrs (oldAttrs: {
          version = "1.70.1";
          src = prev.fetchFromGitHub {
            owner = "JohnnyMorganz";
            repo = "luau-lsp";
            rev = "0de6a18a0259de9596264e925c1bb4e8";
            fetchSubmodules = true;
            hash = "sha256-MB4wTEtaXlKEE/vOE8zRSbPenuvuoAu1v0T5rypRuuM=";
          };

          nativeBuildInputs =
            (oldAttrs.nativeBuildInputs or [])
            ++ [
              prev.python3
            ];
        });

        vimPlugins = prev.vimPlugins // (prev.callPackage ../packages/packages.nix {});
      }
    )
  ];
}
