{
  pkgs,
  ...
}:
{
  imports = [
    ./hardware
    ./environment
    ./nix
    ./security
    ./services
    ./programs
  ];

  system.replaceDependencies.replacements = [
    {
      oldDependency = pkgs.libinput.out;
      newDependency =
        (pkgs.libinput.overrideAttrs (_: {
          version = "1.32.0";
          src = pkgs.fetchFromGitLab {
            domain = "gitlab.freedesktop.org";
            owner = "libinput";
            repo = "libinput";
            tag = "1.32.0";
            hash = "sha256-nPvnFqb/t+1IKbdDzmr5ht/BG2OAl1AJm1c24lBULoM=";
          };
        })).out;
    }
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

  # experimental
  system.etc.overlay = {
    enable = true;
    mutable = true;
  };

  system.stateVersion = "26.11";
}
