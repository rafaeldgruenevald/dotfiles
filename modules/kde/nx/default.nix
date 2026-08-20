{
  config,
  pkgs,
  inputs,
  lib,
  ...
}:
{
  # Enable Plasma
  services = {
    desktopManager.plasma6.enable = true;

    # Default display manager for Plasma
    #displayManager.sddm.enable = true;
    #displayManager.sddm.wayland.enable = true;

    # Optionally enable xserver
    # xserver.enable = true;
  };

  environment.systemPackages = with pkgs; [
    # KDE Utilities
    kdePackages.discover # Optional: Software center for Flatpaks/firmware updates
    kdePackages.kcalc # Calculator
    kdePackages.kcharselect # Character map
    kdePackages.kclock # Clock app
    kdePackages.kcolorchooser # Color picker
    kdePackages.kolourpaint # Simple paint program
    kdePackages.ksystemlog # System log viewer
    #kdePackages.sddm-kcm # SDDM configuration module
    kdiff3 # File/directory comparison tool

    # Hardware/System Utilities (Optional)
    kdePackages.partitionmanager # Disk and partition management
    wayland-utils # Wayland diagnostic tools
    wl-clipboard # Wayland copy/paste support
  ];
}
