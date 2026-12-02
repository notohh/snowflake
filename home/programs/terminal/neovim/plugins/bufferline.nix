{
  vim.tabline.nvimBufferline = {
    enable = true;
    setupOpts = {
      options = {
        mode = "buffers";
        separator_style = "thin";
        indicator.style = "underline";
        always_show_bufferline = true;
        show_buffer_close_icons = false;
        show_close_icon = false;
        show_tab_indicators = true;
        show_duplicate_prefix = false;
        show_buffer_icons = true;
        color_icons = true;
        max_name_length = 20;
        tab_size = 18;
        diagnostics = "nvim_lsp";
        modified_icon = "●";
        numbers = "none";
      };
    };
  };
}
