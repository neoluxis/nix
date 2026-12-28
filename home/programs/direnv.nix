{
  # 项目的 .envrc 经 direnv allow 授权后，进入目录时自动加载对应环境。
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
}
