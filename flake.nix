{
  description = "Ari computer";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    hjem.url = "github:feel-co/hjem";
    hjem.inputs.nixpkgs.follows = "nixpkgs";
    finix.url = "github:aristosis/finixtosis";
  };

  outputs = {
    self,
    nixpkgs,
    hjem,
    ...
  }@inputs:
  let
    system = "x86_64-linux";
    localPkgs = import ./packages { inherit pkgs; };
    localModules = ./modules;
    pkgs = import nixpkgs {
      inherit system;
      config.allowUnfree = true;
    };
  in
  {
    packages.${system} = localPkgs;
    formatter.${system} = pkgs.nixfmt-tree;

    devShells.${system}.default = pkgs.mkShell {
      packages = with pkgs; [
        statix
        nixfmt
        nixfmt-tree
        nixd
      ];
    };

    nixosConfigurations = {
      ari-nuggetbox = inputs.finix.lib.finixSystem {
        inherit (pkgs) lib;
        specialArgs = {
          inherit
          localPkgs
          localModules
          hjem
          ;
          sources = inputs; # im lazy
        };
        modules = [
          { nixpkgs.pkgs = pkgs; }
          ./hosts
          ./hosts/ari-nuggetbox
        ];
      };
    };
  };
}
