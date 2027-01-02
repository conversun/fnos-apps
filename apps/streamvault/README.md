# 星舷录播（StreamVault）

[StreamVault](https://github.com/sadsaio/StreamVault) 是直播录制工作台，可以监控开播、自动录制与分片、管理和压制录像、处理弹幕字幕，并把录像归档到 OpenList。飞牛版使用官方 NAS 镜像，支持 x86 和 ARM。

## 使用

1. 在安装向导中设置至少 12 位的管理员密码。上游的初始密码是公开的，飞牛版会在服务启动前将其替换。
2. 从飞牛桌面打开，或访问 `http://<NAS 地址>:8765`，使用账号 `admin` 登录。
3. 录像保存在飞牛「文件管理 → 应用文件 → StreamVault」。

配置、任务数据库、登录凭据和日志保存在 `/var/apps/streamvault/var`，升级会保留。之后修改密码请到「设置 → NAS 访问保护」，重装时保留应用数据会沿用已保存的密码。

## 说明

- 从上游的 Docker 部署或桌面图标包迁移时，请先备份数据，再移除旧的 `streamvault` 容器和图标包，然后安装本应用。
- 官方 NAS 镜像不包含 B 站投稿组件，其他功能可正常使用。默认使用 CPU 压制。
- 请勿将端口直接暴露到公网。只录制你有权保存的内容。

## 本地构建

```bash
./apps/streamvault/update_streamvault.sh --arch x86 1.1.6
./apps/streamvault/update_streamvault.sh --arch arm 1.1.6
```

图标来自上游，随包附带 [MIT 许可](https://github.com/sadsaio/StreamVault/blob/main/LICENSE)。
