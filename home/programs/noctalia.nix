{ inputs, ... }:
{
  imports = [ inputs.noctalia.homeModules.default ];

  programs.noctalia = {
    enable = true;
    settings = {
      bar = {
        order = [ "main" ];
        default = {
          monitor = {
            middle = {
              match = "DP-1";
              enabled = true;
            };
            top = {
              match = "DP-2";
              enabled = false;
            };
            left = {
              match = "DP-3";
              enabled = false;
            };
            right = {
              match = "HDMI-A-1";
              enabled = false;
            };
          };
          position = "top";
          background_opacity = 0.3;
          thickness = 38;
          margin_ends = 0;
          scale = 1.20;
          start = [
            "control-center"
            "workspaces"
          ];
          center = [
            "media"
          ];
          end = [
            "weather"
            "clock"
            "notifications"
            "tray"
          ];
        };
      };
      wallpaper = {
        enabled = false;
      };
      shell = {
        avatar_path = "/home/notoh/dev/assets/pfps/mahoyo/alice-cropped-1.png";
      };
      location = {
        auto_locate = false;
        address = "New York";
      };
      theme = {
        mode = "dark";
        source = "community";
        community_palette = "One Dark";
        pure_black_dark = false;
      };
      notification = {
        enable_daemon = true;
        monitors = [ "DP-1" ];
        position = "top_right";
        show_actions = true;
        show_app_name = true;
      };
      osd = {
        position = "top_right";
        monitors = [ "DP-1" ];
        scale = 1.1;
        kinds = {
          volume = false;
          lock_keys = false;
        };
      };
      dock = {
        enabled = false;
      };
      widget = {
        tray = {
          drawer = true;
        };
        workspaces = {
          hide_when_empty = false;
          show_labels = false;
        };
        active_window = {
          max_length = 200;
        };
        media = {
          hide_when_idle = false;
          max_length = 300;
          title_scroll = "always";
          hide_album_art = false;
          art_size = 24;
          rotate_album_art = true;
        };
        clock = {
          format = "{:%H:%M}";
          vertical_format = "{:%H\n%M}";
        };
        control-center = {
          custom_image = "/home/notoh/Pictures/icons/nixos.png";
        };
      };

    };
  };
}
