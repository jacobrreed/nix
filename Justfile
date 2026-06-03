set shell := ["zsh", "-cu"]

write-flake:
    nix run .#write-flake

build:
    nix build .#

switch: build
    sudo ./result/activate

update:
    nix flake update
    nix run .#write-flake
