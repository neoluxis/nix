{ config, lib, ... }:
{
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
  };

  programs.zsh = {
    enable = true;
    package = null;
    dotDir = config.home.homeDirectory;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    oh-my-zsh = {
      enable = true;
      plugins = [
        "git"
        "sudo"
        "extract"
        "copypath"
        "copyfile"
        "copybuffer"
        "uv"
      ];
      theme = ""; # 提示符由 Starship 管理
    };
    # fzf 会恢复 ZLE 选项，只在有行编辑器的终端中加载快捷键。
    initContent = lib.mkOrder 1000 ''
      if [[ -o zle && -t 0 ]]; then
        source "$ZSH/plugins/fzf/fzf.plugin.zsh"
      fi
    '';
    shellAliases = {
      ll = "eza -lah";
      la = "eza -a";
      gs = "git status";
      a = "conda activate";
      da = "conda deactivate";
    };
  };
}
