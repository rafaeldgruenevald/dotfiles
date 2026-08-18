{ config, pkgs, ... }:

{
  home.file.".config/nvim/".source =
    config.lib.file.mkOutOfStoreSymlink "/home/rafaeldg/dotfiles/modules/nvim/hm/nvim/";
}
