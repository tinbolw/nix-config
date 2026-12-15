{ lib, ... }:
{
  wayland.windowManager.niri = {
    enable = true;
    enableDefaultConfig = false;

    settings = {
      input = {
        keyboard = {
          xkb = { };
          numlock = lib.mkDefault { };
        };

        touchpad = {
          natural-scroll = lib.mkDefault { };
          dwt = lib.mkDefault { };
          scroll-factor._props = {
            horizontal = lib.mkDefault 0.3;
            vertical = lib.mkDefault 0.1;
          };
        };

        mouse = {
          accel-profile = lib.mkDefault "flat";
        };
        trackpoint = lib.mkDefault { };
        focus-follows-mouse._props = {
          max-scroll-amount = lib.mkDefault "95%";
        };
      };

      layout = {
        background-color = lib.mkDefault "transparent";
        gaps = lib.mkDefault 8;
        center-focused-column = lib.mkDefault "never";

        preset-column-widths._children = lib.mkDefault [
          { proportion = 0.33333; }
          { proportion = 0.5; }
          { proportion = 0.66667; }
        ];

        default-column-width.proportion = lib.mkDefault 0.5;

        focus-ring = {
          width = lib.mkDefault 4;
          active-color = lib.mkDefault "#7fc8ff";
          inactive-color = lib.mkDefault "#505050";
        };

        border = {
          off = lib.mkDefault { };
          width = lib.mkDefault 4;
          active-color = lib.mkDefault "#ffc87f";
          inactive-color = lib.mkDefault "#505050";
          urgent-color = lib.mkDefault "#9b0000";
        };

        shadow = {
          softness = lib.mkDefault 30;
          spread = lib.mkDefault 5;
          offset._props = {
            x = lib.mkDefault 0;
            y = lib.mkDefault 5;
          };
          color = lib.mkDefault "#0007";
        };

        struts = { };
      };

      _children = lib.mkDefault [
        {
          spawn-at-startup._args = [ "waybar" ];
        }
      ];

      hotkey-overlay = { };

      screenshot-path = lib.mkDefault "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

      animations = { };

      window-rule._children = lib.mkDefault [
        {
          match._props.app-id = "^org\\.wezfurlong\\.wezterm$";
          default-column-width = { };
        }
        {
          match._props = {
            app-id = "firefox$";
            title = "^Picture-in-Picture$";
          };
          open-floating = true;
        }
      ];

      binds = {
        "Mod+Shift+Slash".show-hotkey-overlay = lib.mkDefault { };

        "Mod+T" = lib.mkDefault {
          _props.hotkey-overlay-title = "Open a Terminal: alacritty";
          spawn = [ "alacritty" ];
        };
        "Mod+D" = lib.mkDefault {
          _props.hotkey-overlay-title = "Run an Application: fuzzel";
          spawn = [ "fuzzel" ];
        };
        "Super+Alt+L" = lib.mkDefault {
          _props.hotkey-overlay-title = "Lock the Screen: swaylock";
          spawn = [ "swaylock" ];
        };

        "Super+Alt+S" = lib.mkDefault {
          _props = {
            allow-when-locked = true;
            hotkey-overlay-title = null;
          };
          spawn-sh = "pkill orca || exec orca";
        };

        "XF86AudioRaiseVolume" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
        };
        "XF86AudioLowerVolume" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
        };
        "XF86AudioMute" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        };
        "XF86AudioMicMute" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        };

        "XF86AudioPlay" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "playerctl play-pause";
        };
        "XF86AudioStop" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "playerctl stop";
        };
        "XF86AudioPrev" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "playerctl previous";
        };
        "XF86AudioNext" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "playerctl next";
        };

        "XF86MonBrightnessUp" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn = [
            "brightnessctl"
            "--class=backlight"
            "set"
            "+10%"
          ];
        };
        "XF86MonBrightnessDown" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn = [
            "brightnessctl"
            "--class=backlight"
            "set"
            "10%-"
          ];
        };

        "Mod+O" = lib.mkDefault {
          _props.repeat = false;
          toggle-overview = { };
        };

        "Mod+Q" = lib.mkDefault {
          _props.repeat = false;
          close-window = { };
        };

        "Mod+Left".focus-column-left = lib.mkDefault { };
        "Mod+Down".focus-window-down = lib.mkDefault { };
        "Mod+Up".focus-window-up = lib.mkDefault { };
        "Mod+Right".focus-column-right = lib.mkDefault { };
        "Mod+H".focus-column-left = lib.mkDefault { };
        "Mod+J".focus-window-down = lib.mkDefault { };
        "Mod+K".focus-window-up = lib.mkDefault { };
        "Mod+L".focus-column-right = lib.mkDefault { };

        "Mod+Ctrl+Left".move-column-left = lib.mkDefault { };
        "Mod+Ctrl+Down".move-window-down = lib.mkDefault { };
        "Mod+Ctrl+Up".move-window-up = lib.mkDefault { };
        "Mod+Ctrl+Right".move-column-right = lib.mkDefault { };
        "Mod+Ctrl+H".move-column-left = lib.mkDefault { };
        "Mod+Ctrl+J".move-window-down = lib.mkDefault { };
        "Mod+Ctrl+K".move-window-up = lib.mkDefault { };
        "Mod+Ctrl+L".move-column-right = lib.mkDefault { };

        "Mod+Home".focus-column-first = lib.mkDefault { };
        "Mod+End".focus-column-last = lib.mkDefault { };
        "Mod+Ctrl+Home".move-column-to-first = lib.mkDefault { };
        "Mod+Ctrl+End".move-column-to-last = lib.mkDefault { };

        "Mod+Shift+Left".focus-monitor-left = lib.mkDefault { };
        "Mod+Shift+Down".focus-monitor-down = lib.mkDefault { };
        "Mod+Shift+Up".focus-monitor-up = lib.mkDefault { };
        "Mod+Shift+Right".focus-monitor-right = lib.mkDefault { };
        "Mod+Shift+H".focus-monitor-left = lib.mkDefault { };
        "Mod+Shift+J".focus-monitor-down = lib.mkDefault { };
        "Mod+Shift+K".focus-monitor-up = lib.mkDefault { };
        "Mod+Shift+L".focus-monitor-right = lib.mkDefault { };

        "Mod+Shift+Ctrl+Left".move-column-to-monitor-left = lib.mkDefault { };
        "Mod+Shift+Ctrl+Down".move-column-to-monitor-down = lib.mkDefault { };
        "Mod+Shift+Ctrl+Up".move-column-to-monitor-up = lib.mkDefault { };
        "Mod+Shift+Ctrl+Right".move-column-to-monitor-right = lib.mkDefault { };
        "Mod+Shift+Ctrl+H".move-column-to-monitor-left = lib.mkDefault { };
        "Mod+Shift+Ctrl+J".move-column-to-monitor-down = lib.mkDefault { };
        "Mod+Shift+Ctrl+K".move-column-to-monitor-up = lib.mkDefault { };
        "Mod+Shift+Ctrl+L".move-column-to-monitor-right = lib.mkDefault { };

        "Mod+Page_Down".focus-workspace-down = lib.mkDefault { };
        "Mod+Page_Up".focus-workspace-up = lib.mkDefault { };
        "Mod+U".focus-workspace-down = lib.mkDefault { };
        "Mod+I".focus-workspace-up = lib.mkDefault { };
        "Mod+Ctrl+Page_Down".move-column-to-workspace-down = lib.mkDefault { };
        "Mod+Ctrl+Page_Up".move-column-to-workspace-up = lib.mkDefault { };
        "Mod+Ctrl+U".move-column-to-workspace-down = lib.mkDefault { };
        "Mod+Ctrl+I".move-column-to-workspace-up = lib.mkDefault { };

        "Mod+Shift+Page_Down".move-workspace-down = lib.mkDefault { };
        "Mod+Shift+Page_Up".move-workspace-up = lib.mkDefault { };
        "Mod+Shift+U".move-workspace-down = lib.mkDefault { };
        "Mod+Shift+I".move-workspace-up = lib.mkDefault { };

        "Mod+WheelScrollDown" = lib.mkDefault {
          _props.cooldown-ms = 150;
          focus-workspace-down = { };
        };
        "Mod+WheelScrollUp" = lib.mkDefault {
          _props.cooldown-ms = 150;
          focus-workspace-up = { };
        };
        "Mod+Ctrl+WheelScrollDown" = lib.mkDefault {
          _props.cooldown-ms = 150;
          move-column-to-workspace-down = { };
        };
        "Mod+Ctrl+WheelScrollUp" = lib.mkDefault {
          _props.cooldown-ms = 150;
          move-column-to-workspace-up = { };
        };

        "Mod+WheelScrollRight".focus-column-right = lib.mkDefault { };
        "Mod+WheelScrollLeft".focus-column-left = lib.mkDefault { };
        "Mod+Ctrl+WheelScrollRight".move-column-right = lib.mkDefault { };
        "Mod+Ctrl+WheelScrollLeft".move-column-left = lib.mkDefault { };

        "Mod+Shift+WheelScrollDown".focus-column-right = lib.mkDefault { };
        "Mod+Shift+WheelScrollUp".focus-column-left = lib.mkDefault { };
        "Mod+Ctrl+Shift+WheelScrollDown".move-column-right = lib.mkDefault { };
        "Mod+Ctrl+Shift+WheelScrollUp".move-column-left = lib.mkDefault { };

        "Mod+1".focus-workspace = lib.mkDefault 1;
        "Mod+2".focus-workspace = lib.mkDefault 2;
        "Mod+3".focus-workspace = lib.mkDefault 3;
        "Mod+4".focus-workspace = lib.mkDefault 4;
        "Mod+5".focus-workspace = lib.mkDefault 5;
        "Mod+6".focus-workspace = lib.mkDefault 6;
        "Mod+7".focus-workspace = lib.mkDefault 7;
        "Mod+8".focus-workspace = lib.mkDefault 8;
        "Mod+9".focus-workspace = lib.mkDefault 9;
        "Mod+Ctrl+1".move-column-to-workspace = lib.mkDefault 1;
        "Mod+Ctrl+2".move-column-to-workspace = lib.mkDefault 2;
        "Mod+Ctrl+3".move-column-to-workspace = lib.mkDefault 3;
        "Mod+Ctrl+4".move-column-to-workspace = lib.mkDefault 4;
        "Mod+Ctrl+5".move-column-to-workspace = lib.mkDefault 5;
        "Mod+Ctrl+6".move-column-to-workspace = lib.mkDefault 6;
        "Mod+Ctrl+7".move-column-to-workspace = lib.mkDefault 7;
        "Mod+Ctrl+8".move-column-to-workspace = lib.mkDefault 8;
        "Mod+Ctrl+9".move-column-to-workspace = lib.mkDefault 9;

        "Mod+BracketLeft".consume-or-expel-window-left = lib.mkDefault { };
        "Mod+BracketRight".consume-or-expel-window-right = lib.mkDefault { };

        "Mod+Comma".consume-window-into-column = lib.mkDefault { };
        "Mod+Period".expel-window-from-column = lib.mkDefault { };

        "Mod+R".switch-preset-column-width = lib.mkDefault { };
        "Mod+Shift+R".switch-preset-column-width-back = lib.mkDefault { };

        "Mod+Ctrl+Shift+R".switch-preset-window-height = lib.mkDefault { };
        "Mod+Ctrl+R".reset-window-height = lib.mkDefault { };

        "Mod+F".maximize-column = lib.mkDefault { };
        "Mod+Shift+F".fullscreen-window = lib.mkDefault { };

        "Mod+M".maximize-window-to-edges = lib.mkDefault { };

        "Mod+Ctrl+F".expand-column-to-available-width = lib.mkDefault { };

        "Mod+C".center-column = lib.mkDefault { };

        "Mod+Ctrl+C".center-visible-columns = lib.mkDefault { };

        "Mod+Minus".set-column-width = lib.mkDefault "-10%";
        "Mod+Equal".set-column-width = lib.mkDefault "+10%";

        "Mod+Shift+Minus".set-window-height = lib.mkDefault "-10%";
        "Mod+Shift+Equal".set-window-height = lib.mkDefault "+10%";

        "Mod+V".toggle-window-floating = lib.mkDefault { };
        "Mod+Shift+V".switch-focus-between-floating-and-tiling = lib.mkDefault { };

        "Mod+W".toggle-column-tabbed-display = lib.mkDefault { };

        "Print".screenshot = lib.mkDefault { };
        "Ctrl+Print".screenshot-screen = lib.mkDefault { };
        "Alt+Print".screenshot-window = lib.mkDefault { };

        "Mod+Escape" = lib.mkDefault {
          _props.allow-inhibiting = false;
          toggle-keyboard-shortcuts-inhibit = { };
        };

        "Mod+Shift+E".quit = lib.mkDefault { };
        "Ctrl+Alt+Delete".quit = lib.mkDefault { };

        "Mod+Shift+P".power-off-monitors = lib.mkDefault { };
      };
    };
  };
}
