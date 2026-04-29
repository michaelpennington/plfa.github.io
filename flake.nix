{
  description = "Agda environment for PLFA";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = {
    self,
    nixpkgs,
  }: let
    system = "x86_64-linux";
    pkgs = nixpkgs.legacyPackages.${system};

    # Wraps Agda with the standard library so it's globally available to this shell
    agdaEnv = pkgs.agda.withPackages (p: [
      p.standard-library
    ]);
  in {
    devShells.${system}.default = pkgs.mkShell {
      buildInputs = [
        agdaEnv
      ];
    };
  };
}
