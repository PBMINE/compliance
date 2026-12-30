{
  pkgs,
  inputs,
  lib,
  ...
}:
let
  luauLsp = pkgs.callPackage ./packages/luau-lsp.nix { inherit inputs; };
  rojo = pkgs.callPackage ./packages/rojo.nix { };
  selenePatched = pkgs.callPackage ./packages/selene.nix { };
  styluaPatched = pkgs.callPackage ./packages/stylua.nix { };
  customPlugins = pkgs.callPackage ./packages/nvim-plugins.nix { };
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
          exrc = true;
        };

        pluginOverrides.cord-nvim = pkgs.vimPlugins.cord-nvim.overrideAttrs (_: {
          pname = "cord-nvim";
        });

        statusline.lualine.enable = true;
        telescope.enable = true;
        autocomplete.nvim-cmp.enable = true;
        presence.cord-nvim = {
          enable = true;
          setupOpts.advanced.server.update = "none";
        };

        filetree = {
          neo-tree = {
            enable = true;
          };
        };

        tabline.nvimBufferline.enable = true;

        extraPackages = with pkgs; [
          luauLsp
          rojo
          selenePatched
          styluaPatched
          imagemagick
          ghostscript
        ];

        lsp = {
          enable = true;
          formatOnSave = true;
          lightbulb.enable = true;
          servers.qmlls = {
            cmd = lib.mkForce [
              "${pkgs.kdePackages.qtdeclarative}/bin/qmlls"
            ];
          };
          servers."*" = {
            capabilities = lib.mkLuaInline ''vim.tbl_deep_extend("force", capabilities, { workspace = { didChangeWatchedFiles = { dynamicRegistration = true } } })'';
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
                type = lib.mkLuaInline ''vim.fs.root(0, function(name) return name:match ".+%.project%.json$" end) and "roblox" or "standard"'';
              };
              types = {
                roblox_security_level = "PluginSecurity";
              };
              sourcemap = {
                enabled = true;
                autogenerate = true;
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
                luau = [ "stylua" ];
              };
              formatters = {
                stylua = {
                  command = lib.mkForce "${styluaPatched}/bin/stylua";
                };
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
          nvim-lint = {
            enable = true;
            linters_by_ft = {
              lua = [ "selene" ];
              luau = [ "selene" ];
            };
          };
        };

        autocmds = [
          {
            event = [ "InsertLeave" ];
            callback = lib.mkLuaInline ''
              function(args)
                nvf_lint(args.buf)
              end
            '';
          }
        ];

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
          qml.enable = true;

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
