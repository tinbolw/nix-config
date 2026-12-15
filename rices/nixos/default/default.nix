{ config, pkgs, ... }:

{
  imports = [
    ./programs.nix
    ./systemPackages.nix
  ];
}
