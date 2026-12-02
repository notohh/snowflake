{
  vim.formatter.conform-nvim = {
    enable = true;
    presets = {
      nixfmt.enable = true;
    };
    setupOpts = {
      formatters_by_ft = {
        nix = [ "nixfmt" ];
        lua = [ "stylua" ];
        rust = [ "rustfmt" ];
        python = [ "ruff_format" ];
        json = [ "prettier" ];
        just = [ "just" ];
      };
      format_on_save = {
        timeout_ms = 2000;
        lsp_format = "fallback";
      };
    };
  };
}
