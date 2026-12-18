{
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:

{
  home.packages =
    (with pkgs; [
      pkgs.bitwarden-desktop
    ])
    ++ (with pkgs-unstable; [
    ])
    ++ (with inputs; [ hermes-light.packages.${pkgs.stdenv.hostPlatform.system}.default ]);
}
