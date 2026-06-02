{ den, ... }:
{
  den.aspects.karabiner.darwin = { pkgs, ... }: {
    environment.systemPackages = [ pkgs.karabiner-elements ];
  };

  den.aspects.karabiner.provides.to-users.homeManager = { ... }: {
    xdg.configFile."karabiner/karabiner.json".source = ../../assets/configs/karabiner/karabiner.json;
    xdg.configFile."karabiner/assets".source = ../../assets/configs/karabiner/assets;
  };
}
