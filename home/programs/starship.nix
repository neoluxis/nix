{ lib, ... }:
{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = builtins.fromTOML (builtins.readFile ../../dotfiles/starship.toml);
  };

  # 避免虚拟环境在双行提示符之前再插入一份环境名。
  programs.zsh.initContent = lib.mkMerge [
    (lib.mkOrder 500 ''
      export CONDA_CHANGEPS1=false
      export VIRTUAL_ENV_DISABLE_PROMPT=1
    '')
    (lib.mkOrder 1550 ''
      # 空回车或在编辑行按 Ctrl+C 时没有 preexec，Starship 会清空退出码。
      # 在它的 precmd 之后补回 Zsh 状态，保留原有的耗时重置逻辑。
      _starship_restore_status() {
        local last_status=$? last_pipe=("''${pipestatus[@]}")
        if [[ ! -v STARSHIP_CMD_STATUS ]]; then
          STARSHIP_CMD_STATUS=$last_status STARSHIP_PIPE_STATUS=("''${last_pipe[@]}")
        fi
      }
      autoload -Uz add-zsh-hook
      add-zsh-hook precmd _starship_restore_status
    '')
  ];
}
