{ lib, ... }:
{
  wayland.windowManager.niri = {
    settings = {
      binds = {
        "Mod+Shift+Slash".show-hotkey-overlay = lib.mkDefault { };

        "Mod+Return" = lib.mkDefault {
          _props.hotkey-overlay-title = "Open a Terminal: foot";
          spawn = [ "foot" ];
        };

        "XF86AudioRaiseVolume" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
        };
        "XF86AudioLowerVolume" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-";
        };
        "Page_Up" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0";
        };
        "Page_Down" = lib.mkDefault {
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
          spawn-sh = "brightnessctl --class=backlight set +10%";
        };
        "XF86MonBrightnessDown" = lib.mkDefault {
          _props.allow-when-locked = true;
          spawn-sh = "brightnessctl --class=backlight set 10%-";
        };

        "F9" = lib.mkDefault {
          spawn-sh = "dms ipc call notepad toggle";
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
        "Mod+Down".focus-window-or-workspace-down = lib.mkDefault { };
        "Mod+Up".focus-window-or-workspace-up = lib.mkDefault { };
        "Mod+Right".focus-column-right = lib.mkDefault { };
        "Mod+H".focus-column-left = lib.mkDefault { };
        "Mod+J".focus-window-or-workspace-down = lib.mkDefault { };
        "Mod+K".focus-window-or-workspace-up = lib.mkDefault { };
        "Mod+L".focus-column-right = lib.mkDefault { };

        "Mod+Shift+Left".move-column-left = lib.mkDefault { };
        "Mod+Shift+Down".move-window-down-or-to-workspace-down = lib.mkDefault { };
        "Mod+Shift+Up".move-window-up-or-to-workspace-up = lib.mkDefault { };
        "Mod+Shift+Right".move-column-right = lib.mkDefault { };
        "Mod+Shift+H".move-column-left = lib.mkDefault { };
        "Mod+Shift+J".move-window-down-or-to-workspace-down = lib.mkDefault { };
        "Mod+Shift+K".move-window-up-or-to-workspace-up = lib.mkDefault { };
        "Mod+Shift+L".move-column-right = lib.mkDefault { };

        "Mod+Home".focus-column-first = lib.mkDefault { };
        "Mod+End".focus-column-last = lib.mkDefault { };
        "Mod+Ctrl+Home".move-column-to-first = lib.mkDefault { };
        "Mod+Ctrl+End".move-column-to-last = lib.mkDefault { };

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
        "Mod+Ctrl+R".reset-window-height = lib.mkDefault { };
        "Mod+F".maximize-column = lib.mkDefault { };
        "Mod+Shift+F".maximize-window-to-edges = lib.mkDefault { };
        "Alt+Shift+F".fullscreen-window = lib.mkDefault { };

        "Mod+Ctrl+F".expand-column-to-available-width = lib.mkDefault { };

        "Mod+C".center-column = lib.mkDefault { };

        "Mod+Ctrl+C".center-visible-columns = lib.mkDefault { };

        "Mod+Minus".set-column-width = lib.mkDefault "-10%";
        "Mod+Equal".set-column-width = lib.mkDefault "+10%";

        "Mod+Shift+Minus".set-window-height = lib.mkDefault "-10%";
        "Mod+Shift+Equal".set-window-height = lib.mkDefault "+10%";

        "Mod+V".toggle-window-floating = lib.mkDefault { };

        "Mod+W".toggle-column-tabbed-display = lib.mkDefault { };

        "Print" = lib.mkDefault {
          spawn-sh = "dms screenshot";
        };
        "Ctrl+Print" = lib.mkDefault {
          spawn-sh = "dms screenshot full";
        };
        "Alt+Print" = lib.mkDefault {
          spawn-sh = "dms screenshot window";
        };

        "Mod+T" = lib.mkDefault {
          _props.hotkey-overlay-title = "Skwd-wall";
          spawn = [ "skwd-wall-v2" ];
        };

        "Mod+Escape" = lib.mkDefault {
          _props.allow-inhibiting = false;
          toggle-keyboard-shortcuts-inhibit = { };
        };

        "Mod+Shift+E".quit = lib.mkDefault { };
        "Ctrl+Alt+Delete".quit = lib.mkDefault { };

        "Mod+E" = lib.mkDefault {
          spawn = [ "nautilus" ];
        };

        "Ctrl+Shift+Escape" = lib.mkDefault {
          spawn-sh = "$TERMINAL btm -r 500";
        };

        "Mod+Slash" = lib.mkDefault {
          spawn-sh = "dms ipc call keybinds toggle niri";
        };
      };
    };
  };
}
