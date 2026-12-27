{ pkgs, ... }:
{
  home.packages = with pkgs; [
    vim
    eza
    ripgrep
    fd
    fzf
    bat
    jq
    btop
  ];
}
