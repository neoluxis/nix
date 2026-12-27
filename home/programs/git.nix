{
  programs.git = {
    enable = true;
    includes = [ { path = "~/.config/git/identity.local"; } ];
    settings = {
      core.editor = "vim";
      push.autoSetupRemote = true;
    };
  };
}
