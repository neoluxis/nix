{
  stdenvNoCC,
  fetchurl,
  undmg,
}:
let
  pin = (builtins.fromJSON (builtins.readFile ./versions.json)).spaceknife;
in
stdenvNoCC.mkDerivation (finalAttrs: {
  pname = "spaceknife";
  inherit (pin) version;

  src = fetchurl {
    url = "https://github.com/DuskXi/SpaceKnife/releases/download/v${finalAttrs.version}/SpaceKnife-${finalAttrs.version}-mac-arm64.dmg";
    inherit (pin) hash;
  };

  nativeBuildInputs = [ undmg ];
  sourceRoot = ".";
  # 保留上游应用包内的二进制文件和签名。
  dontFixup = true;
  installPhase = ''
    runHook preInstall
    mkdir -p "$out/Applications"
    cp -R SpaceKnife.app "$out/Applications/"
    test -x "$out/Applications/SpaceKnife.app/Contents/MacOS/SpaceKnife"
    runHook postInstall
  '';

  meta = {
    homepage = "https://github.com/DuskXi/SpaceKnife";
    platforms = [ "aarch64-darwin" ];
  };
})
