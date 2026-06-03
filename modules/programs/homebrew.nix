{ den, ... }:
let
  settings = import ../../settings.nix;
in
{
  den.aspects.homebrew.darwin = { ... }: {
    homebrew = {
      enable = true;
      user = settings.username;
      enableZshIntegration = false;

      onActivation = {
        autoUpdate = false;
        upgrade = false;
        cleanup = "uninstall";
        extraFlags = [ "--force-cleanup" ];
      };

      taps = [
        {
          name = "acep/brew";
          clone_target = "ssh://git@bitbucket.oci.oraclecorp.com:7999/acep/brew.git";
        }
        "homebrew/bundle"
        "homebrew/core"
        "homebrew/services"
      ];

      brews = [
        "mas"
        "pipx"
        "tccutil"
        "acep/brew/ossh"
      ];

      casks = [
        "bitwarden"
        "opensc-app"
        "rancher"
        "sf-symbols"
      ];
    };
  };
}
