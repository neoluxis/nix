{ pkgs, ... }:
{
  home.packages = with pkgs; [
    vim
    neovim
    eza # ls 替代
    ripgrep
    fd
    fzf
    bat
    jq

    # 系统监视
    btop
    htop

    rustup

    # 终端复用器 x2
    tmux
    zellij
  ];
}
