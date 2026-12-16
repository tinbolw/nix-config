{
  config,
  pkgs,
  pkgs-unstable,
  ...
}:

{
  programs.vscode = {
    enable = true;
    profiles.default = {
      extensions = with pkgs.vscode-extensions; [
        dracula-theme.theme-dracula
        vscodevim.vim
        yzhang.markdown-all-in-one
        jnoortheen.nix-ide
      ];
      userSettings = {
        "editor.smoothScrolling" = true;
        "editor.inertialScroll" = true;
        "editor.lineNumbers" = "relative";
        "editor.textMateWebAssembly" = true;
        "editor.experimentalGpuAcceleration" = "on";
        "nix.enableLanguageServer" = true;
        "nix.serverPath" = "nixd";
        "nix.serverSettings" = {
          "nixd" = {
            "formatting" = {
              "command" = [ "nixfmt" ]; # Must match the formatter in home.packages
            };
          };
        };
      };
    };
  };
}
