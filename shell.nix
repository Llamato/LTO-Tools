{ pkgs ? import <nixpkgs> {} }:
pkgs.mkShell {
  buildInputs = with pkgs; [
    bash
    mt-st
    sg3_utils
    p7zip
    ripgrep
  ];

  shellHook = ''
    bash ./menu.sh
  '';
}
