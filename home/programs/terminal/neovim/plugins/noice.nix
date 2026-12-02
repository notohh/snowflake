{
  vim.ui.noice = {
    enable = true;
    setupOpts = {
      cmdline.enabled = true;
      messages.enabled = false;
      presets = {
        bottom_search = true;
        command_palette = false;
        long_message_to_split = true;
        inc_rename = false;
        lsp_doc_border = false;
      };
    };
  };
}
