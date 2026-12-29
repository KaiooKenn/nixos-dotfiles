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
      kdePackages.qtdeclarative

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
      qmljs
    ];

    plugins = {
      qml = ''
        return {
          {
            "neovim/nvim-lspconfig",
            opts = {
              servers = {
               qmlls = {
                 mason = false,
                  cmd = {
                    "qmlls",
                    "-I", "${pkgs.kdePackages.qtdeclarative}/lib/qt-6/qml",
                    "-I", "${pkgs.quickshell}/lib/qt-6/qml",
                  },
                },
              },
            },
          },
          {
            "stevearc/conform.nvim",
            opts = {
              formatters_by_ft = {
                qml = { "qmlformat" },
              },
            },
          },
       }
      '';

      colorscheme = ''
        return {
          {
            "ellisonleao/gruvbox.nvim",
            opts = {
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

