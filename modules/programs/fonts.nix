{ den, ... }:
{
  den.aspects.fonts.darwin = { pkgs, ... }:
    let
      neonMono = pkgs.stdenvNoCC.mkDerivation {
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
    in
    {
      fonts.packages = [
        neonMono
        pkgs.jetbrains-mono
        pkgs.roboto
        pkgs.nerd-fonts.symbols-only
      ];
    };
}
