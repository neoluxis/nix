pkgs:
# 复用本机 MacTeX，避免在开发环境中再安装一套 TeX Live。
pkgs.mkShellNoCC {
  shellHook = ''
    export PATH="/Library/TeX/texbin:$PATH"
    if ! command -v xelatex >/dev/null; then
      echo "请检查 MacTeX 是否已安装" >&2
    fi
  '';
}
