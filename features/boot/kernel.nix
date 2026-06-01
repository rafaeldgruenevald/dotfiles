{config, pkgs, inputs, ...}:

{
  boot.kernelPackages = pkgs.linuxPackages_zen;
}

