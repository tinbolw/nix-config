{ lib, ... }:
{
  imports =
    lib.filter (path: lib.hasSuffix ".nix" (toString path) && path != ./default.nix) (
      lib.filesystem.listFilesRecursive ./.
    )
    ++ [ ../../../modules/home-manager/programs/niri.nix ];
}
