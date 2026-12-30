{
  pkgs,
  ...
}:

{
  home.packages = with pkgs; [
    nixd
  ];
  programs.vscode = {
    enable = true;
    profiles.default = {
      extensions = with pkgs.nix-vscode-extensions.vscode-marketplace; [
        vscodevim.vim
        jnoortheen.nix-ide
        openai.chatgpt
        icrawl.discord-vscode
        ms-vscode-remote.remote-containers
      ];
      userSettings = {
        "dev.containers.dockerComposePath" = "podman";
        "dev.containers.dockerSocketPath" = "/run/user/1000/podman/podman.sock";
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
              "command" = [ "nixfmt" ];
            };
          };
        };
      };
    };
  };
}
