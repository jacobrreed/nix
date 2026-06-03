{ den, ... }:
let
  settings = import ../settings.nix;
in
{
  den.aspects.${settings.hostname} = {
    includes = [
      den.aspects.system
      den.aspects.packages
      den.aspects.homebrew
      den.aspects.fonts
      den.aspects.stylix
      den.aspects.yabai
      den.aspects.skhd
      den.aspects.sketchybar
      den.aspects.jankyborders
      den.aspects.karabiner
    ];
  };

  den.aspects.${settings.username} = {
    includes = [
      den.aspects.shell-zsh
      den.aspects.git
      den.aspects.starship
      den.aspects.fastfetch
      den.aspects.direnv
      den.aspects.zoxide
      den.aspects.lazygit
      den.aspects.yazi
      den.aspects.mise
      den.aspects.lsd
      den.aspects.bat
      den.aspects.btop
      den.aspects.kitty
      den.aspects.flameshot
      den.aspects.obsidian
      den.aspects.tealdeer
      den.aspects.symlink-cleanup
    ];
  };
}
