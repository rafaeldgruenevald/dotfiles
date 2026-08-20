# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:
{
  imports = [
    ./hardware-configuration.nix # Include the results of the hardware scan.
    ../common.nix
    ../../modules/core
    ../../modules/kde/nx
    ../../modules/gnome/nx
    ../../modules/emacs/nx
    ../../modules/nvim/nx
    inputs.home-manager.nixosModules.default
  ];

  networking.hostName = "laptop";

  users.users.rafaeldg = {
    isNormalUser = true;
    description = "Rafael Delazeri Gruenevald";
    initialPassword = "password";

    extraGroups = [
      "networkmanager"
      "syncthing"
      "libvirtd"
      "dialout"
      "wheel"
      "uucp"
      "tty"
    ];
    packages = with pkgs; [
      spotify
      discord
      libreoffice
      qbittorrent
      mpv
    ];
  };

  services.udisks2.enable = true;
  services.gvfs.enable = true;

  services.flatpak.packages = [
    "com.github.tchx84.Flatseal"
    "com.mattjakeman.ExtensionManager"
    "com.stremio.Stremio"
    "com.github.scrivanolabs.scrivano"
  ];

  # Home-Manager
  home-manager = {
    extraSpecialArgs = {
      inherit inputs;
      inherit (config.system.nixos) tags;
    };
    users = {
      "rafaeldg" = import ./home.nix;
    };
    backupFileExtension =
      "backup-"
      + pkgs.lib.readFile "${pkgs.runCommand "timestamp" { } "echo -n `date '+%Y%m%d%H%M%S'` > $out"}";
  };

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "24.11"; # Did you read the comment?
}
