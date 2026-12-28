{ zip }:
zip rec {
  version = "1.7.0-beta.1";
  url = "https://github.com/rakuyoMo/Spooky/releases/download/v${version}/Spooky-${version}.zip";
  # 取应用 ZIP 的摘要，别选同版本的 dSYM 调试符号包。
  sha256 = "14dffd82083e9ec165b10aa9d98e6ceb9c08ebf85d8f1e4856a23ba6f0e7342f";
}
