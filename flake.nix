{
  description = "Just a Nix that comply";
  inputs = {
    nixpkgs.url = "nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    disko = {
      url = "github:nix-community/disko/latest";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quickshell = {
      url = "github:quickshell-mirror/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qml-language-server = {
      url = "github:cushycush/qml-language-server";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nixcord = {
      url = "github:4evy/nixcord";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak = {
      url = "github:gmodena/nix-flatpak";
    };

    niri = {
      url = "github:epireyn/niri-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qml-niri = {
      url = "github:imiric/qml-niri/main";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.quickshell.follows = "quickshell";
    };

    users = {
      url = "path:/home/pbmine/priv-modules/users";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    apps = {
      url = "path:/home/pbmine/priv-modules/apps";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    matugen = {
      url = "github:InioX/Matugen";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    bootvine = {
      url = "git+https://codeberg.org/wvhulle/bootvine";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    quadra-roblox = {
      url = "github:/QuadraHQ/Quadra";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rs-pug = {
      url = "github:/PBMINE/rs-pug";
      inputs.nixpkgs.follows = "nixpkgs";
    };

  };

  outputs =
    {
      nixpkgs,
      home-manager,
      disko,
      nvf,
      nixcord,
      nix-flatpak,
      niri,
      users,
      apps,
      matugen,
      bootvine,
      quadra-roblox,
      rs-pug,
      quickshell,
      qml-niri,
      ...
    }@inputs:
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;
      nixosConfigurations.phuckpad = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = { inherit inputs; };
        modules = [
          ./system/configuration.nix
          disko.nixosModules.disko
          niri.nixosModules.niri
          nix-flatpak.nixosModules.nix-flatpak
          bootvine.nixosModules.default
          users.nixosModules.secret-user
          {
            nixpkgs.overlays = [
              inputs.niri.overlays.niri
              inputs.rs-pug.overlays.default
              (
                final: prev:
                let
                  system = prev.stdenv.hostPlatform.system;
                  baseQuickshell = quickshell.packages.${system}.default;
                  qmlNiri = qml-niri.packages.${system}.default;
                in
                {
                  quickshell = baseQuickshell.withModules (
                    [ qmlNiri ]
                    ++ (with final.kdePackages; [
                      qt5compat
                      qtmultimedia
                      qtimageformats
                      qtsvg
                    ])
                  );
                }
              )

              (final: prev: {
                quadra = quadra-roblox.packages.${prev.stdenv.hostPlatform.system}.default;
              })

              (final: prev: {
                matugen = matugen.packages.${prev.stdenv.hostPlatform.system}.default;
              })
              # TO override the compling error on rojo
              (final: prev: {
                rojo = prev.rojo.overrideAttrs (old: {
                  buildInputs = (old.buildInputs or [ ]) ++ [
                    final.zstd
                  ];
                });
              })
            ];
          }
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "backup";
              extraSpecialArgs = { inherit inputs; };
              users.pbmine = {
                imports = [
                  nixcord.homeModules.nixcord
                  nix-flatpak.homeManagerModules.nix-flatpak
                  nvf.homeModules.default
                  matugen.nixosModules.default
                  apps.homeManagerModules.davinci-resolve-studio
                  ./system/users/pbmine/pbmine.nix
                ];
              };
            };
          }
        ];
      };
    };
}
