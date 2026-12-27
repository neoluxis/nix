pkgs:
let
  cpp = pkgs.mkShell {
    packages = with pkgs; [
      cmake
      ninja
      pkg-config
    ];
  };
in
{
  inherit cpp;
  default = cpp;
  tex = import ./tex.nix pkgs;
}
