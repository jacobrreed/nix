{ lib, ... }:
let
  settings = import ../settings.nix;
in
{
  den.hosts.${settings.hostPlatform}.${settings.hostname} = {
    users.${settings.username} = { };
  };

  den.schema.user.classes = lib.mkDefault [ "homeManager" ];

  den.default = {
    darwin.system.stateVersion = 6;
    homeManager.home.stateVersion = "25.11";
  };
}
