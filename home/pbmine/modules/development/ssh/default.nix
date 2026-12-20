{ config, pkgs, ... }:

let
  sshKey = "${config.home.homeDirectory}/.ssh/id_tpm_git";
in
{
  services.ssh-agent = {
    enable = true;

    pkcs11Whitelist = [
      "${pkgs.tpm2-pkcs11}/lib/*"
      "/run/current-system/sw/lib/*"
    ];
  };

  systemd.user.services.ssh-agent.Service.Environment = [
    "TPM2_PKCS11_STORE=${config.home.homeDirectory}/.tpm2_pkcs11"
  ];

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      "*" = {
        AddKeysToAgent = "yes";
      };

      "github.com" = {
        User = "git";
        IdentityFile = "${sshKey}.pub";
        IdentitiesOnly = true;
      };
    };
  };
}
