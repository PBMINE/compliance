{ config, pkgs, ... }:

let
  gitEmail = "93832445+PBMINE@users.noreply.github.com";
  sshKey = "${config.home.homeDirectory}/.ssh/id_tpm_git";
in
{
  programs.git = {
    enable = true;
    package = pkgs.gitMinimal;
    signing = {
      format = "ssh";
      key = "${sshKey}.pub";
      signByDefault = true;

      allowedSigners = ''
        ${gitEmail} namespaces="git" ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBJVLcLgVU/D4/rdarPqI80X0kQuIGofR4HdXMJ2/3Tmx51NSrXzGNo24K2osAu59SmrFMasAlLUGI+VumlGdbEs=
      '';
    };

    settings = {
      user = {
        name = "PBMINE";
        email = gitEmail;
      };

      init = {
        defaultBranch = "main";
        # defaultRefFormat = "reftable";
        # defaultObjectFormat = "sha256";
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
