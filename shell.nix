{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  packages = with pkgs; [
    git
    tack
    nh
    just
  ];

  NIX_CONFIG = "extra-experimental-features = nix-command flakes";

  shellHook = ''
    echo "======================================================"
    echo "NixOS installation environment ready."
    echo "Available: git, tack, nh, just"
    echo "Flakes support enabled for commands inside this shell."
    echo "======================================================"
  '';
}
