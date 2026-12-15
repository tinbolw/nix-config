{ config, inputs, pkgs, ... }:

{
  imports = [
    ./programs.nix
    ./systemPackages.nix
    ./skwd-wall.nix
  ];
}
