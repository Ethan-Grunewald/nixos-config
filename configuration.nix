{ config, pkgs, ... }:

{
  imports = [
    ./modules/base.nix
    ./modules/packages.nix
    ./modules/users.nix
  ];

  wsl.enable = true;
  wsl.defaultUser = "nixos";

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    users.nixos = import ./home.nix;
  };

  nixpkgs.config.allowUnfree = true;

  system.stateVersion = "25.05";
}
