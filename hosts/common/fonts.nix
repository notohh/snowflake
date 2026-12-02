{ pkgs, ... }:
{
  fonts = {
    enableDefaultPackages = false;
    fontDir.enable = true;
    packages = with pkgs; [
      corefonts
      noto-fonts
      noto-fonts-cjk-sans
      twitter-color-emoji
      nerd-fonts.agave
    ];

    fontconfig = {
      enable = true;
      allowBitmaps = true;
      defaultFonts = {
        monospace = [
          "Agave Nerd Font Mono"
          "Twitter Color Emoji"
        ];
        serif = [
          "Noto Serif"
          "Twitter Color Emoji"
        ];
        sansSerif = [
          "Noto Sans"
          "Twitter Color Emoji"
        ];
        emoji = [ "Twitter Color Emoji" ];
      };
      hinting = {
        enable = true;
        style = "full";
      };
    };
  };
}
