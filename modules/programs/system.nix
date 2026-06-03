{ den, inputs, ... }:
let
  settings = import ../../settings.nix;
in
{
  den.aspects.system.darwin = { ... }: {
    nixpkgs.hostPlatform = settings.hostPlatform;
    nixpkgs.config.allowUnfree = true;

    users.users.${settings.username}.home = settings.homeDirectory;
    system.primaryUser = settings.username;

    networking.hostName = settings.hostname;
    networking.localHostName = settings.hostname;
    networking.computerName = settings.hostname;

    programs.zsh = {
      enable = true;
      enableBashCompletion = false;
      enableCompletion = false;
      enableGlobalCompInit = false;
      promptInit = "";
    };
    environment.shells = [ ];
    environment.systemPath = [
      "/opt/homebrew/bin"
      "/opt/homebrew/sbin"
    ];
    environment.pathsToLink = [ "/share/zsh" ];
    home-manager.useGlobalPkgs = true;
    home-manager.backupFileExtension = "hm-backup";

    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
      ];
      trusted-users = [
        "root"
        settings.username
      ];
      substituters = [
        "https://cache.nixos.org"
        "https://nix-community.cachix.org"
        "https://cache.garnix.io"
        "https://attic.xuyh0120.win/lantian"
        "https://neonvoidx.cachix.org"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "cache.garnix.io:CTFPyKSLcx5RMJKfLo5EEPUObbA78b0YQ2DTCJXqr9g="
        "lantian:EeAUQ+W+6r7EtwnmYjeVwx5kOGEBpjlBfPlzGlTNvHc="
        "neonvoidx.cachix.org-1:nHFGhvzWqULuNWFbuPwTP0eUW+k7utl0chxXhUJhU1Y="
      ];
    };

    system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;
  };
}
