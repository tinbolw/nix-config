{ pkgs, ... }:

{
  environment.systemPackages = [
    (pkgs.vim.customize {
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
