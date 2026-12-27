{
  imports = [
    ./development.nix
    ./productivity.nix
    ./ai.nix
    ./applications.nix
    ./mas.nix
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
