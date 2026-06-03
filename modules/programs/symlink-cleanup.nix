{ den, ... }:
{
  den.aspects.symlink-cleanup.homeManager =
    { lib, ... }:
    let
      managedPaths = [
        ".config/bat"
        ".config/borders"
        ".config/btop"
        ".config/flameshot/flameshot.ini"
        ".config/fastfetch"
        ".config/karabiner"
        ".config/kitty/kitty.conf"
        ".config/flameshot"
        ".config/lazygit"
        ".config/lazygit/config.yml"
        ".config/lsd"
        ".config/mise"
        ".config/skhd"
        ".config/sketchybar"
        ".config/starship"
        ".config/starship/starship.toml"
        ".config/tealdeer/config.toml"
        ".config/tealdeer"
        ".config/yabai"
        ".config/yazi"
        ".gitconfig"
        ".zshrc"
      ];
      script = builtins.concatStringsSep "\n" (
        map (path: ''
          target="$HOME/${path}"
          if [ -L "$target" ]; then
            resolved="$(readlink "$target")"
            case "$resolved" in
              $HOME/dotfiles/*|../dotfiles/*|dotfiles/*)
                echo "Removing managed dotfiles symlink: $target -> $resolved"
                rm "$target"
                ;;
            esac
          fi
        '') managedPaths
      );
    in
    {
      home.activation.removeManagedDotfileSymlinks = lib.hm.dag.entryBefore [ "checkLinkTargets" ] script;
    };
}
