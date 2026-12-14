{
  description = "rainyzen's flake";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # No nixpkgs follows on the hypr inputs: keeps hyprland.cachix.org hits.
    hyprnix.url = "github:hyprwm/hyprnix";
    # Not in hyprnix yet (hyprwm/hyprnix#13); move to hyprnix.packages once it lands.
    hyprscreenshot.url = "github:hyprwm/hyprscreenshot";
    llm-agents = {
      url = "github:numtide/llm-agents.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # No nixpkgs follows: its overlays.pinned builds against the flake's own nixpkgs anyway.
    cachyos.url = "github:xddxdd/nix-cachyos-kernel";
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.home-manager.follows = "home-manager";
    };
  };

  outputs = {nixpkgs, ...} @ inputs: let
    inherit (nixpkgs) lib;

    systems = ["x86_64-linux"];
    forAllSystems = fn: lib.genAttrs systems (system: fn nixpkgs.legacyPackages.${system});

    zen = {
      hostName = "zen";
      username = "wyattgill";
      fullName = "Wyatt Gill";
      email = "wyattgill01@outlook.com";
    };
  in {
    formatter = forAllSystems (pkgs: pkgs.alejandra);

    devShells = forAllSystems (pkgs: {
      default = pkgs.mkShellNoCC {
        packages = [
          pkgs.nixd
          pkgs.statix
          pkgs.deadnix
        ];
      };
    });

    nixosConfigurations.${zen.hostName} = lib.nixosSystem {
      specialArgs = zen // {inherit inputs;};
      modules = [
        ./hosts/zen/default.nix
      ];
    };
  };
}
