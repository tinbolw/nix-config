{
  wayland.windowManager.niri.settings._children = [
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
  ];
}
