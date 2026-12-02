{ inputs, pkgs, ... }:
{
  imports = [ inputs.stylix.homeModules.stylix ];
  stylix = {
    enable = true;
    autoEnable = false;
    polarity = "dark";
    enableReleaseChecks = false;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/onedark.yaml";
    fonts = {
      monospace = {
        name = "Agave Nerd Font Mono";
        package = pkgs.nerd-fonts.agave;
      };
      serif = {
        name = "Noto Serif";
        package = pkgs.noto-fonts;
      };
      sansSerif = {
        name = "Noto Sans";
        package = pkgs.noto-fonts;
      };
      emoji = {
        name = "Twitter Color Emoji";
        package = pkgs.twitter-color-emoji;
      };
      sizes = {
        applications = 12;
        desktop = 12;
        popups = 12;
        terminal = 15;
      };
    };
    opacity = {
      terminal = 0.6;
    };
    targets = {
      fontconfig.enable = true;
      gtk.enable = true;
      qt.enable = true;
      lazygit.enable = true;
      nushell.enable = true;
      yazi.enable = true;
      zellij.enable = true;
      bat.enable = true;
      ghostty.enable = true;
      starship.enable = true;
    };
  };
}
