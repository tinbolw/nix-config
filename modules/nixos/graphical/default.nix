{
  lib,
  config,
  pkgs,
  ...
}:

{
  imports = lib.filter (path: lib.hasSuffix ".nix" (toString path) && path != ./default.nix) (
    lib.filesystem.listFilesRecursive ./.
  );

  # Trash for Nautilus
  services.gvfs.enable = true;
  # Automount external drives for Nautilus
  services.udisks2.enable = true;
}
