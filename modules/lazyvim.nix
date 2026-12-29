{ inputs, config, pkgs, ... }:

{
  imports = [ inputs.lazyvim.homeManagerModules.default ];

  programs.lazyvim = {
    enable = true;

    extras = {
      lang.nix.enable = true;
      lang.python = {
        enable = true;
        installDependencies = true;
        installRuntimeDependencies = true;
      };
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

    treesitterParsers = with pkgs.vimPlugins.nvim-treesitter-parsers; [
      nix
      python
    ];

    plugins = {
      colorscheme = ''
        return {
          {
            "ellisonleao/gruvbox.nvim",
            opts = {
              -- İsteğe bağlı ayarlar: "hard", "soft" veya "" (varsayılan)
              -- contrast = "hard",
              -- transparent_mode = true,
            },
          },
          {
            "LazyVim/LazyVim",
            opts = {
              colorscheme = "gruvbox",
            },
          },
        } 
    '';
    };
  };
}

