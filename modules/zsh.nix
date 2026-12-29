{ config, pkgs, ... }:

{ 
  programs.zsh = {
    enable = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;

    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "history"
      ];
      theme = "";
    };

    shellAliases = {
      vi = "nvim";
      vim = "nvim";
      nrs = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nixos";
    };

    initContent =''
  autoload -Uz add-zsh-hook
  setopt PROMPT_SUBST

  _git_branch() {
    local b=$(git branch --show-current 2>/dev/null)
    GIT_BRANCH=''${b//\%/%%}
  }
  add-zsh-hook precmd _git_branch

  PROMPT='%F{#928374}%D{%H:%M}%f %F{#83a598}%~%f ''${GIT_BRANCH:+%F{#b8bb26\}$GIT_BRANCH%f }%F{#fabd2f}%(!.#.$)%f '
'';
  };
}
