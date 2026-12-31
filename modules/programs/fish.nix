{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      if status is-interactive
        eval (keychain --eval --quiet)
      else if status is-login
        eval "$(keychain add --eval --noask)"
      end

      zoxide init fish | source
    '';
  };
}
