{ den, ... }:
let
  bordersrc = ''
    #!/bin/bash
    options=(
      style=round
      width=5
      "inactive_color=0x4Da48cf2" \
      "active_color=0xff37f499" \
    )

    borders "''${options[@]}"
  '';
in
{
  den.aspects.jankyborders.darwin = { lib, ... }: {
    services.jankyborders = {
      enable = true;
      style = "round";
      width = 5.0;
      inactive_color = lib.mkForce "0x4Da48cf2";
      active_color = lib.mkForce "0xff37f499";
    };
  };

  den.aspects.jankyborders.provides.to-users.homeManager = { ... }: {
    xdg.configFile."borders/bordersrc" = {
      text = bordersrc;
      executable = true;
      force = true;
    };
  };
}
