{
  imports = [
    ./nix.nix
    ./networking.nix
    ./bluetooth.nix
    ./locale.nix
    ./audio.nix

    ../../features/boot
    ../../features/desktop
    ../../features/services
    ../../features/theming
    ../../features/hardware
  ];
}
