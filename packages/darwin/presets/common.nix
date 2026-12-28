{
  pkgs,
  pname,
  format,
  unpacker,
  extra ? { },
}:
{
  version,
  url,
  # 可直接使用发布页的 64 位十六进制摘要，去掉 sha256: 前缀。
  sha256,
  install ? true,
  # false 会触发 xattr -c，清除 .app 顶层的所有扩展属性，包括隔离标记。
  quarantine ? true,
}:
assert builtins.isBool install && builtins.isBool quarantine;
pkgs.stdenvNoCC.mkDerivation (
  {
    inherit pname version;
    src = pkgs.fetchurl {
      inherit url sha256;
      # 固定本地后缀，让没有扩展名的链接也能使用对应的解包工具。
      name = "${pname}-${version}.${format}";
    };
    nativeBuildInputs = [ unpacker ];
    sourceRoot = ".";
    # 跳过二进制修补和符号剥离，避免改写上游已签名的应用。
    dontFixup = true;
    # 把开关暴露给包筛选和系统激活逻辑，不传给构建脚本。
    passthru = { inherit install quarantine; };
    installPhase = ''
      runHook preInstall
      # 忽略嵌入主应用内的辅助程序，避免把多个独立应用一起安装。
      mapfile -d "" -t apps < <(find . -name __MACOSX -prune -o -type d -iname '*.app' -prune -print0)
      if (( ''${#apps[@]} != 1 )); then
        echo "期望一个 .app，找到 ''${#apps[@]} 个" >&2
        exit 1
      fi
      app="''${apps[0]}"
      test -f "$app/Contents/Info.plist"
      find "$app/Contents/MacOS" -type f -perm /111 -print -quit | grep -q .
      mkdir -p "$out/Applications"
      cp -R "$app" "$out/Applications/"
      runHook postInstall
    '';
    meta.platforms = [ "aarch64-darwin" ];
  }
  // extra
)
