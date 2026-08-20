{
  config,
  pkgs,
  inputs,
  ...
}:

{
  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment.systemPackages = with pkgs; [
    # General Stuff
    ripgrep
    cmake
    unzip
    wget
    btop
    fzf

    # Dev Tools
    anydesk
    chromium
    firefox
    jetbrains.idea-oss
    #jetbrains.rust-rover
    #jetbrains.webstorm
    jetbrains.clion
    vcpkg
    raylib
    #stm32cubemx
    arduino-ide

    # Terminal
    fd
    vim
    eza
    bat
    tldr
    zoxide
    fastfetch
  ];

  # Required for nixd
  nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];

  nixpkgs.config.permittedInsecurePackages = [
    "libxml2-2.13.8"
    #"qtwebengine-5.15.19"
  ];
}
