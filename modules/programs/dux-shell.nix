{ pkgs-unstable, ... }:

{
  programs.dux-shell = {
    enable = true;
    package = pkgs-unstable.dux-shell;
  };
}
