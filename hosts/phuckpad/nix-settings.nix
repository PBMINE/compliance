{ lib, ... }:

{
  services.ncro = {
    enable = true;

    settings = {
      server.listen = "127.0.0.1:8080";

      upstreams = [

        {
          url = "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store";
          priority = 10;
          public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
        }

        {
          url = "https://mirrors.ustc.edu.cn/nix-channels/store";
          priority = 10;
          public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
        }

        {
          url = "https://mirror.sjtu.edu.cn/nix-channels/store";
          priority = 10;
          public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
        }
        {
          url = "https://noctalia.cachix.org";
          priority = 20;
          public_key = "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4=";
        }
        {
          url = "https://nix-community.cachix.org";
          priority = 20;
          public_key = "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
        }

        {
          url = "https://cache.numtide.com";
          priority = 20;
          public_key = "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g=";
        }

        {
          url = "https://niri-epireyn.cachix.org";
          priority = 20;
          public_key = "niri-epireyn.cachix.org-1:tlVyFN7CtsDT+ZcLPS+ekFWeT1X6X4OqvWqbBMyIzFA=";
        }

        {
          url = "https://cache.nixos.org";
          priority = 30;
          public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
        }
      ];

      fallback_cache = {
        enabled = true;
        url = "https://cache.nixos.org";
        public_key = "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";
      };

      logging.timestamps = false;
    };
  };

  nix.settings.substituters = lib.mkForce [
    "http://127.0.0.1:8080"
  ];

  nix.settings = {
    experimental-features = [
      "nix-command"
      "flakes"
    ];

    connect-timeout = 5;
    fallback = true;
  };

  nixpkgs.config = {
    allowUnfree = true;

    permittedInsecurePackages = [
      "pnpm-11.27.0"
    ];
  };
}
