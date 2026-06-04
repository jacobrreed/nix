{ den, ... }:
let
  settings = import ../../settings.nix;
in
{
  den.aspects.git.homeManager = { ... }: {
    programs.delta = {
      enable = true;
      enableGitIntegration = true;
      options = {
        navigate = true;
        side-by-side = true;
      };
    };

    programs.git = {
      enable = true;
      settings = {
        user = {
          name = settings.gitUserName;
          email = settings.gitUserEmail;
        };
        core = {
          editor = "nvim";
          pager = "delta";
          sshCommand = "ssh -F ~/.ssh/config";
        };
        init.defaultBranch = "master";
        pull.rebase = true;
        push.autoSetupRemote = true;
        http.postBuffer = 157286400;
        http."https://*.oracle.com".sslVerify = false;
        http."https://*.oraclecorp.com".sslVerify = false;
        http."https://*.oracleiaas.com".sslVerify = false;
        http."https://oci.private.devops.scmservice.us-phoenix-1.oci.oracleiaas.com".sslVerify = false;
        rerere.enabled = true;
        column.ui = "auto";
        branch.sort = "-committerdate";
        credential."https://github.com".helper = "!/opt/homebrew/bin/gh auth git-credential";
        url."git@github.com:".insteadOf = "https://github.com/";
        alias = {
          lg = "log --graph --abbrev-commit --decorate --format=format:'%C(bold blue)%h%C(reset) - %C(bold green)(%ar)%C(reset) %C(white)%s%C(reset) %C(dim white)- %an%C(reset)%C(auto)%d%C(reset)' --all";
          squash = "!f(){ git reset $(git commit-tree \"HEAD^{tree}\" \"$@\");};f";
        };
      };
    };
  };
}
