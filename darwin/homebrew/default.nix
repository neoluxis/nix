{
  imports = [
    ./development.nix
    ./productivity.nix
    ./ai.nix
    ./applications.nix
    ./mas.nix
  ];
  homebrew = {
    enable = true;
    onActivation = {
      autoUpdate = false; # 不自动更新缓存
      upgrade = false; # 不自动更新系统软件
      cleanup = "none"; # 不清理未声明的已装软件
    };
  };
}
