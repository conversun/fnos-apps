# OpenFamily

OpenFamily 是可自托管的家庭看板，支持共享日历、家务、购物清单和每周菜单，提供简体中文界面，也可用平板以看板模式展示。飞牛版使用上游的一体化 GHCR 镜像，支持 x86 和 ARM，安装时需要飞牛 Docker 能访问 GHCR。

## 安装与首次登录

1. 在应用中心安装并启动 OpenFamily。从飞牛桌面打开应用，或在可信局域网访问 `http://<NAS 地址>:13001`。如应用中心分配了其他端口，使用实际端口。首次启动会初始化内置 PostgreSQL，请等待网页就绪。
2. 在网页注册自己的账户，创建并管理家庭。在「家庭」中邀请需要登录的家庭成员。
3. 使用免登录展示链接时，先用无痕窗口核对访客能看到的信息，再发送给需要的设备或人员。

首个账户需要通过公开注册创建。飞牛版默认开启注册，请将服务限制在可信网络内。需要在 HTTPS 下以仅邀请模式部署时，按上游服务端指南设置 `REGISTRATION_ENABLED=false`，并保留原数据目录。

## 应用数据

容器 `/data` 对应飞牛 `/var/apps/openfamily/var/data`。这一目录保存 PostgreSQL 数据库及首次生成的 `openfamily.env`，其中包括数据库凭据、会话签名与推送密钥。容器沿用上游入口，初始化后由各自的容器用户运行数据库和 API。请使用飞牛本地存储卷。

升级、迁移或卸载前，先停止应用，再由 NAS 管理员备份整个目录，包括其中的密钥，并保留文件权限。卸载向导保留应用数据。如需永久清除，先记录 `/var/apps/openfamily/var` 指向的实际路径，卸载后由 NAS 管理员清理其中的 `data` 目录。

## 本地构建

```bash
./apps/openfamily/update_openfamily.sh --arch x86 2.6.0
./apps/openfamily/update_openfamily.sh --arch arm 2.6.0
```

省略版本时查询上游最新正式发行版本。安装包输出到 `dist/`。

应用图标由官方原图缩放生成。原图与 AGPL-3.0-only 许可随安装包提供。 [上游项目](https://github.com/NexaFlowFrance/OpenFamily) · [服务端指南](https://github.com/NexaFlowFrance/OpenFamily/blob/v2.6.0/INSTALLATION.md) · [官方图标](https://github.com/NexaFlowFrance/OpenFamily/blob/v2.6.0/client/public/OpenFamily.png) · [许可](https://github.com/NexaFlowFrance/OpenFamily/blob/v2.6.0/licence.md)
