{
  vim.autocomplete.blink-cmp = {
    enable = true;
    setupOpts = {
      snippets.preset = "luasnip";
      sources.default = [
        "lsp"
        "path"
        "snippets"
        "buffer"
      ];
      keymap = {
        preset = "default";
        "<Tab>" = [
          "snippet_forward"
          "select_next"
          "fallback"
        ];
        "<S-Tab>" = [
          "snippet_backward"
          "select_prev"
          "fallback"
        ];
      };
    };
  };
}
