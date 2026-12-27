{ pkgs, ... }:
{
  environment.systemPackages =
    with pkgs;
    [
      cmake
      ninja
      pkg-config
    ]
    ++ builtins.attrValues (import ../packages/darwin pkgs);
}
