{
  description = "NixOS WSL config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";

    nixos-wsl.url = "github:nix-community/NixOS-WSL/release-25.05";
    nixos-wsl.inputs.nixpkgs.follows = "nixpkgs";

    home-manager = {
      url = "github:nix-community/home-manager/release-25.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, nixos-wsl, home-manager, ... }:
    {
      nixosConfigurations.nixos =
        nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";

          modules = [
            nixos-wsl.nixosModules.default
            home-manager.nixosModules.home-manager
            ./configuration.nix
          ];
        };
    };
}
