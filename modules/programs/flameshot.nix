{ den, ... }:
{
  den.aspects.flameshot.homeManager = { config, ... }: {
    services.flameshot = {
      enable = true;
      settings = {
        General = {
          checkForUpdates = false;
          contrastOpacity = 188;
          copyOnDoubleClick = true;
          disabledTrayIcon = false;
          drawColor = "#ff0000";
          drawFontSize = 7;
          historyConfirmationToDelete = false;
          savePath = "${config.home.homeDirectory}/Pictures";
          showHelp = false;
          showStartupLaunchMessage = false;
          startupLaunch = true;
        };
        Shortcuts = {
          SCREENSHOT_HISTORY = "\\x10";
          TAKE_SCREENSHOT = "F13";
        };
      };
    };
  };
}
