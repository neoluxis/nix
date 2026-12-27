# 安装与迁移

目标为 Apple Silicon Mac，系统已安装命令行工具、Nix、nix-darwin 和 /opt/homebrew 下的 Homebrew。启用 nix-command 和 flakes。先核对 flake 中的用户名、平台与主目录，当前值为 neolux、aarch64-darwin 和 /Users/neolux。检查软件清单及镜像地址。

1. 把现有 Shell、Git、Conda、pip、uv、Hammerspoon 和字体备份到仓库外。记录 `readlink /run/current-system` 和当前系统代数。先比较现有文件再迁移，保留所有本机特有的凭据。
2. Git 的受管配置会读取用户私有文件。首次设置可在本机执行以下命令，并将示例替换成本人的身份。

```sh
mkdir -p ~/.config/git
git config --file ~/.config/git/identity.local user.name '你的名字'
git config --file ~/.config/git/identity.local user.email '你的邮箱'
chmod 600 ~/.config/git/identity.local
```

3. 在仓库执行 `make check && make build`。现有同名文件可用 `nix run .#home-manager -- switch -b before-nix --flake .#airm4` 备份后迁移。若备份名已存在，先确认内容并选择新的后缀。确认私有身份正确后，将旧 ~/.gitconfig 移入备份目录，避免覆盖新设置。
4. 执行 `make airm4`。系统会应用 Homebrew 清单和偏好设置。若 Brew 曾安装相同字体，先检查 /Library/Fonts/Nix Fonts 中的字体文件，再移除对应的旧 cask。
5. 重新打开终端，运行 `make doctor`。首次运行 Hammerspoon 时按需授予辅助功能和自动化权限。
