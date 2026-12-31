# Foldergram

Foldergram 直接浏览 NAS 文件夹中的照片和视频，支持时间流、相册和只读接入 Immich。飞牛版使用官方 GHCR 镜像，支持 x86 和 ARM。

## 安装与首次登录

1. 在安装向导设置 8–256 个字符的管理员密码。新实例会在 Web 服务启动前启用密码保护。请妥善保管密码，首次登录请使用可信的局域网。
2. 启动后从飞牛桌面打开 Foldergram，或访问 `http://<NAS 地址>:4141`。如更改过服务端口，请使用实际端口。
3. 用安装时设置的密码登录。之后可以在 Foldergram 的设置中修改密码，重启或重新安装并保留应用数据时继续使用已保存的密码。

初始密码通过容器环境传入，具有飞牛 Docker 管理权限的用户可以查看。建议为 Foldergram 使用独立密码，分享容器配置或截图前遮盖该值。

## 照片和应用数据

- 在飞牛「文件管理 → 应用文件 → Foldergram」放入要浏览的照片和视频。此共享目录在容器内挂载为 `/gallery`，Foldergram 以飞牛分配的应用身份只读访问。导入新媒体后，可以在 Foldergram 的「设置 → 扫描与媒体库」手动扫描。
- 数据库、缩略图、预览、视频播放缓存和扫描报告均放在容器 `/data`，对应飞牛 `/var/apps/foldergram/var`。视频播放缓存会按上游的容量和保留时间设置自动清理。
- 备份时请分别保存照片共享和应用数据；卸载前也请备份。卸载向导默认保留应用数据。

## 本地构建

```bash
./apps/foldergram/update_foldergram.sh --arch x86 1.4.2
./apps/foldergram/update_foldergram.sh --arch arm 1.4.2
```

安装包图标由 Sajjad Ali 项目的官方图标缩放得来，原图和 AGPL-3.0 许可随包附带。 [上游项目](https://github.com/foldergram/foldergram) · [部署配置](https://github.com/foldergram/foldergram/blob/v1.4.2/docs/configuration.md) · [官方图标](https://github.com/foldergram/foldergram/blob/v1.4.2/client/public/icon-512.png) · [AGPL-3.0 许可](https://github.com/foldergram/foldergram/blob/v1.4.2/LICENSE)
