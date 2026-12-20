{ config, ... }:

let
  gitEmail = "93832445+PBMINE@users.noreply.github.com";
  sshKey = "${config.home.homeDirectory}/.ssh/id_ed25519";
in
{
  programs.git = {
    enable = true;

    signing = {
      format = "ssh";
      key = "${sshKey}.pub";
      signByDefault = true;

      allowedSigners = ''
        ${gitEmail} namespaces="git" ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIFIa96RloL4X9nT6CPzAyWBuG47tZ7+fu71R03mcEuf/
      '';
    };

    settings = {
      user = {
        name = "PBMINE";
        email = gitEmail;
      };

      init = {
        defaultBranch = "main";
        defaultRefFormat = "reftable";
        defaultObjectFormat = "sha256";
      };

      pull.rebase = true;
      push.autoSetupRemote = true;

      fetch.prune = true;

      diff = {
        algorithm = "histogram";
        colorMoved = "zebra";
      };

      merge.conflictStyle = "zdiff3";

      rebase = {
        autoSquash = true;
        missingCommitsCheck = "error";
        autoStash = true;
      };

      branch.sort = "-committerdate";
      tag.sort = "version:refname";

      core.editor = "nvim";

      rerere.enabled = true;
    };
  };
}
