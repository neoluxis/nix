{
  imports = [
    ./nix.nix
    ./packages.nix
    ../packages/darwin/module.nix
    ./fonts.nix
    ./defaults.nix
    ./homebrew
  ];
  programs.zsh.enable = true;
  environment.systemPath = [ "/Library/TeX/texbin" ];
}
