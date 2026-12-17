{ pkgs, inputs, ... }:
let
  system = pkgs.stdenv.hostPlatform.system;

  luauLsp = pkgs.callPackage ./packages/luau-lsp.nix { inherit inputs; };
  rojo = pkgs.callPackage ./packages/rojo.nix { };
  customPlugins = pkgs.callPackage ./packages/nvim-plugins.nix { };
  qmlLanguageServer = inputs.qml-language-server.packages.${system}.default;
in
{
  programs.nvf = {
    enable = true;
    settings = {
      vim = {

        options = {
          shiftwidth = 2;
          tabstop = 2;
          softtabstop = 2;
          expandtab = true;
        };
        statusline.lualine.enable = true;
        telescope.enable = true;
        autocomplete.nvim-cmp.enable = true;

        presence.cord-nvim.enable = true;

        filetree = {
          neo-tree = {
            enable = true;
          };
        };

        tabline.nvimBufferline.enable = true;

        extraPackages = [
          qmlLanguageServer
          luauLsp
          rojo
          pkgs.imagemagick
          pkgs.ghostscript
        ];

        lsp = {
          enable = true;
          formatOnSave = true;
          lightbulb.enable = true;
          servers = {
            qml-language-server = {
              cmd = [ "qml-language-server" ];
              filetypes = [ "qml" ];
              root_markers = [
                "qmldir"
                "shell.qml"
                ".git"
              ];
            };
          };
        };

        treesitter = {
          grammars = with pkgs; [
            vimPlugins.nvim-treesitter.grammarPlugins.kdl
          ];
        };

        lazy.plugins = {
          "matugen.nvim" = {
            package = customPlugins.matugen-nvim;
            setupModule = "matugen";
            setupOpts = {
              palette_path = "~/.config/matugen/themes/nvim-colors.json";
              transparent = true;
            };
          };

          "luau-lsp.nvim" = {
            package = pkgs.vimPlugins.luau-lsp-nvim;
            setupModule = "luau-lsp";
            setupOpts = {
              platform = {
                type = "roblox";
              };
              types = {
                roblox_security_level = "PluginSecurity";
              };
              sourcemap = {
                enabled = true;
                autogenerate = true; # automatic generation when the server is initialized
                rojo_path = "rojo";
                rojo_project_file = "default.project.json";
                include_non_scripts = true;
                sourcemap_file = "sourcemap.json";
              };
              fflags = import ./luau-lsp/fflags.nix;
            };
          };

          "rojo.nvim" = {
            package = customPlugins.rojo-nvim;
            setupModule = "rojo";
            setupOpts = { };
          };
        };

        formatter = {
          conform-nvim = {
            enable = true;
            setupOpts = {
              formatters_by_ft = {
                luau = [
                  "stylua"
                ];
              };
            };
            presets = {
              stylua = {
                enable = true;
              };
            };
          };
        };

        diagnostics = {
          enable = true;
          presets = {
            selene = {
              enable = true;
            };
          };
        };

        utility = {
          images = {
            image-nvim = {
              enable = true;
              setupOpts = {
                backend = "kitty";
              };
            };
          };
        };

        languages = {
          enableTreesitter = true;
          enableFormat = true;
          nix = {
            enable = true;
            lsp.servers = [ "nixd" ];
            format = {
              type = [ "nixfmt" ];
            };
          };
          markdown.enable = true;
          zig.enable = true;
          qml = {
            enable = true;
            lsp.enable = false;
          };
          toml.enable = true;
          json.enable = true;
          lua.enable = true;
          bash.enable = true;
          xml.enable = true;
          yaml.enable = true;
        };
      };
    };
  };
}
