{ pkgs, ... }:
{
  fonts.packages = import ../shared/fonts.nix pkgs;
}
