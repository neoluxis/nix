{ pkgs, lib, ... }:
let
  apps = builtins.attrValues (import ./. pkgs);
  # 包名不一定等于 .app 名称，例如 koodo-reader 对应 Koodo Reader.app。
  clearAttributes = app: ''
    for sourceApp in "${app}/Applications/"*.app; do
      target="/Applications/Nix Apps/''${sourceApp##*/}"
      if [ -d "$target" ] && [ ! -L "$target" ] && [ ! -L "/Applications/Nix Apps" ]; then
        /usr/bin/xattr -c "$target"
      fi
    done
  '';
in
{
  environment.systemPackages = apps;

  # 等 nix-darwin 将应用复制到 Nix Apps 后再操作，避免修改只读的 Store。
  system.activationScripts.postActivation.text = lib.mkAfter (
    lib.concatMapStrings clearAttributes (builtins.filter (app: !app.quarantine) apps)
  );
}
