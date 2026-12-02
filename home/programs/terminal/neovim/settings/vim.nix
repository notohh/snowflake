_: {
  vim = {
    globals = {
      mapleader = " ";
      maplocalleader = " ";
      editorconfig = true;
    };
    options = {
      timeout = true;
      tm = 1500;
      autowrite = true;
      autowriteall = true;
    };
    luaConfigRC = {
      nix-autopairs = builtins.readFile ../lua/nix-autopairs.lua;
    };
    diagnostics = {
      enable = true;
      config = {
        float = {
          border = "rounded";
          source = "always";
        };
        virtual_text = true;
        underline = true;
        signs = true;
        update_in_insert = true;
        severity_sort = true;
      };
    };
    # autocmds = [
    #   {
    #
    #   }
    # ];
  };
}
