{
  nixpkgs,
  inputs,
  system ? "x86_64-linux",
}:

hostPath:

nixpkgs.lib.nixosSystem {
  inherit system inputs self;

  specialArgs = {
    inherit inputs;
  };

  modules = [
    hostPath
    inputs.home-manager.nixosModules.default
  ];
}
