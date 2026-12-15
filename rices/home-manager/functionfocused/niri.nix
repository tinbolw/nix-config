{ lib, ... }:
{
  imports = [
    ../shared/niri
  ];

  wayland.windowManager.niri = {
    settings = {
      _children = lib.mkAfter [
        {
          window-rule = {
            geometry-corner-radius = 0;
          };
        }
      ];
      layout = {
        gaps = 8;
      };
    };
  };
}
