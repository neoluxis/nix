{ dmg }:
dmg rec {
  version = "2.2.2";
  # 发布标签没有 v 前缀。升级时还需核对文件名中加号后的构建号。
  url = "https://github.com/Starfallan/PiliNara/releases/download/${version}/PiliNara_macos_${version}+6344.dmg";
  sha256 = "1c948b23650dd22ceea75132b72fa431973a784289d1ea9630d551db9cf0846d";
  apfs = true;
}
