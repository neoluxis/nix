{ dmg }:
dmg rec {
  # 保留正在使用的测试版。改回稳定版前先核对版本号，避免降级。
  version = "0.11.0-beta.5";
  url = "https://github.com/any-listen/any-listen-desktop/releases/download/v${version}/any-listen-${version}-arm64.dmg";
  sha256 = "5be6eb79bf966e426de6a3379c347396eff16811a0a16dc5f9d4cd173af5265e";
}
