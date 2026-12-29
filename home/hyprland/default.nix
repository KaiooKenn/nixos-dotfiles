{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    hyprpaper
  ];

  xdg.configFile."hypr/hyprland.lua".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/nixos-dotfiles/home/hyprland/hyprland.lua";

  xdg.configFile."hypr/hyprpaper.conf".source = ./hyprpaper.conf;
}
