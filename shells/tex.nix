pkgs:
pkgs.mkShellNoCC {
  shellHook = ''
    export PATH="/Library/TeX/texbin:$PATH"
    if ! command -v xelatex >/dev/null; then
      echo "请检查 MacTeX 是否已安装" >&2
    fi
  '';
}
