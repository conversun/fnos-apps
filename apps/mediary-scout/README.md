# 巡影 Mediary

[巡影](https://mediaryscout.app) 可以把 115、夸克、UC、光鸭、123 和天翼网盘中的电影、剧集和番剧整理到同一个片库。可按季追更，也可用 AI 助手 Cue 查询片库和整理媒体。单机使用免费，多端同步为可选付费服务。

## 安装与使用

1. 在安装向导中设置独立的 PostgreSQL 密码。巡影保存首次设置的密码，并单独生成工作流密钥。请勿复用其他账号的密码。
2. 首次启动需等待数据库初始化。在可信局域网内从飞牛桌面打开巡影，或访问 `http://<NAS 地址>:3300`。请勿将管理端口直接暴露到公网。
3. 在设置中连接自己的网盘，即可整理已有媒体。追更所需的资源连接器由用户自行配置。需要网页播放或接入兼容 Emby 的播放器时，在「设置 → 播放」开启「私人影院直连」。

## 升级与备份

飞牛应用中心负责升级。安装包使用巡影官方镜像和 PostgreSQL 16，不启用独立更新助手，也不挂载 Docker 套接字。数据库仅在项目内部网络中提供服务。

备份前请先停止应用，再一起保存 `/var/apps/mediary-scout/var` 下的 `data`、`postgres` 和 `credentials` 目录，妥善保管含密钥的备份。升级和保留数据重装都沿用已保存的凭据。卸载默认保留数据，选择永久删除时将一并清除凭据。

## 本地构建

```bash
./apps/mediary-scout/update_mediary-scout.sh --arch x86 2027.01.01
./apps/mediary-scout/update_mediary-scout.sh --arch arm 2027.01.01
```

[上游项目](https://github.com/fancydirty/mediary-scout) 采用 0BSD 许可。图标由上游桌面版图标等比缩放。
