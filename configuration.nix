{
  pkgs,
  ...
}:
{
  imports = [
    ./hosts/phuckpad
  ];

  time.timeZone = "Asia/Bangkok";

  users.users.pbmine = {
    isNormalUser = true;
    home = "/home/pbmine";
    description = "Its PBMINE!";
    shell = pkgs.fish;
    extraGroups = [
      "wheel"
      "networkmanager"
      "uinput"
      "dialout"
      "tss"
    ];
  };

  iets.classic.enable = true;

  environment.defaultPackages = [ ];

  environment.etc."NIXOS".text = "This is a NixOS system.\n";

  documentation = {
    info.enable = false;
    nixos.enable = false;
  };

  system = {
    tools.nixos-generate-config.enable = false;

    # experimental
    etc.overlay = {
      enable = true;
      mutable = true;
    };

    stateVersion = "26.11";
  };
}
