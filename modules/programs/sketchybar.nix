{ den, ... }:
let
  settings = import ../../settings.nix;
in
{
  den.aspects.sketchybar.darwin = { config, pkgs, ... }:
    let
      userHome = config.users.users.${settings.username}.home;
    in
    {
      services.sketchybar = {
        enable = true;
        extraPackages = with pkgs; [ jq gnumake gcc switchaudio-osx ];
        config = ''
          export HOME="${userHome}"
          export XDG_CONFIG_HOME="$HOME/.config"
          exec ${pkgs.bash}/bin/bash "$HOME/.config/sketchybar/sketchybarrc"
        '';
      };

      launchd.user.agents.sketchybar.serviceConfig.EnvironmentVariables = {
        HOME = userHome;
        XDG_CONFIG_HOME = "${userHome}/.config";
      };
    };

  den.aspects.sketchybar.provides.to-users.homeManager = { config, ... }: {
    xdg.configFile."sketchybar".source =
      config.lib.file.mkOutOfStoreSymlink "${settings.repoDirectory}/assets/sketchybar";
  };
}
