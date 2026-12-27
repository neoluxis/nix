# 这里声明的应用同时提供 nix build 入口和 nix-darwin 系统安装。
pkgs:
let
  mkApp =
    {
      pname,
      version,
      app,
      url,
      hash,
      unpacker ? pkgs.undmg,
      extraAttrs ? { },
    }:
    pkgs.stdenvNoCC.mkDerivation (
      {
        inherit pname version;
        src = pkgs.fetchurl { inherit url hash; };
        nativeBuildInputs = [ unpacker ];
        sourceRoot = ".";
        dontFixup = true;
        installPhase = ''
          runHook preInstall
          mkdir -p "$out/Applications"
          cp -R "${app}.app" "$out/Applications/"
          test -x "$out/Applications/${app}.app/Contents/MacOS/${app}"
          runHook postInstall
        '';
        meta.platforms = [ "aarch64-darwin" ];
      }
      // extraAttrs
    );
  pins = pkgs.lib.importJSON ./versions.json;
in
{
  flclash = mkApp rec {
    pname = "flclash";
    app = "FlClash";
    inherit (pins.flclash) version hash;
    url = "https://github.com/concord-net/FlClash/releases/download/v${version}/FlClash-${version}-macos-arm64.dmg";
  };
  cmdime = mkApp rec {
    pname = "cmdime";
    app = "CmdIME";
    inherit (pins.cmdime) version hash;
    url = "https://github.com/ShunmeiCho/cmd-ime/releases/download/v${version}/CmdIME-${version}.zip";
    unpacker = pkgs.unzip;
    # AppleDouble 为 Finder 元数据，作为独立文件解包会破坏签名校验。
    extraAttrs.unpackPhase = ''
      unzip -q "$src" -x '*/._*'
    '';
  };
  pilinara = mkApp rec {
    pname = "pilinara";
    app = "PiliNara";
    inherit (pins.pilinara) version hash;
    url = "https://github.com/Starfallan/PiliNara/releases/download/${version}/PiliNara_macos_${version}+${pins.pilinara.build}.dmg";
    # APFS 镜像需要 7-Zip。
    unpacker = pkgs._7zz;
  };
  any-listen = mkApp rec {
    pname = "any-listen";
    app = "any-listen";
    inherit (pins.any-listen) version hash;
    url = "https://github.com/any-listen/any-listen-desktop/releases/download/v${version}/any-listen-${version}-arm64.dmg";
  };
  koodo-reader = mkApp rec {
    pname = "koodo-reader";
    app = "Koodo Reader";
    inherit (pins.koodo-reader) version hash;
    url = "https://github.com/koodo-reader/koodo-reader/releases/download/v${version}/Koodo-Reader-${version}-arm64.dmg";
  };
}
