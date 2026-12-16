{ config, pkgs, ... }:

{
  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
  environment.systemPackages = with pkgs; [
    git
    nixfmt
    nixd
    tmux
    ((vim { }).customize {
      name = "vim";
      vimrcConfig.customRC = ''
                set number relativenumber
                set tabstop=2
        set shiftwidth=2
        set softtabstop=2
        set autoindent
        set smartindent
        set expandtab
      '';
    })
  ];
}
