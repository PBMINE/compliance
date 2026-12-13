{
  inputs,
  pkgs,
  ...
}:
let
  luau-lsp-latest = pkgs.luau-lsp.overrideAttrs (oldAttrs: {
    version = "1.70.1";
    src = pkgs.fetchFromGitHub {
      owner = "JohnnyMorganz";
      repo = "luau-lsp";
      rev = "0de6a18a0259de9596264e925c1bb4e12ad754e8";
      fetchSubmodules = true;
      hash = "sha256-MB4wTEtaXlKEE/vOE8zRSbPenuvuoAu1v0T5rypRuuM=";
    };

    nativeBuildInputs = (oldAttrs.nativeBuildInputs or [ ]) ++ [
      pkgs.python3
    ];
  });
in
{
  vim = {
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
      inputs.qml-language-server.packages.${pkgs.stdenv.hostPlatform.system}.default
      luau-lsp-latest
      pkgs.rojo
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
        package =
          (pkgs.fetchFromGitHub {
            owner = "PBMINE";
            repo = "matugen.nvim";
            rev = "main";
            hash = "sha256-fmjZbQvGTLYVHQioitBTFXY7uugwyrbXdKWYgnOObHY=";
          }).overrideAttrs
            (oldAttrs: {
              pname = "matugen.nvim";
            });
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
          fflags = {
            enable_by_default = true;

            enable_new_solver = true;

            sync = true;

            override = {
              LuauExperimentalIfLocalSyntax = true;
              LuauExperimentalIfLocalAnalysis = true;

              LuauExperimentalWhileLocalSyntax = true;
              LuauExperimentalWhileLocalAnalysis = true;

              LuauExportValueSyntax = true;
              LuauExportValueTypecheck = true;
              LuauExportAnnotationBinding = true;
              LuauExportTypecheckTypepacks = true;
              LuauCyclicRequireTypeInference = true;
              LuauCyclicRequireTopLevelAccessError = true;
              LuauExportedTypesParticipateInScc = true;
              LuauOptimizeExportTable = true;

              LuauCoroutineFinally = true;
              LuauCoroutineFinallyAnalysis = true;

              DebugLuauUserDefinedClassesRuntime = true;
              DebugLuauUserDefinedClasses = true;
              LuauAllowGlobalDeclarationToBeCalledClass = true;

              LuauUseExplicitTypeArgsInGenerics = true;
              LuauAutocompleteIfSlurpsCond = true;
              LuauAutocompleteDotMethodConversion = true;
              LuauRefactorAutocompleteAncestry = true;
              LuauFindFullAncestryLooksIntoTypePacks = true;
            };
          };
        };
      };

      "rojo.nvim" = {
        package =
          (pkgs.fetchFromGitHub {
            owner = "ShouxTech";
            repo = "rojo.nvim";
            rev = "main";
            hash = "sha256-gg/i2pTkSgK9B6lqSu3iumKF6ETRfJLS1rF9IkSSndI=";
          }).overrideAttrs
            (oldAttrs: {
              pname = "rojo.nvim";
            });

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
        format.type = [
          "nixfmt-rs"
        ];
        lsp.servers = [ "nixd" ];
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
}
