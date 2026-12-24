{
  nix = {
    settings = {
      # Enabled Flake and it Required Command
      experimental-features = [
        "nix-command"
        "flakes"
      ];

      # Add Chinese nix-channels location to speedup rebuilding for asian (Like ME!)
      substituters = [
        "https://mirror.sjtu.edu.cn/nix-channels/store"
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        "https://cache.nixos.org/"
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
    };
  };
}
