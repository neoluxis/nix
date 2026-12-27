{ username, ... }:
{
  imports = [
    ../../home
    ../../home/darwin.nix
  ];
  home.username = username;
  home.homeDirectory = "/Users/${username}";
  home.stateVersion = "26.11";
}
