# airm4 的 Nix 配置

这份配置用于 Apple Silicon Mac，使用 nix-darwin 管理系统，独立的 Home Manager 管理用户环境。系统和个人配置可分别切换。

| 任务 | 在仓库根目录执行 |
| --- | --- |
| 查看可用命令 | `make help` |
| 检查、构建，不激活 | `make check && make build` |
| 应用个人工具、Shell、dotfiles | `make home` |
| 应用 macOS、字体、Homebrew | `make airm4` |
| 先检查构建，再依次启用用户和系统配置 | `make switch` |
| 用新 Zsh 验证本机 | `make doctor` |
| 列出历史版本 | `make generations` |
| 使用项目环境 | `nix develop .#cpp` 或 `nix develop .#tex` |

首次使用前阅读[安装和迁移](docs/installation.md)。日常维护参见[使用指南](docs/usage.md)、[模块结构](docs/architecture.md)和[故障排查与回滚](docs/troubleshooting.md)。

只在用户终端运行 Make，系统切换会在需要时请求管理员权限。Conda 环境和缓存留在仓库外。

## 私有配置

Git 直接使用 `~/nix/credentials/identity.local` 里的姓名和邮箱。编辑后下次执行 Git 即生效。Git 忽略整个 `credentials/` 目录，新设备需要单独传输它。参见[公开模板](credentials.example/identity.local)和[私有配置迁移说明](docs/installation.md#私有配置迁移)。
