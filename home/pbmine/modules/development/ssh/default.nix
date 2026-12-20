{ config, pkgs, ... }:

let
  sshKey = "${config.home.homeDirectory}/.ssh/id_tpm_git";

  pkcs11Provider = "/run/current-system/sw/lib/libtpm2_pkcs11.so";

  tpmFingerprint = "SHA256:S2fXvsHiJoZSydpXq1WHgMRjhD/YdxlxRnn9CEeFx3g";

  sshAdd = "${config.services.ssh-agent.package}/bin/ssh-add";

  # might split this into a app instead of a shell script
  sshAskpass = pkgs.writeShellScript "ssh-askpass-tpm" ''
    while IFS='=' read -r name value; do
      case "$name" in
        DISPLAY|WAYLAND_DISPLAY|XAUTHORITY|XDG_RUNTIME_DIR|DBUS_SESSION_BUS_ADDRESS|XDG_CURRENT_DESKTOP|XDG_SESSION_TYPE|QT_QPA_PLATFORM)
          export "$name=$value"
          ;;
      esac
    done < <(${pkgs.systemd}/bin/systemctl --user show-environment)

    exec ${pkgs.lxqt.lxqt-openssh-askpass}/bin/lxqt-openssh-askpass "$@"
  '';

  loadTpmProvider = pkgs.writeShellScript "ssh-add-tpm-pkcs11" ''
    set -eu

    if ${sshAdd} -l 2>/dev/null \
      | ${pkgs.gnugrep}/bin/grep -Fq -- '${tpmFingerprint}'; then
      exit 0
    fi


    ${sshAdd} -e '${pkcs11Provider}' >/dev/null 2>&1 || true

    exec ${sshAdd} -s '${pkcs11Provider}'
  '';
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

  systemd.user.services.ssh-agent-tpm-pkcs11 = {
    Unit = {
      Description = "Load TPM2 PKCS#11 provider into SSH agent";

      Requires = [ "ssh-agent.service" ];
      After = [
        "graphical-session.target"
        "ssh-agent.service"
      ];

      Requisite = [ "graphical-session.target" ];

      PartOf = [
        "graphical-session.target"
        "ssh-agent.service"
      ];
    };

    Service = {
      Type = "oneshot";
      RemainAfterExit = true;

      Environment = [
        "SSH_AUTH_SOCK=%t/${config.services.ssh-agent.socket}"
        "TPM2_PKCS11_STORE=${config.home.homeDirectory}/.tpm2_pkcs11"
        "SSH_ASKPASS=${sshAskpass}"
        "SSH_ASKPASS_REQUIRE=force"
      ];

      ExecStart = "${loadTpmProvider}";
      ExecStop = "-${sshAdd} -e ${pkcs11Provider}";
    };

    Install.WantedBy = [ "graphical-session.target" ];
  };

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
