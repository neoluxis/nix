{ lib, ... }:
{
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
    settings = builtins.fromTOML (builtins.readFile ../../dotfiles/starship.toml);
  };

  # 避免虚拟环境在双行提示符之前再插入一份环境名。
  programs.zsh.initContent = lib.mkOrder 500 ''
    export CONDA_CHANGEPS1=false
    export VIRTUAL_ENV_DISABLE_PROMPT=1
  '';
}
