# 故障排查与回滚

## 切换和恢复

以普通用户运行 `make airm4`，由 darwin-rebuild 在激活阶段请求 sudo。如果看到 Git 仓库归属错误，检查是否以 root 执行了整个构建。无需放宽 Git 的全局信任规则。

运行 `make generations` 查看历史记录。用 `darwin-rebuild --switch-generation 代数 --sudo` 切换到确认过的旧系统。用户环境可执行对应历史目录中的 activate。首次迁移前没有 Home Manager 版本时，先确认本机备份齐全，用 `home-manager uninstall` 解除管理，再逐项还原备份。不要通过受管链接写入原文件。恢复系统代数不会自动复原 Homebrew 安装记录和所有 macOS 偏好。

## 常见问题

- Git 身份通过 include 加载。使用 `git config --global --includes --get user.name` 检查。不要把私有文件提交进 Git。
- 如果 Zsh 加载失败，保留现有终端，运行 `/bin/zsh -f`，检查 ~/.zprofile 和 ~/.zshrc 的链接及备份。Miniforge 或 envman 不存在时自动跳过相应初始化。
- 通过 `make doctor` 查看 macOS 原生字体发现结果。字体名称为 Maple Mono NF CN 和 LXGW WenKai。fc-match 可能返回替代字体，需要核对实际名称。确认系统字体目录后重启使用字体的应用。
- `nix develop .#tex` 需要 MacTeX。检查 `/Library/TeX/texbin/xelatex` 是否可执行。
- 如果 Home Manager 报告同名文件冲突，请先比较并备份文件，避免用强制覆盖隐藏不一致。
