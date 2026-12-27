{
  description = "px-nixos";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-flatpak.url = "github:gmodena/nix-flatpak";
    matuwall = {
      url = "github:naurissteins/Matuwall";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    octopus = {
      url = "github:pxotitas/octopus";
      flake = false;
    };
    rscode = {
      url = "github:rokartur/rscode";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    radmin-vpn-linux = {
      url = "github:baptisterajaut/radmin-vpn-linux";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, nix-flatpak, ... }@inputs:
    let
      system = "x86_64-linux";
      user = "px";
      pkgs = nixpkgs.legacyPackages.${system};
    in
    {
      nixosConfigurations.px-nixos = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = { inherit inputs user; };
        modules = [
          ./hosts/macbook/host.nix
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              backupFileExtension = "bak";
              extraSpecialArgs = { inherit inputs user; };
              users.${user} = import ./home/home.nix;
            };
          }
        ];
      };

      packages.${system}.octopus = pkgs.callPackage ./pkgs/octopus.nix { src = inputs.octopus; };

      devShells.${system}.octopus = pkgs.mkShell {
        inputsFrom = [ (pkgs.callPackage ./pkgs/octopus.nix { src = inputs.octopus; }) ];
        packages = with pkgs; [ rust-analyzer clippy rustfmt ];
      };
    };
}
