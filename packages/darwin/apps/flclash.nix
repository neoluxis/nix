{ dmg }:
dmg rec {
  # 这里只打包应用。TUN 所需的权限由本机配置，不随 Nix Store 副本迁移。
  version = "0.9.7";
  url = "https://github.com/concord-net/FlClash/releases/download/v${version}/FlClash-${version}-macos-arm64.dmg";
  sha256 = "d7af796411493b5dbdd0771d48d7eb83bb2677da3470134a8255a466c889a498";
}
