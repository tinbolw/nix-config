{
  imports = [
    ../../programs/fish.nix
    ../../programs/vim.nix
  ];

  programs.ssh.startAgent = true;
}
