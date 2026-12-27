# 用 Nix 管理 GitHub Release 应用

所有 GitHub 应用都在 [versions.json](../packages/darwin/versions.json) 中手动锁定版本和 SHA-256。PiliNara 还需要填写文件名中的构建号 `build`。不使用浮动的 `latest` 地址，避免缺少稳定发布、测试版回退或下载内容与哈希不符。`make update` 仅更新 Flake 输入。

## 构建和安装

| Nix 输出 | 发布格式 | 执行 make airm4 后 |
| --- | --- | --- |
| flclash | ARM64 DMG | 安装 FlClash |
| cmdime | ZIP | 安装 CmdIME |
| pilinara | APFS DMG | 安装 PiliNara |
| any-listen | ARM64 DMG | 安装 any-listen |
| koodo-reader | ARM64 DMG | 安装 Koodo Reader |
| spaceknife | ARM64 DMG | 只提供独立构建入口 |

`nix build .#koodo-reader` 只把结果构建到 Nix Store 并建立 result 链接。`make build` 预构建整个系统和用户环境。`make airm4` 才会将系统应用部署到 `/Applications/Nix Apps/`。DMG 和 ZIP 是下载源，无需手动挂载。

[包定义](../packages/darwin/default.nix)中的应用会随系统安装。[SpaceKnife 示例](../packages/darwin/spaceknife.nix)单独从 flake 导出。要让它也随系统安装，可把 `(pkgs.callPackage ../packages/darwin/spaceknife.nix { })` 加入 darwin/packages.nix 的系统软件列表。EasyTier 不在管理范围内。

## 手动升级

1. 在上游 Releases 选择目标版本和架构。按包定义中的地址预取文件。以下命令演示 Koodo Reader，升级时把版本号替换为目标版本。

   ```sh
   version=2.5.1
   url="https://github.com/koodo-reader/koodo-reader/releases/download/v$version/Koodo-Reader-$version-arm64.dmg"
   nix store prefetch-file --json "$url"
   ```

2. 对返回的 storePath 执行 `shasum -a 256`，与 GitHub 发布的摘要核对。将版本号和返回的 SRI 格式 hash 一起写入 versions.json。若上游改变文件命名方式，还需对应调整包定义。
3. 构建后检查应用标识、版本及签名。

   ```sh
   out=$(nix build --no-link --print-out-paths .#koodo-reader)
   app="$out/Applications/Koodo Reader.app"
   plutil -extract CFBundleIdentifier raw "$app/Contents/Info.plist"
   plutil -extract CFBundleShortVersionString raw "$app/Contents/Info.plist"
   codesign --verify --strict "$app"
   spctl --assess -vv --type execute "$app"
   ```

4. 运行 `make check`，确认版本与安全评估后运行 `make airm4`。应用包只读，应通过上述步骤升级。不要将个人数据、下载目录或代理订阅保存在应用包内。

## 迁移和权限

同一应用 ID 通常会继续使用当前用户的偏好与数据目录。更换路径后，登录项、Dock 图标和辅助功能授权可能仍指向旧副本。请先退出旧版，再从 Nix Apps 打开新副本验证，避免两个进程同时写入相同数据。确认可用前保留原应用。

- FlClash 的旧核心权限不会自动迁移。网络服务或 TUN 模式可能需要通过应用的官方流程重新配置。切勿对 Nix Store 文件手动授予特权。
- CmdIME 如无法切换输入法，检查系统设置中的辅助功能授权和登录项。
- 校验值匹配只说明文件与所选发布包一致。macOS 仍会独立检查签名和公证。如遇安全拦截，请保留可用旧版并核实上游发布状态。
