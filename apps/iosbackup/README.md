# iOS Backup

iOS Backup 在 NAS 上备份 iPhone 和 iPad。飞牛版为第三方打包，使用 GHCR 上未修改的上游镜像，支持 x86 和 ARM。

> **安装需要单独确认高权限。** 容器以特权模式运行，使用宿主机网络（`host`），直接访问 `/dev/bus/usb` 和只读挂载的 `/run/udev`。特权模式授予宿主机级访问能力。请仅在你管理的 NAS 和可信局域网安装。请勿公网转发或发布管理页面。

## 安装与首次备份

1. 阅读安装向导中的特权容器、宿主机网络和 USB 设备权限说明。同意后在确认框手动输入小写 `accept`，再填写 NAS 在可信局域网使用的私有 IPv4 地址。建议使用固定地址或 DHCP 保留地址。
2. 启动后，在可信局域网打开 `http://<填写的 NAS 地址>:19000`。从飞牛 Docker 的 `iosbackup` 容器首次启动日志取得随机生成的管理员密码。应用会持久保存凭据和主密钥，后续启动沿用原凭据。请妥善保管首次启动日志。
3. 用 USB 数据线把 iPhone 或 iPad 接到 NAS，解锁设备并选择「信任」。按应用引导确认设备显示为 USB 连接，执行一次测试备份。USB 备份成功后，再按上游文档配置 Wi-Fi 备份和计划任务。

管理页面只能在指定的私有 IPv4 地址访问，且始终需要管理员认证。飞牛版关闭远程 USB Connector、浏览器设备信任及实验性的本地解包和删除功能。整机恢复由上游按设备默认关闭，请保持该设置。管理页面使用 HTTP，适合可信的局域网或经受控 VPN 访问。

## 私有数据

应用将 `/var/apps/iosbackup/var/private` 的权限设为 `0700` 后启动，配置、认证凭据和主密钥保存在该目录内。

- `private/backups` 保存设备备份。
- `private/lockdown` 保存 USB 和 Wi-Fi 配对记录。

安装存储需支持本地硬链接。升级、迁移或卸载前先停止应用，再备份整个 `private` 目录并限制副本访问。卸载默认保留设备备份、应用配置、凭据、主密钥及 USB 和 Wi-Fi 配对记录。

如需彻底清理，NAS 管理员须在卸载前运行 `readlink -f /var/apps/iosbackup/var`，记录输出的实际路径。卸载后核对记录，确认其中的备份、密钥和配对数据无需保留，再谨慎清理该路径下的 `private` 目录。

## 本地构建

```bash
./apps/iosbackup/update_iosbackup.sh --arch x86 1.6.1
./apps/iosbackup/update_iosbackup.sh --arch arm 1.6.1
```

飞牛所用图标来自上游 `docs/images/readme/logo.png`，缩放后用于识别同一上游应用。原件、许可证、版权声明和商标条款随包附于 `ui/licenses`。iOS Backup 版权归 Razeen Cheng，Apple、iOS、iPhone 和 iPad 为 Apple Inc. 的商标。 [上游项目](https://github.com/razeencheng/iosbackup) · [官方图标](https://github.com/razeencheng/iosbackup/blob/v1.6.1/docs/images/readme/logo.png) · [AGPL-3.0-only 许可](https://github.com/razeencheng/iosbackup/blob/v1.6.1/LICENSE) · [上游商标条款](https://github.com/razeencheng/iosbackup/blob/v1.6.1/TRADEMARKS.md) · [Wi-Fi 备份](https://github.com/razeencheng/iosbackup/blob/v1.6.1/docs/manual/wifi.md)
