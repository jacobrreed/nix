{ den, ... }:
{
  den.aspects.sketchybar.darwin = { config, pkgs, ... }: {
    services.sketchybar = {
      enable = true;
      extraPackages = with pkgs; [ jq gnumake gcc switchaudio-osx ];
      config = ''
        export HOME="${config.users.users.jrreed.home}"
        export XDG_CONFIG_HOME="$HOME/.config"
        exec ${pkgs.bash}/bin/bash "$HOME/.config/sketchybar/sketchybarrc"
      '';
    };

    launchd.user.agents.sketchybar.serviceConfig.EnvironmentVariables = {
      HOME = config.users.users.jrreed.home;
      XDG_CONFIG_HOME = "${config.users.users.jrreed.home}/.config";
    };
  };

  den.aspects.sketchybar.provides.to-users.homeManager = { config, ... }: {
    xdg.configFile."sketchybar".source =
      config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/nix/assets/sketchybar";
  };
}
