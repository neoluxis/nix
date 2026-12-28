{
  programs.git = {
    enable = true;
    # Git 在运行时读取私有文件，Nix 只生成路径。
    includes = [ { path = "~/nix/credentials/identity.local"; } ];
    settings = {
      core.editor = "vim";
      # 首次 git push 时为新分支建立上游跟踪关系，提交时不会自动推送。
      push.autoSetupRemote = true;
    };
  };
}
