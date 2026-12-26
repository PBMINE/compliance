{
  nix = {
    settings = {
      # Ya know what dat does
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      # Add Chinese nix-channels location to speedup rebuilding for asian (Like ME!)
      substituters = [
        "https://mirror.sjtu.edu.cn/nix-channels/store"
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        "https://cache.numtide.com"
        "https://deadlock-mod-manager.cachix.org"
        "https://cache.nixos.org/"
      ];
      trusted-public-keys = [
        "deadlock-mod-manager.cachix.org-1:wUjtzL6yN2i9zTq1YrXHBr0mx3LP7tBGsosk3N+/A/M="
        "niks3.numtide.com-1:DTx8wZduET09hRmMtKdQDxNNthLQETkc/yaX7M4qK0g="
      ];
      connect-timeout = 5;
      fallback = true;
      auto-optimise-store = true;
    };
  };

  # Set nixpkgs to allow proprietary packages on nixpkgs
  nixpkgs = {
    config = {
      allowUnfree = true;
      permittedInsecurePackages = [
        "pnpm-11.27.0"
      ];
    };
  };
}
