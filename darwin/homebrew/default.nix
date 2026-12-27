{
  imports = [
    ./development.nix
    ./productivity.nix
    ./ai.nix
    ./applications.nix
  ];
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = false;
      upgrade = false;
      cleanup = "none";
    };
  };
}
