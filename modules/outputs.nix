{ inputs, ... }:
let
  settings = import ../settings.nix;
in
{
  perSystem = { system, self', ... }: {
    packages.default = inputs.self.darwinConfigurations.${settings.hostname}.system;
  };
}
