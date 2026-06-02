{
  flake-file = {
    description = "jrreed nix-darwin configuration";

    inputs = {
      nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
      nixpkgs-lib.follows = "nixpkgs";

      darwin = {
        url = "github:nix-darwin/nix-darwin";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      home-manager = {
        url = "github:nix-community/home-manager";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      den.url = "github:denful/den";
      flake-file.url = "github:vic/flake-file";

      flake-parts = {
        url = "github:hercules-ci/flake-parts";
        inputs.nixpkgs-lib.follows = "nixpkgs-lib";
      };

      import-tree.url = "github:vic/import-tree";

      base16-schemes = {
        url = "github:tinted-theming/schemes";
        flake = false;
      };

      stylix = {
        url = "github:nix-community/stylix";
        inputs.nixpkgs.follows = "nixpkgs";
      };

      nvim-config = {
        url = "github:neonvoidx/nvim";
        inputs.nixpkgs.follows = "nixpkgs";
      };
    };
  };
}
