# 日常使用

新增 Nix 文件先执行 `git add -N 文件名` 让本地 Flake 能读取它。修改后执行 `make fmt` 和 `make check`，用 `make home` 或 `make airm4` 应用相应部分。提交时仍需正常执行 git add。

- 个人工具写入 home/packages.nix。程序设置在 home/programs 下按功能拆分。
- GUI 软件添加到 darwin/homebrew 的分类模块。配置不自动卸载清单外的应用，也不在切换时主动升级已安装软件。
- 字体添加到 shared/fonts.nix。MacTeX 由 Homebrew 提供，TeX 环境沿用系统字体和软件版本。
- 编辑 dotfiles 下的源文件再运行 `make home`。用户目录中的受管文件通常链接到只读的 Nix Store。不要用 conda init、pip config set 等工具直接重写它们。
- Hammerspoon 使用 Ctrl + Cmd + R 重载，Ctrl + Cmd + T 打开 iTerm 窗口。修改 Git 身份用 `git config --file ~/.config/git/identity.local`。
- Conda 保留原有渠道，默认不激活 base。pip 和 uv 的用户配置沿用 CERNET 镜像，项目配置或环境变量可能覆盖它。
- `make update` 只更新锁文件。核对差异后单独检查和切换。升级依赖时保持两个 stateVersion 不变，除非主动执行兼容性迁移。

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
