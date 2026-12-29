{ config, pkgs, ... }:

{ 
  programs.zsh = {
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "history"
      ];
      theme = "robbyrussell";
    };

    shellAliases = {
      vi = "nvim";
      vim = "nvim";
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nixos";
    };

  };
}
