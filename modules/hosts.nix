{ lib, ... }:
{
  den.hosts.aarch64-darwin.jrreed-mac = {
    users.jrreed = { };
  };

  den.schema.user.classes = lib.mkDefault [ "homeManager" ];

  den.default = {
    darwin.system.stateVersion = 6;
    homeManager.home.stateVersion = "25.11";
  };
}
