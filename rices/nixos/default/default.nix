{
  config,
  inputs,
  pkgs,
  ...
}:

{
  imports = [
    ./programs
    ./services
    ./systemPackages.nix
  ];
}
