{
  wayland.windowManager.niri = {
    settings._children = [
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
          match._props.namespace = "vicinae";
          geometry-corner-radius = 16;
          background-effect = {
            blur = true;
            xray = false;
          };
        };
      }
      {
        layer-rule = {
          place-within-backdrop = true;
        };
      }
      {
        layer-rule = {
          _children = [
            { match._props.layer = "top"; }
            { match._props.layer = "overlay"; }
          ];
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
  };
}
