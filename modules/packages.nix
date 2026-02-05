{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    gh
    curl
    wget
    htop
    tmux
    neovim
    lazygit
  ];
}
