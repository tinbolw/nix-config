{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      zoxide init fish | source
    '';
  };
}
