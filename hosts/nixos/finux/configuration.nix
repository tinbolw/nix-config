# Edit this configuration file to define what should be installed on
# your system. Help is available in the configuration.nix(5) man page, on
# https://search.nixos.org/options and in the NixOS manual (`nixos-help`).

# NixOS-WSL specific options are documented on the NixOS-WSL repository:
# https://github.com/nix-community/NixOS-WSL

{
  config,
  lib,
  pkgs,
  ...
}:

{
  networking.hostName = "finux";

  wsl.enable = true;
  wsl.defaultUser = "tinbolw";

  virtualisation = {
    containers.enable = true;
    podman = {
      enable = true;
      dockerCompat = true; # Optional: `docker` alias
      defaultNetwork.settings.dns_enabled = true; # Helps container-to-container DNS
    };
  };

  users.users.tinbolw = {
    autoSubUidGidRange = true;
  };

  environment.sessionVariables = {
    DONT_PROMPT_WSL_INSTALL = 1;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It's perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.11"; # Did you read the comment?
}
