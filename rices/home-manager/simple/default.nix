{ lib, ... }:
{
  imports =
    lib.filter (path: lib.hasSuffix ".nix" (toString path) && path != ./default.nix) (
      lib.filesystem.listFilesRecursive ./.
    )
    ++ [ ../../../modules/programs/niri/home-manager.nix ];
}
