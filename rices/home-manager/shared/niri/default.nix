{ lib, ... }:
{
  imports = [
    ./binds.nix
    ./layer-rules.nix
    ./window-rules.nix
  ];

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

      hotkey-overlay = {
        skip-at-startup = lib.mkDefault { };
      };

      prefer-no-csd = lib.mkDefault { };

      screenshot-path = lib.mkDefault "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png";

      animations = { };

      blur = {
        passes = lib.mkDefault 4;
        offset = lib.mkDefault 1.0;
      };

      cursor = {
        xcursor-theme = lib.mkDefault "oguri-cap-multi";
        xcursor-size = lib.mkDefault 24;
      };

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
    };
  };
}
