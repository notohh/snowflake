{
  vim.utility.snacks-nvim = {
    enable = true;
    setupOpts = {
      dashboard = {
        enabled = true;
        sections = [
          { section = "header"; }
          {
            section = "keys";
            gap = 1;
            padding = 1;
          }
          {
            section = "startup";
            enabled = false;
          }
        ];
      };
      terminal = {
        enabled = true;
        auto_close = true;
        shell = "nu";
      };
      explorer = {
        enabled = true;
      };
      picker = {
        enable = true;
        hidden = true;
        ignored = true;
      };
      lazygit.enabled = true;
      statuscolumn.enabled = true;
      indent.enabled = true;
      gitbrowse.enabled = true;
      rename.enabled = true;
      notifier.enabled = true;
      bufdelete.enabled = true;
      quickfile.enabled = true;
    };
  };
}
