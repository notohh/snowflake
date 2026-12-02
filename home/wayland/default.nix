{ inputs, pkgs, ... }:
{
  imports = [ ../services/greetd.nix ];
  environment = {
    systemPackages = with pkgs; [
      glib
      wl-clipboard-rs
      hyprpicker
      hyprpolkitagent
      grim
      slurp
    ];
    sessionVariables = {
      XDG_CURRENT_DESKTOP = "hyprland";
      XDG_SESSION_DESKTOP = "hyprland";
      XDG_SESSION_TYPE = "wayland";
      __GL_GSYNC_ALLOWED = "0";
      __GL_VRR_ALLOWED = "0";
      WLR_DRM_NO_ATOMIC = "1";
      _JAVA_AWT_WM_NONREPARENTING = "1";
      QT_QPA_PLATFORM = "wayland";
      QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
      GDK_BACKEND = "wayland";
      MOZ_ENABLE_WAYLAND = "1";
      XCURSOR_SIZE = "24";
      NIXOS_OZONE_WL = "1";
      EDITOR = "nvim";
      TERMINAL = "ghostty";
    };
  };
  services.dbus.enable = true;
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      inputs.hyprland.packages.${system}.xdg-desktop-portal-hyprland
    ];
    config = {
      common = {
        default = [ "*" ];
      };
    };
  };
}
