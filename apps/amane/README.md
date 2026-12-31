# Amane

Amane 是自托管的影片元数据服务，支持多源刮削、媒体库扫描和 NFO 整理，可将元数据和图片写到影片旁供 Emby 或 Jellyfin 读取。飞牛版使用官方 GHCR 镜像，支持 x86 和 ARM。安装时需要飞牛 Docker 能访问 GHCR。

## 安装与首次登录

1. 在应用中心安装并启动 Amane，从飞牛桌面打开应用，或在可信局域网访问 `http://<NAS 地址>:18008`。如果应用中心分配了其他端口，使用实际端口。
2. 在飞牛 Docker 中打开 `amane` 容器的日志，找到 `api token auth enabled` 行中的 `token`。也可以从容器交互终端运行 `cat /data/token`。服务首次启动会生成随机 API Token 并持久保存。
3. 在网页登录页粘贴 API Token。持有该 Token 即可管理应用和修改或删除媒体文件。请妥善保管 Token，分享日志或截图前遮盖凭据，远程访问使用 HTTPS，并保持 Amane 鉴权开启。

如需更换 API Token，停止应用后使用 NAS 管理权限删除 `/var/apps/amane/var/token`，重新启动后获取新 Token 并重新登录。

## 媒体和应用数据

- 在飞牛「文件管理 → 应用文件 → Amane」放入要管理的影片，再到 Amane「管理 → 媒体库」添加 `/media` 或 `/media` 下的子目录。此共享目录向 Amane 应用用户授予读写权限，用于写入 NFO、图片及移动媒体文件。
- 应用以飞牛分配的应用用户运行，路径访问范围设为 `/media`。应用的数据库、配置、资源、日志和 Token 持久保存在容器 `/data`，对应飞牛 `/var/apps/amane/var`。
- 升级、迁移或卸载前，先停止应用并备份整个应用数据目录和媒体共享。卸载向导默认保留应用数据。

## 本地构建

应用中心更新使用对应版本的 FPK。自动发布流程跟踪上游 GitHub 正式发行版本，并打包同版本的官方镜像。

```bash
./apps/amane/update_amane.sh --arch x86 0.33.3
./apps/amane/update_amane.sh --arch arm 0.33.3
```

省略版本时，脚本查询上游最新正式发行版本。生成的安装包位于 `dist/`。

[上游项目](https://github.com/sqzw-x/amane) · [首次登录文档](https://sqzw-x.github.io/amane/user/#login) · [官方图标](https://github.com/sqzw-x/amane/blob/v0.33.3/assets/logo.svg) · [GPL-3.0 许可](https://github.com/sqzw-x/amane/blob/v0.33.3/LICENSE)
