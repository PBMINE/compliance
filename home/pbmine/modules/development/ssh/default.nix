{ config, ... }:

let
  sshKey = "${config.home.homeDirectory}/.ssh/id_ed25519";
in
{
  services.ssh-agent.enable = true;

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        AddKeysToAgent = "yes";
      };

      "github.com" = {
        User = "git";
        IdentityFile = sshKey;
        IdentitiesOnly = true;
      };
    };
  };
}
