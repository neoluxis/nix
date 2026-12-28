# 用 Nix 管理 macOS 网络安装包

每个软件只维护 [apps](../packages/darwin/apps) 下的一个 Nix 文件，文件名就是包名。支持 GitHub Releases 或其他直链，手动选定版本。以 [Spooky](../packages/darwin/apps/spooky.nix) 为例。

```nix
{ zip }:
zip rec {
  version = "1.7.0-beta.1";
  url = "https://github.com/rakuyoMo/Spooky/releases/download/v${version}/Spooky-${version}.zip";
  sha256 = "14dffd82083e9ec165b10aa9d98e6ceb9c08ebf85d8f1e4856a23ba6f0e7342f";
}
```

## 添加和升级

1. 复制一个相同格式的文件。ZIP 使用 `{ zip }: zip rec { ... }`，DMG 参考 [FlClash](../packages/darwin/apps/flclash.nix)，APFS 镜像参考 [PiliNara](../packages/darwin/apps/pilinara.nix) 的 `apfs = true;`。
2. 修改版本、下载链接和校验值。GitHub 的 64 位十六进制 SHA-256 可以直接填入 `sha256`，去掉 `sha256:` 前缀。其他来源可用 `nix-prefetch-url --type sha256 '完整下载链接'` 获取 Nix base32 值。请核实来源，选择 Apple Silicon 或通用版。
3. 新文件先运行 `git add -N packages/darwin/apps/spooky.nix` 让 Flake 识别。替换为自己的文件名。运行 `nix build --no-link .#spooky` 单独验证，执行 `make airm4` 部署到 `/Applications/Nix Apps/`。
4. 升级通常只需更新 `version` 和 `sha256`。通用逻辑要求解包后只有一个顶层应用，支持带子目录的压缩包，忽略应用内部的辅助程序。PKG 和多应用安装包需要单独处理。

## 两个独立开关

[应用加载器](../packages/darwin/default.nix)筛选启用的包，[部署模块](../packages/darwin/module.nix)只处理这些包在 Nix Apps 中的副本。

- `install` 默认为 `true`。设为 `false` 后保留文件，跳过构建、安装和属性处理，也不导出对应 Flake 包。下次系统切换会移除受管副本。
- `quarantine` 默认为 `true`，不主动清除或补写扩展属性。Nix 下载的文件可能本来就没有隔离标记。仅当信任来源时才设为 `false`。每次系统激活复制完成后会对该应用执行 `/usr/bin/xattr -c`，清除应用包顶层的所有扩展属性，包括隔离标记，不递归处理内部文件。改回 `true` 不会恢复已清除的属性。

## 迁移和权限

同一应用 ID 通常会继续使用当前用户的偏好与数据目录。更换路径后，登录项、Dock 图标和辅助功能授权可能仍指向旧副本。请先退出旧版，再从 Nix Apps 打开新副本验证，避免两个进程同时写入相同数据。确认可用前保留原应用。

- FlClash 的旧核心权限不会自动迁移。网络服务或 TUN 模式可能需要通过应用的官方流程重新配置。切勿对 Nix Store 文件手动授予特权。
- CmdIME 如无法切换输入法，检查系统设置中的辅助功能授权和登录项。
- 校验值匹配只说明文件与所选发布包一致。macOS 仍会独立检查签名和公证。如遇安全拦截，请保留可用旧版并核实上游发布状态。
