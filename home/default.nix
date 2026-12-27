{
  imports = [
    ./packages.nix
    ./dotfiles.nix
    ./programs/git.nix
    ./programs/zsh.nix
    ./programs/starship.nix
    ./programs/direnv.nix
    ./programs/python.nix
  ];
  programs.home-manager.enable = true;
}
