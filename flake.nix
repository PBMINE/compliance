{
  description = "Just a Nix that comply";

  outputs =
    { self, ... }@args:
    let
      inputs =
        (import ./.tack) {
          overrides = args.tackOverrides or { };
        }
        // {
          inherit self;
        };
    in
    with inputs;
    {
      formatter.x86_64-linux = nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;

      nixosConfigurations.phuckpad = nixpkgs.lib.nixosSystem {
        specialArgs = { inherit inputs; };

        modules = [
          ./configuration.nix
          disko.nixosModules.disko
          niri.nixosModules.niri
          nix-flatpak.nixosModules.nix-flatpak
          bootvine.nixosModules.default
          iets.nixosModules.default
          users.nixosModules.secret-user
          ncro.nixosModules.default
          home-manager.nixosModules.home-manager

          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "backup";
              extraSpecialArgs = { inherit inputs; };

              users.pbmine.imports = [
                nixcord.homeModules.nixcord
                nix-flatpak.homeManagerModules.nix-flatpak
                nvf.homeModules.default
                luciole.homeModules.default
                apps.homeModules.davinci-resolve-studio
                nix-index-database.homeModules.default
                ./home/pbmine
              ];
            };
          }
        ];
      };
    };
}
