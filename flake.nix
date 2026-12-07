{
  description = "My nix configuration";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, home-manager, nix-darwin, ... }:
    let
      system = "aarch64-darwin";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      homeConfigurations."suzukishinnosuke" = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        modules = [ ./.config/nix/home-manager/home.nix ];
      };

      # Macの名前（scutil --get LocalHostName）と合わせる
      darwinConfigurations."MacBook-Pro-3" = nix-darwin.lib.darwinSystem {
        modules = [ ./.config/nix/nix-darwin/default.nix ];
      };
    };
}