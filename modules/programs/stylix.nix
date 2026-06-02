{ den, inputs, ... }:
{
  den.aspects.stylix.darwin = { pkgs, lib, ... }: {
    imports = [ inputs.stylix.darwinModules.stylix ];

    stylix = {
      enable = true;
      enableReleaseChecks = false;
      polarity = "dark";
      base16Scheme = "${inputs.base16-schemes}/base16/eldritch.yaml";

      fonts = {
        serif = {
          name = "Roboto";
          package = pkgs.roboto;
        };
        sansSerif = {
          name = "Roboto";
          package = pkgs.roboto;
        };
        monospace = {
          name = "NeonMono";
          package = pkgs.stdenvNoCC.mkDerivation {
            pname = "neonmono";
            version = "1.0.0";
            src = ../../assets/fonts;
            installPhase = ''
              runHook preInstall
              mkdir -p $out/share/fonts/truetype
              cp NeonMono*.ttf $out/share/fonts/truetype/
              runHook postInstall
            '';
          };
        };

        sizes = {
          terminal = 16;
          applications = 13;
        };
      };
    };
  };

  den.aspects.stylix.provides.to-users.homeManager = { lib, ... }: {
    stylix.targets = {
      blender.enable = false;
      gdu.enable = false;
      gtk.enable = false;
      kitty.enable = false;
      neovim.enable = false;
      obsidian.enable = false;
      starship.enable = false;
      sxiv.enable = false;
      vencord.enable = false;
      xresources.enable = false;
      yazi.enable = false;
      qt.platform = lib.mkForce "qtct";
    };
  };
}
