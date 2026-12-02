{
  vim.keymaps = [
    ### snacks
    {
      key = "<leader>w";
      mode = "n";
      action = "<cmd>w<CR>";
      desc = "Write file";
    }
    {
      key = "<leader>e";
      mode = "n";
      action = "<cmd>lua Snacks.explorer()<CR>";
      desc = "File explorer";
    }
    {
      key = "<leader>g";
      mode = "n";
      action = "<cmd>lua Snacks.lazygit()<CR>";
      desc = "Lazygit";
    }
    {
      key = "<leader>t";
      mode = "n";
      action = "<cmd>lua Snacks.terminal()<CR>";
      desc = "Terminal";
    }
    {
      key = "<leader>Q";
      mode = "n";
      action = "<cmd>lua Snacks.bufdelete()<CR>";
      desc = "Delete current buffer";
    }
    {
      key = "<leader>f";
      mode = "n";
      action = "<cmd>lua Snacks.picker()<CR>";
      desc = "Picker";
    }
    {
      key = "gd";
      mode = "n";
      action = "<cmd>lua Snacks.picker.lsp_definitions()<CR>";
      desc = "LSP Definitions";
    }
    {
      key = "gr";
      mode = "n";
      action = "<cmd>lua Snacks.picker.lsp_references()<CR>";
      desc = "LSP References";
    }
    {
      key = "gi";
      mode = "n";
      action = "<cmd>lua Snacks.picker.lsp_implementations()<CR>";
      desc = "LSP Implementations";
    }
    ### other
    {
      key = "<leader>?";
      mode = "n";
      action = "<cmd>WhichKey<CR>";
      desc = "which-key";
    }
    {
      key = "<Tab>";
      mode = "i";
      action = "<C-t>";
      desc = "Indent";
    }
    {
      key = "<leader>tt";
      mode = "n";
      action = "<cmd>Trouble diagnostics<CR>";
      desc = "Buffer diagnostics";
    }
    {
      key = "K";
      mode = "n";
      action = "<cmd>lua vim.lsp.buf.hover()<CR>";
      desc = "LSP Hover";
    }
  ];
}
