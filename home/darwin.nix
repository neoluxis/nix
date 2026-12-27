{ lib, ... }:
{
  home.file.".hammerspoon/init.lua".source = ../dotfiles/hammerspoon/init.lua;
  programs.zsh = {
    oh-my-zsh.plugins = [
      "macos"
      "brew"
    ];
    profileExtra = ''
      if [[ -x /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv zsh)"
      fi
      export HOMEBREW_API_DOMAIN="https://mirrors.cernet.edu.cn/homebrew-bottles/api"
      export HOMEBREW_BOTTLE_DOMAIN="https://mirrors.cernet.edu.cn/homebrew-bottles"
    '';
    initContent = lib.mkOrder 550 ''
      typeset -U path
      path=("$HOME/.nix-profile/bin" /Library/TeX/texbin $path)
      # 在提示符初始化前加载 Miniforge，保留原有的回退方式。
      miniforge=/opt/homebrew/Caskroom/miniforge/base
      if [[ -x "$miniforge/bin/conda" ]]; then
        if conda_hook="$("$miniforge/bin/conda" shell.zsh hook 2>/dev/null)"; then
          eval "$conda_hook"
        elif [[ -r "$miniforge/etc/profile.d/conda.sh" ]]; then
          source "$miniforge/etc/profile.d/conda.sh"
        else
          path=("$miniforge/bin" $path)
        fi
        unset conda_hook
      fi
      unset miniforge
      if [[ -s "$HOME/.config/envman/load.sh" ]]; then
        source "$HOME/.config/envman/load.sh"
      fi
    '';
  };
}
