{
  programs.git = {
    enable = true;
    # Git 在运行时读取私有文件，Nix 只生成路径。
    includes = [ { path = "~/nix/credentials/identity.local"; } ];
    settings = {
      core.editor = "vim";
      push.autoSetupRemote = true;
    };
  };
}
