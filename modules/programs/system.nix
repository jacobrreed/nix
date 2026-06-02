{ den, inputs, ... }:
{
  den.aspects.system.darwin = { ... }: {
    nixpkgs.hostPlatform = "aarch64-darwin";
    nixpkgs.config.allowUnfree = true;

    users.users.jrreed.home = "/Users/jrreed";
    system.primaryUser = "jrreed";

    networking.hostName = "jrreed-mac";
    networking.localHostName = "jrreed-mac";
    networking.computerName = "jrreed-mac";

    programs.zsh.enable = true;
    environment.shells = [ ];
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
        "jrreed"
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
