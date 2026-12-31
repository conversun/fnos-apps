# 干饭厨子 · GanCook

GanCook 是可自托管的家庭点菜系统。家人可以发起饭局、点菜、认领做饭、互相打分，也可以整理菜谱和食材库存。飞牛版使用官方 GHCR 镜像，支持 x86 和 ARM，安装时需要飞牛 Docker 能访问 GHCR。

## 安装与首次登录

1. 在应用中心安装并启动 GanCook。从飞牛桌面打开应用，或在可信局域网访问 `http://<NAS 地址>:13002`。如应用中心分配了其他端口，使用实际端口。
2. 在首屏填写家庭名、昵称和六位密码，创建家庭。第一个完成注册的账户会成为管理员。
3. 家人可通过同一地址注册。在「我的 → 家庭管理」中设置注册口令，或在家人加入后关闭注册。

通过应用中心升级 GanCook。网页里的更新页面会显示手动更新指引。

## 应用数据

容器 `/data` 对应飞牛 `/var/apps/gancook/var/data`，包含 SQLite 数据库、头像和菜品图片、会话签名与定时任务密钥。上游入口负责给容器内的 `app` 用户配置权限。请使用飞牛本地存储卷。

升级、迁移或卸载前，先停止应用，再由 NAS 管理员备份整个目录，包括其中的密钥，并保留文件权限。卸载向导保留应用数据。如需永久清除，先记录 `/var/apps/gancook/var` 指向的实际路径，卸载后由 NAS 管理员清理其中的 `data` 目录。

## 本地构建

```bash
./apps/gancook/update_gancook.sh --arch x86 0.3.0
./apps/gancook/update_gancook.sh --arch arm 0.3.0
```

省略版本时查询上游最新正式发行版本。安装包输出到 `dist/`。

应用图标由官方原图缩放生成。原图与 MIT 许可随安装包提供。 [上游项目](https://github.com/Gloridust/GanCook) · [官方图标](https://github.com/Gloridust/GanCook/blob/v0.3.0/public/logo.webp) · [许可](https://github.com/Gloridust/GanCook/blob/v0.3.0/LICENSE)
