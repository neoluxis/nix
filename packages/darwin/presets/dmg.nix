{ pkgs, pname }:
{
  apfs ? false,
  ...
}@args:
import ./common.nix {
  inherit pkgs pname;
  format = "dmg";
  unpacker = if apfs then pkgs._7zz else pkgs.undmg;
} (removeAttrs args [ "apfs" ])
