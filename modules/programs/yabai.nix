{ den, ... }:
let
  settings = import ../../settings.nix;
in
{
  den.aspects.yabai.darwin = { config, ... }: {
    services.yabai = {
      enable = true;
      enableScriptingAddition = true;
      config = {
        focus_follows_mouse = "autofocus";
        window_shadow = "off";
        window_opacity = "on";
        window_opacity_duration = "0.0";
        active_window_opacity = "1.0";
        normal_window_opacity = "1.0";
        insert_feedback_color = "0xff61afef";
        split_ratio = "0.50";
        auto_balance = "on";
        mouse_drop_action = "swap";
        layout = "bsp";
        top_padding = 0;
        bottom_padding = 10;
        left_padding = 5;
        right_padding = 5;
        window_gap = 10;
        external_bar = "all:50:0";
      };
      extraConfig = ''
        yabai -m signal --add event=dock_did_restart action="sudo -n yabai --load-sa >/dev/null 2>&1 || true"
        sudo -n yabai --load-sa >/dev/null 2>&1 || true

        setup_space() {
          idx="$1"
          name="$2"
          display="$3"

          space=$(yabai -m query --spaces --space "$idx")
          if [ -z "$space" ]; then
            yabai -m space --create "$display"
            space=$(yabai -m query --spaces --space "$idx")
          fi

          yabai -m space "$idx" --label "$name"

          current_display=$(printf '%s' "$space" | jq -r '.display // empty')
          if [ "$current_display" != "$display" ]; then
            yabai -m space "$idx" --display "$display"
          fi
        }

        existing_spaces=$(yabai -m query --spaces | jq '.[] | .index')
        for i in $existing_spaces; do
          if [ "$i" -gt 5 ]; then
            yabai -m space "$i" --destroy
          fi
        done

        setup_space 1 dev 1
        setup_space 2 email 1
        setup_space 3 zoom 1
        setup_space 4 notes 1
        setup_space 5 slack 2

        yabai -m rule --add app="^Oracle Unified Login$" manage=off
        yabai -m rule --add app="^System Preferences$" manage=off
        yabai -m rule --add app="^System Settings$" manage=off
        yabai -m rule --add app="^Cisco Secure Client$" manage=off
        yabai -m rule --add app="^Calculator$" manage=off
        yabai -m rule --add app="^Bitwarden$" manage=off
        yabai -m rule --add app="^Finder$" manage=off
        yabai -m rule --add app=".*Authenticator.*" manage=off
        yabai -m rule --add app=".*Oracle Backup.*" manage=off
        yabai -m rule --add app=".*Proton Pass.*" manage=off
        yabai -m rule --add app=".*Chromium.*" manage=off
        yabai -m rule --add app=".*Slack.*" manage=on space=5
        yabai -m rule --add app="^Microsoft Outlook$" title="^[0-9]+ Reminders?$" manage=off space=1
        yabai -m rule --add app="^Microsoft Outlook$" subrole!="^AXStandardWindow$" manage=off
        yabai -m rule --add app="^Microsoft Outlook$" subrole="^AXStandardWindow$" title!="^[0-9]+ Reminders?$" manage=on space=2
        yabai -m rule --add app=".*zoom.*" subrole!="^AXStandardWindow$" manage=off
        yabai -m rule --add app=".*zoom.*" subrole="^AXStandardWindow$" manage=on space=3
        yabai -m rule --add app=".*Firefox.*" manage=on space=1
        yabai -m rule --add app=".*kitty.*" manage=on space=1
        yabai -m rule --add app=".*Obsidian.*" manage=on space=4
        yabai -m rule --apply

        yabai -m signal --add event=window_focused action="sketchybar -m --trigger window_focus &> /dev/null"
        yabai -m signal --add event=window_focused action="$HOME/.config/yabai/toggle_focus_follows_mouse.sh"
        yabai -m signal --add event=window_title_changed action="sketchybar -m --trigger title_change &> /dev/null"
        yabai -m signal --add event=system_woke action="sh -c 'sleep 1; sketchybar --reload'"

        yabai -m signal --add event=window_created action="$HOME/.config/yabai/refresh_window_list.sh"
        yabai -m signal --add event=window_destroyed action="$HOME/.config/yabai/refresh_window_list.sh"
        yabai -m signal --add event=window_title_changed action="$HOME/.config/yabai/refresh_window_list.sh"
      '';
    };

    launchd.user.agents.yabai.serviceConfig.EnvironmentVariables.HOME =
      config.users.users.${settings.username}.home;
  };

  den.aspects.yabai.provides.to-users.homeManager = { config, ... }: {
    xdg.configFile."yabai".source =
      config.lib.file.mkOutOfStoreSymlink "${settings.repoDirectory}/assets/yabai";
  };
}
