{ pkgs, pname }:
import ./common.nix {
  inherit pkgs pname;
  format = "zip";
  unpacker = pkgs.unzip;
  # 排除 Finder 的 AppleDouble 元数据，避免多余的 ._ 文件影响签名验证。
  extra.unpackPhase = ''
    unzip -q "$src" -x '*/._*' '__MACOSX/*'
  '';
}
