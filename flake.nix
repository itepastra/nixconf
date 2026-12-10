{
  description = "Nixos config flake";

  inputs = {
    # transient inputs
    advisory-db = {
      url = "github:rustsec/advisory-db";
      flake = false;
    };

    crane = {
      url = "github:ipetkov/crane";
    };

    fenix = {
      url = "github:nix-community/fenix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.rust-analyzer-src.follows = "";
    };

    flake-compat = {
      url = "github:edolstra/flake-compat";
      flake = false;
    };

    flake-parts = {
      url = "github:hercules-ci/flake-parts";
    };

    flake-utils = {
      url = "github:numtide/flake-utils";
      inputs = {
        systems.follows = "systems";
      };
    };

    systems = {
      url = "github:nix-systems/default";
    };

    # main inputs
    nixpkgs.url = "github:nixos/nixpkgs/master";

    nixvim = {
      url = "github:nix-community/nixvim";
      inputs = {
        flake-parts.follows = "flake-parts";
        systems.follows = "systems";
        nixpkgs.follows = "nixpkgs";
      };
    };

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # for secret management
    agenix = {
      url = "github:ryantm/agenix";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };
    # Wallpaper
    automapaper = {
      url = "git+https://git.geenit.nl/noa/automapaper-ng.git";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        crane.follows = "crane";
        flake-utils.follows = "flake-utils";
        advisory-db.follows = "advisory-db";
      };
    };
    # declarative disk partitioning
    disko = {
      url = "github:nix-community/disko";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };
    # discord bot for libqalculate
    disqalculate = {
      url = "github:itepastra/disqalculate";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        fenix.follows = "fenix";
        advisory-db.follows = "advisory-db";
        crane.follows = "crane";
        flake-utils.follows = "flake-utils";
      };
    };

    shuttlefish = {
      url = "git+https://git.geenit.nl/noa/shuttlefish";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        fenix.follows = "fenix";
        advisory-db.follows = "advisory-db";
        crane.follows = "crane";
        flake-utils.follows = "flake-utils";
      };
    };

    # nix binary cache
    attic = {
      url = "github:zhaofengli/attic";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        crane.follows = "crane";
        flake-compat.follows = "flake-compat";
      };
    };

    # various hardware configurations
    hardware.url = "github:NixOS/nixos-hardware/master";

    # packages grimmory
    tixpkgs = {
      url = "github:74k1/tixpkgs";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    # authentik
    authentik = {
      url = "github:nix-community/authentik-nix";
      inputs = {
        systems.follows = "systems";
        flake-utils.follows = "flake-utils";
        flake-parts.follows = "flake-parts";
        flake-compat.follows = "flake-compat";
        nixpkgs.follows = "nixpkgs";
      };
    };

    # pixelflut stress test tool
    tsunami = {
      url = "git+https://git.geenit.nl/noa/tsunami.git";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        advisory-db.follows = "advisory-db";
        crane.follows = "crane";
        fenix.follows = "fenix";
        flake-utils.follows = "flake-utils";
      };
    };
    # pixelflut server
    flurry = {
      url = "git+https://git.geenit.nl/noa/flurry.git";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        advisory-db.follows = "advisory-db";
        crane.follows = "crane";
        fenix.follows = "fenix";
        tsunami.follows = "tsunami";
      };
    };
    # alternative nix implementation
    lix = {
      url = "https://git.lix.systems/lix-project/lix/archive/main.tar.gz";
      flake = false;
    };

    lix-module = {
      url = "https://git.lix.systems/lix-project/nixos-module/archive/main.tar.gz";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.lix.follows = "lix";
      inputs.flake-utils.follows = "flake-utils";
    };

    # declarative vencord client
    nixcord = {
      url = "github:FlameFlag/nixcord";
      inputs = {
        nixpkgs.follows = "nixpkgs";
        home-manager.follows = "home-manager";
      };
    };
    prettier-plugins = {
      url = "github:nix-utilities/prettier-with-plugins";
      flake = false;
    };
    # for styling apps etc in a consistent theme
    stylix = {
      url = "github:nix-community/stylix";
      inputs = {
        systems.follows = "systems";
        nixpkgs.follows = "nixpkgs";
        flake-parts.follows = "flake-parts";
        nur.inputs.flake-parts.follows = "flake-parts";
      };
    };
    # Compositor
    niri = {
      url = "github:niri-wm/niri";
      inputs = {
        nixpkgs.follows = "nixpkgs";
      };
    };

    pepoapkgs = {
      url = "github:itepastra/pepoapkgs";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };

    # Why do I want the fucky daw? because why tf not
    septabee = {
      url = "github:ap6661/septabee-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    slowtube = {
      url = "git+https://git.geenit.nl/noa/SlowTube";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    {
      self,
      nixpkgs,
      ...
    }@inputs:
    let
      allSystems = [
        "x86_64-linux"
        "aarch64-linux"
        "x86_64-darwin"
        "aarch64-darwin"
      ];

      forAllSystems =
        f:
        nixpkgs.lib.genAttrs allSystems (
          system:
          f {
            inherit system;
            pkgs = import nixpkgs { inherit system; };
          }
        );

      packageNames =
        let
          entries = builtins.readDir ./.;
        in
        builtins.filter (name: entries.${name} == "directory") (builtins.attrNames entries);

    in
    {
      nixosConfigurations =
        let
          commonModules = with inputs; [
            home-manager.nixosModules.default
            stylix.nixosModules.stylix
            agenix.nixosModules.default
            disko.nixosModules.disko
            nixvim.nixosModules.nixvim
            lix-module.nixosModules.default
          ];
        in
        {
          xiOS = nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs;
            };
            modules = [
              inputs.hardware.nixosModules.apple-macbook-air-5
              inputs.disko.nixosModules.disko
              ./hosts/xios/configuration.nix
            ];
          };
          leafsheep = nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs;
            };
            modules = [
              ./hosts/leafsheep/configuration.nix
            ]
            ++ commonModules;
          };
          cuttlefish = nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs;
            };
            modules = [
              ./hosts/cuttlefish/configuration.nix
            ]
            ++ commonModules;
          };
          vaqita = nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs;
            };
            modules = [
              inputs.hardware.nixosModules.framework-amd-ai-300-series
              ./hosts/vaqita/configuration.nix
            ]
            ++ commonModules;
          };
          boxfish = nixpkgs.lib.nixosSystem {
            specialArgs = {
              inherit inputs;
            };
            modules = [
              ./hosts/boxfish/configuration.nix
            ]
            ++ commonModules;
          };
        };
      packages = import ./packages { inherit nixpkgs inputs self; };

      nixosModules = import ./modules { inherit (nixpkgs) lib; };

      homeManagerModules = import ./hm-modules { inherit (nixpkgs) lib; };

      formatter.x86_64-linux = inputs.nixpkgs.legacyPackages.x86_64-linux.nixfmt-tree;

      overlays = import ./overlays { };
    };
}
