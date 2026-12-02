{
  vim.presence.cord-nvim = {
    enable = true;
    setupOpts = {
      variables = true;
      editor.tooltip = "🌧️";
      display = {
        view = "full";
      };
      text = {
        editing = "Editing \${filename} \${cursor_line}:\${cursor_char}";
        viewing = "Viewing \${filename}";
        workspace = "In \${workspace}";
      };
      idle = {
        enabled = false;
      };
      advanced.plugin.cursor_update = "on_move";
    };
  };
}
