{
  description = "nixRei configuration";
  
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.11";
  };

  outputs = { self, nixpkgs, ... }:
    {
      nixosConfigurations.think = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
	modules = [
	  ./configuration.nix
          ./hardware-configuration.nix
          ./thermal.nix
	  ./networking.nix
	  ./zram.nix
	  ./user.nix
	  ./packages.nix
	  ./graphics.nix
	  ./nix-ld.nix
	];
      };
    };
}
