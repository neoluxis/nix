{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    cmake
    ninja
    pkg-config
    nodejs
    hexo-cli
  ];
}
