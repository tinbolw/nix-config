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
      extensions = with pkgs.nix-vscode-extensions.vscode-marketplace; [
        vscodevim.vim
        jnoortheen.nix-ide
        openai.chatgpt
        icrawl.discord-vscode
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
