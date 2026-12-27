# 模块结构

`flake.nix` 导出 `darwinConfigurations.airm4`、`homeConfigurations.airm4`、格式化工具、Home Manager 启动程序和开发环境。两个配置共用锁定的 nixpkgs。检查项显式引用系统构建和用户激活包，便于在切换前发现错误。

| 位置 | 职责 |
| --- | --- |
| `hosts/airm4` | 系统和用户入口、主目录、兼容版本 |
| `darwin` | Nix 缓存、系统工具、Mac 偏好、字体、分类的 Homebrew 清单 |
| `home` | 用户软件与程序模块，Mac 特有配置放在 darwin.nix |
| `shared/fonts.nix` | Maple Mono NF CN 和霞鹜文楷的 Nix 软件包列表 |
| `packages/darwin` | 随系统安装的 macOS 应用和独立构建示例，参见 [DMG 打包示例](dmg.md) |
| `dotfiles` | Hammerspoon、Conda、pip、uv 的原始配置 |
| `shells` | C++ 和基于已安装 MacTeX 的 TeX 环境 |

未来加入 Arch 时，为 Linux 平台单独创建 Home Manager 入口，复用 home/default.nix 和字体列表。跳过 Mac 专属模块，按实际用户设置主目录并启用 Linux 字体发现。当前仅导出 Mac 主机。
