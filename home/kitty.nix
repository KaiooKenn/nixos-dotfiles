{ config, pkgs, ... }:

{
  programs.kitty = {
    enable = true;
    themeFile = "gruvbox-dark";
  };
}
