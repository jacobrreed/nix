{ den, ... }:
let
  skhdConfig = ''
    # yabai is managed by nix-darwin as org.nixos.yabai; yabai --restart-service targets yabai's own helper and hangs.
    cmd + shift - r: launchctl kickstart -k "gui/$(id -u)/org.nixos.yabai"

    cmd - 1 : yabai -m space --focus 1
    cmd - 2 : yabai -m space --focus 2
    cmd - 3 : yabai -m space --focus 3
    cmd - 4 : yabai -m space --focus 4
    cmd - s : yabai -m space --focus 5

    cmd + shift - 1 : yabai -m window --space 1 --focus
    cmd + shift - 2 : yabai -m window --space 2 --focus
    cmd + shift - 3 : yabai -m window --space 3 --focus
    cmd + shift - 4 : yabai -m window --space 4 --focus
    cmd + shift - s : yabai -m window --space 5 --focus

    cmd - l : yabai -m window --focus east
    cmd - h : yabai -m window --focus west

    cmd +shift - f: yabai -m window --toggle zoom-parent
    cmd - 0x29: yabai -m window --toggle split
    cmd + shift - space: yabai -m window --toggle float

    cmd + shift - 0x1B : yabai -m window --resize right:-20:0
    cmd + shift - 0x18 : yabai -m window --resize right:20:0

    cmd + shift - h : yabai -m window --swap west
    cmd + shift - l : yabai -m window --swap east

    cmd - return: open -n -a kitty
  '';
in
{
  den.aspects.skhd.darwin = { ... }: {
    services.skhd = {
      enable = true;
      skhdConfig = skhdConfig;
    };
  };

  den.aspects.skhd.provides.to-users.homeManager = { ... }: {
    xdg.configFile."skhd/skhdrc" = {
      text = skhdConfig;
      force = true;
    };
  };
}
