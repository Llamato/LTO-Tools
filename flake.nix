{
  description = "development environment for c64 assembly applications using acme assembler";

  inputs = {
    nixpkgs.url = "github:NixOs/nixpkgs/nixos-26.05";
    flake-utils.url = "github:numtide/flake-utils";
    dotfiles-llamato = {
      url = "github:llamato/dotfiles";
      flake = false;
    };
  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
      supportedSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "riscv64-linux"
        "aarch64-darwin"
        "x86_64-darwin"
      ];
    in
    inputs.flake-utils.lib.eachSystem supportedSystems (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
        stenc = pkgs.callPackage (inputs.dotfiles-llamato + "/nixos/packages/stenc/package.nix") { };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            bash
            mt-st
            sg3_utils
            p7zip
            ripgrep
            stenc
          ];
          shellHook = ''
            bash ./menu.sh
          '';
        };
      }
    );
}
