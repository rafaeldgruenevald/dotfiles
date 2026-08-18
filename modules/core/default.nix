{ config, pkgs, ... }:
{
  imports = [
    ./intel.nix
    ./programs.nix
    ./programming.nix
    ./virtualization.nix
  ];
}
