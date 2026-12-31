# Databasement

安装前请先检查 Docker 数据盘的空间。测试机剩余 5.4 GiB 时曾在解压镜像层时报空间不足，清理测试镜像后剩余 7.4 GiB 时安装成功。实际占用随文件系统和共享镜像层而变化。

Databasement 是自托管的数据库备份与恢复工具，可为 PostgreSQL、MySQL、MariaDB、MongoDB 等数据库安排备份、设置保留周期，并使用本地存储或 S3、SFTP 等远端存储。飞牛版使用 Docker Hub 的官方镜像，支持 x86 和 ARM。

## 安装与首次登录

1. 在应用中心安装并启动 Databasement，从飞牛桌面打开，或在可信局域网访问 `http://<NAS 地址>:2226`。如果应用中心分配了其他端口，使用实际端口。
2. 在注册页面填写姓名、电子邮箱和独立强密码，创建首个管理员。首个注册者拥有管理权限，注册入口随后关闭。请先完成初始化，再向其他设备开放访问。远程访问时使用 HTTPS 并限制访问来源。
3. 在网页中添加数据库服务器和存储位置。为源库创建专用账号，只授予数据库引擎和备份任务要求的权限。数据库密码、SSH 私钥和存储凭据在网页中配置。

## 备份与恢复

- 新建本地存储时，填写容器内路径 `/data/backups`。该目录位于飞牛私有应用数据中。正式使用时可添加单独的远端存储，以免 NAS 故障同时影响应用和本地备份。
- 先执行一次手动备份，再恢复到单独的兼容测试库并核对数据，随后设置定时任务与保留周期。Databasement 处理数据库内容，应用附件和配置需另外备份。
- `/var/apps/databasement/var` 保存应用 SQLite 数据库、本地备份和首次启动生成的 `.app-key`。此密钥用于解密已保存的连接凭据，并在启用加密备份时作为默认密钥。迁移或升级前停用定时任务，等正在运行的任务完成，停止应用后私密备份整个目录，包括 `.app-key`。将密钥的副本与快照分别妥善保管。卸载向导默认保留应用数据。

## 本地构建

```bash
./apps/databasement/update_databasement.sh --arch x86 1.12.2
./apps/databasement/update_databasement.sh --arch arm 1.12.2
```

省略版本时，脚本查询上游最新正式发行版本。生成的安装包位于 `dist/`。

[上游项目](https://github.com/David-Crty/databasement) · [官方 Docker 文档](https://github.com/David-Crty/databasement/blob/v1.12.2/docs/docs/self-hosting/docker.md) · [官方图标](https://github.com/David-Crty/databasement/blob/v1.12.2/public/favicon.svg) · [MIT 许可](https://github.com/David-Crty/databasement/blob/v1.12.2/LICENSE)
