set shell := ["zsh", "-cu"]

configuration := "jrreed-mac"

write-flake:
    nix run .#write-flake

build:
    nix build .#

switch: build
    sudo ./result/activate

update:
    nix flake update
    nix run .#write-flake
