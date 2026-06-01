{
  description = "Nixos config flake";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-25.11";

    #nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    stylix = {
      url = "github:nix-community/stylix/release-25.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak = {
      url = "github:gmodena/nix-flatpak";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    #stm32cubeide.url = "path:./modules/nixos/stm32cubeide/";

  };

  outputs =
    { self, nixpkgs, ... }@inputs:
    let
    	mkHost = import ./lib/mkHost.nix { inherit nixpkgs inputs self; };
    in
    {
    	nixosConfigurations = {
	  laptop = mkHost ./hosts/laptop;
	};
    };
}
