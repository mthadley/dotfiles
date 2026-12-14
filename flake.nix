{
  description = "mthadley's dotfiles";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/release-26.11";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zimilar-zort = {
      url = "github:mthadley/zimilar-zort";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    llm-agents.url = "github:numtide/llm-agents.nix";

    # `tuicr` is fairly new updated more often, hence the flake input.
    # To update, bump the tag here and run `nix flake update tuicr`.
    tuicr = {
      url = "github:agavra/tuicr/v0.31.0";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      flake-utils,
      zimilar-zort,
      llm-agents,
      tuicr,
      ...
    }:
    {
      packages = flake-utils.lib.eachDefaultSystemMap (
        system:
        let
          mkHomeConfig = { username, name }: {
            ${name} = home-manager.lib.homeManagerConfiguration rec {
              pkgs = nixpkgs.legacyPackages.${system};

              extraSpecialArgs = {
                llmPkgs = llm-agents.packages.${system};
              };

              modules = [
                ./home.nix
                {
                  home = {
                    inherit username;

                    homeDirectory =
                      if pkgs.stdenv.hostPlatform.isDarwin then "/Users/${username}" else "/home/${username}";

                    sessionVariables = {
                      HOME_MANAGER_CONFIG = name;
                    };

                    # Update the state version as needed.
                    # See the changelog here:
                    # https://nix-community.github.io/home-manager/release-notes.html#sec-release-21.05
                    stateVersion = "23.11";
                  };

                  nixpkgs.overlays = [
                    zimilar-zort.overlays.${system}.default
                    tuicr.overlays.default
                  ];
                }
              ];
            };
          };
        in
        {
          homeConfigurations =
            mkHomeConfig {
              name = "mthadley-paper";
              username = "mthadley";
            }
            // mkHomeConfig {
              name = "mthadley-home";
              username = "mthadley";
            };
        }
      );
    };
}
