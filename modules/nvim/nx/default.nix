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
    # LSP & Formatters
    nixd
    nixfmt-rfc-style
    lua-language-server
    stylua
    typescript-language-server
    prettierd
    ccls
  ];

  # Required for nixd
  nix.nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
}
