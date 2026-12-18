{ lib, ... }:
{
  wayland.windowManager.niri.settings._children = lib.mkAfter [
    {
      layer-rule = {
        match._props.namespace = "^duxlabs:.*";
        background-effect = {
          xray = false;
        };
      };
    }
    {
      layer-rule = {
        match._props.namespace = "skwd-wall";
        background-effect = {
          blur = true;
          xray = false;
        };
      };
    }
  ];
}
