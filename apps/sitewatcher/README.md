# SiteWatcher

SiteWatcher 可监控网站可用性、响应时间、HTTPS 证书和域名到期时间，并通过电子邮件或 Telegram 发送告警。飞牛版运行官方镜像中的 Web 和后台监控进程，两者共用 `${TRIM_PKGVAR}/data` 下的 SQLite 数据库。

## 安装和首次登录

1. 在安装向导中填写浏览器实际使用的 NAS 主机名或 IP，例如 `nas.example.com`、`192.168.1.10` 或 `[2001:db8::10]`。只填写地址，省略协议、端口和路径。
2. 启动应用。在飞牛 Docker 中找到 `sitewatcher` 容器，打开它的交互终端（例如 `/bin/sh`），执行 `sitewatcher setup`。有 Docker 操作权限的用户也可在 NAS 的 SSH 交互终端执行 `docker exec -it sitewatcher sitewatcher setup`。
3. 按提示输入用户名和密码并确认密码。上游命令需要交互终端来隐藏密码输入，只需为新数据库运行一次。
4. 打开 `http://<向导中填写的地址>:8080` 并登录。如果飞牛为应用分配了其他端口，使用实际端口。

Web 可以在创建账号前启动，此时打开工作区会跳转至登录页。应用只接受安装时填写的地址和容器回环地址。通过不同地址打开飞牛桌面时，使用上述 URL 直接访问 SiteWatcher，否则可能收到 HTTP 400。更换 NAS 地址时，可保留应用数据后重新安装并填写新地址。首次安装使用局域网 HTTP。

## 数据与构建

卸载时默认保留数据。备份前先停止应用，再复制 `${TRIM_PKGVAR}/data` 整个目录，包含数据库和 Web 密钥。

当前安装包固定使用官方 GHCR 已发布的 0.4.0 镜像索引，拉取镜像需要能访问 GHCR。上游手动发布镜像，飞牛构建只接受当前固定版本。更新时需核实新镜像包含 x86 和 ARM，再一起更新 `scripts/apps/sitewatcher/meta.env` 中的版本和镜像摘要。

```bash
./apps/sitewatcher/update_sitewatcher.sh --arch x86 0.4.0
./apps/sitewatcher/update_sitewatcher.sh --arch arm 0.4.0
```

[上游项目](https://github.com/NikKurkov/sitewatcher) · [使用指南](https://github.com/NikKurkov/sitewatcher/blob/3ec2113e35291b5b9043d07358f559db1de3e632/docs/usage.en.md) · [MIT 许可](https://github.com/NikKurkov/sitewatcher/blob/3ec2113e35291b5b9043d07358f559db1de3e632/LICENSE)
