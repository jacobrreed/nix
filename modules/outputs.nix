{ inputs, ... }:
{
  perSystem = { system, self', ... }: {
    packages.default = inputs.self.darwinConfigurations.jrreed-mac.system;
  };
}
