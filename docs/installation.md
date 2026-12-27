# 安装与迁移

目标为 Apple Silicon Mac，系统已安装命令行工具、Nix、nix-darwin 和 /opt/homebrew 下的 Homebrew。启用 nix-command 和 flakes。先核对 flake 中的用户名、平台与主目录，当前值为 neolux、aarch64-darwin 和 /Users/neolux。检查软件清单及镜像地址。

1. 把现有 Shell、Git、Conda、pip、uv、Hammerspoon 和字体备份到仓库外。记录 `readlink /run/current-system` 和当前系统代数。先比较现有文件再迁移，保留所有本机特有的凭据。
2. 把仓库放在 `~/nix`，按[私有配置迁移](#私有配置迁移)准备 Git 身份文件。若使用其他路径，请同步调整 `home/programs/git.nix` 里的 include 路径。
3. 在仓库执行 `make check && make build`。现有同名文件可用 `nix run .#home-manager -- switch -b before-nix --flake .#airm4` 备份后迁移。若备份名已存在，先确认内容并选择新的后缀。确认私有身份正确后，将旧 ~/.gitconfig 移入备份目录，避免覆盖新设置。
4. 执行 `make airm4`。系统会应用 Homebrew 清单和偏好设置。若 Brew 曾安装相同字体，先检查 /Library/Fonts/Nix Fonts 中的字体文件，再移除对应的旧 cask。
5. 重新打开终端，运行 `make doctor`。首次运行 Hammerspoon 时按需授予辅助功能和自动化权限。

## 私有配置迁移

Git 从 `~/nix/credentials/identity.local` 直接读取姓名和邮箱。Home Manager 只写入 include 路径。新设备上，通过加密通道单独传输 `credentials/` 到仓库根目录，再运行 `make home`。无需将身份文件复制到 ~/.config/git。

首次创建时，在仓库根目录执行以下命令。已有文件会保留。

```sh
mkdir -p credentials
chmod 700 credentials
cp -n credentials.example/identity.local credentials/identity.local
chmod 600 credentials/identity.local
git check-ignore -v credentials/identity.local
```

把私有副本里的占位姓名和邮箱换成自己的。若从旧版配置迁移，可以在首次创建时用 `~/.config/git/identity.local` 作为复制来源。启用后使用以下命令检查来源，输出只包含配置路径和键名。

```sh
git config --global --includes --show-origin --name-only --list
make doctor
```

只修改身份内容时，下一次 Git 命令就会读取新值。旧版的 `~/.config/git/identity.local` 不再参与配置。项目级 Git 设置仍可覆盖全局身份。

Git 忽略规则不提供加密。只在私有目录中存放可信文件，避免强制添加、通过 Nix 读取内容或以 `path:.` 将整个工作目录复制进 Nix Store。
