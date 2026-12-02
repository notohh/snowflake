{
  vim = {
    languages = {
      enableTreesitter = true;
      nix = {
        enable = true;
        lsp = {
          enable = true;
          servers = [ "nil" ];
        };
        extraDiagnostics = {
          enable = true;
          types = [
            "statix"
            "deadnix"
          ];
        };
      };
      nu = {
        enable = true;
        lsp = {
          enable = true;
          servers = [ "nushell" ];
        };
      };
      lua = {
        enable = true;
        extensions.lazydev.enable = true;
        lsp = {
          enable = true;
          servers = [ "lua-language-server" ];
        };
        extraDiagnostics = {
          enable = true;
          types = [ "selene" ];
        };
      };
      python = {
        enable = true;
        lsp = {
          enable = true;
          servers = [ "ty" ];
        };
        extraDiagnostics = {
          enable = false;
        };
      };
      markdown = {
        enable = true;
        extensions.render-markdown-nvim.enable = true;
        lsp = {
          enable = true;
          servers = [ "rumdl" ];
        };
        extraDiagnostics = {
          enable = true;
          types = [
            "rumdl"
          ];
        };
      };
      yaml = {
        enable = true;
        lsp = {
          enable = true;
          servers = [ "yaml-language-server" ];
        };
      };
      just = {
        enable = true;
        lsp.enable = true;
      };
      typst = {
        enable = true;
        extensions.typst-preview-nvim.enable = true;
        lsp.enable = true;
      };
    };
    lsp = {
      enable = true;
      trouble.enable = true;
      servers = {
        nil = {
          capabilities = {
            documentFormatting = false;
            documentRangeFormatting = false;
          };
        };
        lua-language-server = {
          root_markers = [
            ".luarc.json"
            ".git"
          ];
          settings = {
            Lua = {
              diagnostics.globals = [ "vim" ];
              runtime.version = "LuaJIT";
              format.enable = false;
              workspace = {
                checkThirdParty = false;
                ignoreDir = [
                  ".git"
                  ".direnv"
                  "result"
                  "node_modules"
                  "target"
                ];
                useGitIgnore = true;
              };
              diagnostics = {
                workspaceEvent = "None";
              };
            };
          };
        };
      };
    };
  };
}
