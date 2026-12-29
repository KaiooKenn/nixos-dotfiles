{ config, pkgs, ... }:

{
  imports = [
    ./modules/theme.nix
    ./modules/lazyvim.nix
    ./modules/zsh.nix
    ./modules/kitty.nix
  ];

  home.username = "kaioken";
  home.homeDirectory = "/home/kaioken";
  home.stateVersion = "26.11";

  wayland.windowManager.hyprland.systemd.enable = false;
}
