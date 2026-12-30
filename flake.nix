{
  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixos-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    skwd-wall.url = "github:liixini/skwd-wall/nix";
    hermes-light = {
      url = "github:tinbolw/hermes-desktop-light";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-vscode-extensions.url = "github:nix-community/nix-vscode-extensions";
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs =
    {
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      nixos-wsl,
      ...
    }@inputs:
    let
      system = "x86_64-linux";
      packageArgs = {
        inherit system;
        config.allowUnfree = true;
      };
      pkgs = import nixpkgs (
        packageArgs
        // {
          overlays = [ inputs.nix-vscode-extensions.overlays.default ];
        }
      );
      specialArgs = {
        inherit inputs;
        pkgs-unstable = import nixpkgs-unstable packageArgs;
      };

      desktopModules = [
        ./modules/nixos/graphical
        ./rices/nixos/simple
      ];
      hostModules = {
        nixos-vm = desktopModules;
        play = desktopModules;
        tinbolw-PC = desktopModules;
        finux = [
          nixos-wsl.nixosModules.default
          ./modules/nixos/non-graphical
        ];
      };

      mkSystem =
        host: extraModules:
        nixpkgs.lib.nixosSystem {
          inherit system specialArgs;
          modules = [
            ./hosts/nixos/${host}/configuration.nix
            ./modules/nixos/shared
          ]
          ++ extraModules;
        };

      mkHome =
        host:
        home-manager.lib.homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = specialArgs;
          modules = [ ./home-manager/${host}.nix ];
        };
    in
    {
      formatter.${system} = nixpkgs.legacyPackages.${system}.nixfmt-tree;
      nixosConfigurations = builtins.mapAttrs mkSystem hostModules;
      homeConfigurations = nixpkgs.lib.mapAttrs' (host: _: {
        name = "tinbolw@${host}";
        value = mkHome host;
      }) hostModules;
    };
}
