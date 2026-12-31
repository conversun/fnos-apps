# TREK

TREK 是可自托管的旅行规划工具，支持协作规划行程与徒步路线，集中管理预订、行李清单、附件和费用分摊。飞牛版使用官方 Docker Hub 镜像，支持 x86 和 ARM。

## 安装与首次登录

1. 在应用中心安装并启动 TREK。从飞牛桌面打开应用，或在可信局域网访问 `http://<NAS 地址>:13003`。如应用中心分配了其他端口，使用实际端口。
2. 在飞牛 Docker 中查看 `trek` 容器的首次启动日志。使用日志里的管理员邮箱和密码登录，立即修改初始密码。请妥善保管凭据，分享日志前遮盖密码。
3. 在管理界面按需开放注册或邀请旅伴。公开分享行程之前，先检查地图、预订、费用等分享选项。

飞牛桌面入口使用 HTTP，适合可信局域网。配置公网 HTTPS 时，请参照上游反向代理指南，移除 `COOKIE_SECURE=false`，并为 `/ws` 转发 WebSocket。地点搜索、地图与路线功能可能向上游或所选地图服务发送查询。 [反向代理指南](https://github.com/liketrek/TREK/wiki/Reverse-Proxy) · [外部服务配置](https://github.com/liketrek/TREK/blob/v5.3.1/docker-compose.yml)

## 应用数据

- 容器 `/app/data` 对应飞牛 `/var/apps/trek/var/data`，保存 SQLite 数据库、配置和自动生成的密钥。
- 容器 `/app/uploads` 对应飞牛 `/var/apps/trek/var/uploads`，保存上传的附件和图片。

上游入口初始化挂载目录并将其交给容器内的 `node` 用户。升级或迁移前，请停止应用，由 NAS 管理员同时备份两个目录，包括数据目录中的隐藏密钥文件，并保留文件权限。卸载保留应用数据。如需永久清除，先记录 `/var/apps/trek/var` 指向的实际路径，卸载后由 NAS 管理员清理其中的 `data` 和 `uploads` 目录。

## 本地构建

```bash
./apps/trek/update_trek.sh --arch x86 5.3.1
./apps/trek/update_trek.sh --arch arm 5.3.1
```

省略版本时查询上游最新正式发行版本。安装包输出到 `dist/`。

应用图标由官方原图缩放生成。原图与 AGPL-3.0-only 许可随安装包提供。 [上游项目](https://github.com/liketrek/TREK) · [官方图标](https://github.com/liketrek/TREK/blob/v5.3.1/client/public/icons/icon.svg) · [许可](https://github.com/liketrek/TREK/blob/v5.3.1/LICENSE)
