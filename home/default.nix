{ config, pkgs, ... }:

{
  imports = [
    ./theme.nix
    ./lazyvim.nix
    ./zsh.nix
    ./kitty.nix
    ./hyprland
  ];

  home.username = "kaioken";
  home.homeDirectory = "/home/kaioken";
  home.stateVersion = "26.11";

  wayland.windowManager.hyprland.systemd.enable = false;
}
