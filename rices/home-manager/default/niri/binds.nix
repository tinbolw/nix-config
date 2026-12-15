{
  wayland.windowManager.niri.settings.binds = {
    "F9" = {
      spawn-sh = "dms ipc call notepad toggle";
    };

    "Print" = {
      spawn-sh = "dms screenshot";
    };
    "Ctrl+Print" = {
      spawn-sh = "dms screenshot full";
    };
    "Alt+Print" = {
      spawn-sh = "dms screenshot window";
    };

    "Mod+T" = {
      _props.hotkey-overlay-title = "Skwd-wall";
      spawn = [ "skwd-wall-v2" ];
    };

    "Mod+Slash" = {
      spawn-sh = "dms ipc call keybinds toggle niri";
    };
  };
}
