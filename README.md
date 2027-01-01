# nix-config

## Repository Layout

```text
.
├── home-manager             Host-specific Home Manager configs
├── hosts                    Host-specific NixOS configs
├── modules                  Reusable config blocks
│   ├── home-manager         User configuration
│   │   ├── graphical        Graphical sessions
│   │   ├── non-graphical    Non-graphical sessions
│   │   ├── programs         
│   │   └── shared           
│   └── nixos                System configuration
│       ├── graphical        Graphical hosts
│       ├── non-graphical    Non-graphical hosts
│       ├── programs         
│       ├── services         
│       └── shared           
└── rices                    Rice-specific configs
```
