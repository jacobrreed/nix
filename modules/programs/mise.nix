{ den, ... }:
{
  den.aspects.mise.homeManager = { ... }: {
    programs.mise = {
      enable = true;
      enableZshIntegration = true;
    };
    programs.direnv.mise.enable = true;
  };
}
