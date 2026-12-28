{ config, pkgs, ... }:

{
  imports = [ lazyvim.homeManagerModules.default ];

  programs.lazyvim = {
    enable = true;

    extras = {
      lang.nix.enable = true;
      lang.python.enable = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
    };

    extraPackages = with pkgs; [
      # LSP servers
      nixd
      pyright

      # Formatters
      black
      alejandra

      # Tools
      ripgrep
      fd

      telescope
    ];

    treesitterParsers = with pkgs.tree-sitter-grammars; [
      tree-sitter-nix
      tree-sitter-python
    ];
  };
};
}

