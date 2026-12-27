# 由 make doctor 在新的交互式 Zsh 中执行。
function check_airm4_environment() {
  local tool fail=0
  for tool in nix brew home-manager git vim eza uv rg fd fzf bat jq btop \
    starship direnv zoxide conda xelatex latexmk cmake ninja pkg-config; do
    if ! whence -w "$tool"; then fail=1; fi
  done
  if [[ $(whence -w cd) != 'cd: builtin' ]] || ! whence -w z zi; then
    print -u2 '请检查 zoxide 的 Zsh 集成和原生 cd'
    fail=1
  fi
  if [[ -z ${ZSH:-} ]] || ! alias gst >/dev/null 2>&1; then
    print -u2 'Oh My Zsh 或 git 插件未加载'
    fail=1
  fi
  for tool in user.name user.email; do
    if ! git config --global --includes --get "$tool" >/dev/null; then
      print -u2 "Git 缺少 $tool"
      fail=1
    fi
  done
  /usr/bin/osascript -l JavaScript -e '
    ObjC.import("AppKit")
    const families = ObjC.deepUnwrap($.NSFontManager.sharedFontManager.availableFontFamilies)
    for (const name of ["Maple Mono NF CN", "LXGW WenKai"]) {
      if (!families.includes(name)) throw Error("找不到字体 " + name)
    }
    "macOS 字体检查通过"
  ' || fail=1
  return $fail
}
check_airm4_environment
