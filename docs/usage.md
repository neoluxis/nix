# 日常使用

新增 Nix 文件先执行 `git add -N 文件名` 让本地 Flake 能读取它。修改后执行 `make fmt` 和 `make check`，用 `make home` 或 `make airm4` 应用相应部分。提交时仍需正常执行 git add。

- 个人工具写入 home/packages.nix。程序设置在 home/programs 下按功能拆分。
- GUI 软件添加到 darwin/homebrew 的分类模块。配置不自动卸载清单外的应用，也不在切换时主动升级已安装软件。
- 字体添加到 shared/fonts.nix。MacTeX 由 Homebrew 提供，TeX 环境沿用系统字体和软件版本。
- 编辑 dotfiles 下的源文件再运行 `make home`。用户目录中的受管文件通常链接到只读的 Nix Store。不要用 conda init、pip config set 等工具直接重写它们。
- Hammerspoon 使用 Ctrl + Cmd + R 重载，Ctrl + Cmd + T 打开 iTerm 窗口。修改 Git 身份可直接编辑 `~/nix/credentials/identity.local`，无需重新运行 `make home`。
- Conda 保留原有渠道，默认不激活 base。pip 和 uv 的用户配置沿用 CERNET 镜像，项目配置或环境变量可能覆盖它。
- `make update` 只更新锁文件。核对差异后单独检查和切换。升级依赖时保持两个 stateVersion 不变，除非主动执行兼容性迁移。

## Mac App Store 和独立应用

App Store 应用在 `darwin/homebrew/mas.nix` 中按商店数字 ID 管理。新增应用后，使用下面的命令查询 ID，把应用名和 ID 加入 `homebrew.masApps`，再运行 `make check` 和 `make airm4`。

```sh
mdls -name kMDItemAppStoreAdamID -raw "/Applications/LocalSend.app"
```

新设备先登录有对应应用获取记录的 Apple 账户。这里声明要安装的应用，不锁定商店版本。当前配置禁用自动清理，从清单移除一项不会卸载它。请避免同时用 Cask 和 App Store 声明同一应用。

从 GitHub 下载的应用先用 `brew search --cask` 和 `brew info --cask` 核对项目主页、版本和应用名。没有合适的 Cask 时，可通过自维护的 Homebrew Tap 声明固定版本的发布包、SHA-256 和应用名。接管现有安装前先比对应用标识、签名和配置目录，避免覆盖不同版本或发行渠道。

## Starship 双行提示符

Oh My Zsh 加载插件，Starship 独立绘制提示符。编辑 `dotfiles/starship.toml` 后运行 `make home`，再新开终端。可先用 `STARSHIP_CONFIG="$PWD/dotfiles/starship.toml" starship prompt -s 1` 预览失败状态。

第一行显示用户、主机、当前路径和 24 小时时间。第二行显示上一条命令的退出码、Git 分支和短哈希、开发环境及超过两秒的命令耗时。Git 标记中 `+` 表示暂存，`✱` 表示修改，`✈` 表示未跟踪，`⇡` 表示本地提交领先。

Python 版本仅在激活 Conda 或 venv 时显示，读取当前环境的 `python`。退出环境后不再显示系统 Python。单个 `.ts` 文件不会触发 Node.js 提示，含 `package.json` 的项目仍可显示 Node.js 版本。Starship 外部命令的超时上限为 1 秒。

## Zsh 快捷操作

| 操作 | 用途 |
| --- | --- |
| Ctrl + R、Ctrl + T、Esc 后按 C | 用 fzf 搜索历史、插入文件路径、切换目录 |
| `cd 路径` | 使用 Zsh 原生 cd 精确切换目录，zoxide 自动记录访问 |
| `z 关键词` | 用 zoxide 跳转到常用目录，例如 `z nix` |
| `zi` 或 `zi 关键词` | 用 fzf 交互选择访问过的目录 |
| `copypath`、`copypath 文件名` | 复制当前目录或指定文件的绝对路径 |
| `copyfile 文件名`、Ctrl + O | 复制文件内容、复制正在编辑的命令行 |
| `uvr`、`uvs`、`uva` | 分别运行 uv run、uv sync、uv add |
| `ofd`、`cdf` | 在 Finder 打开当前目录、进入 Finder 当前目录 |
| `bl`、`bcl`、`bo` | 列出 Brew 软件、列出 Cask、查看可更新的软件 |

通用插件在 `home/programs/zsh.nix` 中维护，macOS 和 Homebrew 插件在 `home/darwin.nix` 中维护。运行 `make home` 后新开终端生效。

## 项目环境

执行 `nix develop .#cpp` 进入 C++ 环境，执行 `exit` 返回。若要通过 direnv 自动进入该环境，可在项目的 .envrc 中加入以下内容，按实际仓库路径调整。

```sh
watch_file "$HOME/nix/shells/default.nix"
use flake "$HOME/nix#cpp"
```

检查可信后执行 `direnv allow`。进入目录时加载，离开时恢复。项目有独立 flake 时优先使用自己的 `use flake`。
