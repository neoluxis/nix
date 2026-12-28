pkgs:
let
  inherit (pkgs) lib;
  # 只扫描 apps/ 下的普通 .nix 文件。新文件先用 git add -N 让 Flake 看见。
  files = lib.filterAttrs (file: type: type == "regular" && lib.hasSuffix ".nix" file) (
    builtins.readDir ./apps
  );
  load =
    file: _:
    let
      # 文件名决定构建入口，例如 spooky.nix 对应 nix build .#spooky。
      pname = lib.removeSuffix ".nix" file;
      presets = {
        dmg = import ./presets/dmg.nix { inherit pkgs pname; };
        zip = import ./presets/zip.nix { inherit pkgs pname; };
      };
      app = import (./apps + "/${file}");
    in
    lib.nameValuePair pname (app (builtins.intersectAttrs (builtins.functionArgs app) presets));
  all = lib.mapAttrs' load files;
in
# Flake 和系统安装共用筛选结果，关闭 install 后两处都不再引用该包。
lib.filterAttrs (_: app: app.install) all
