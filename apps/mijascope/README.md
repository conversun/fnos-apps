# MijaScope

MijaScope 是开源数据看板和 SQL 查询工具，通过只读连接访问 MySQL、MariaDB、PostgreSQL 和 SQLite。飞牛版使用官方 Docker 镜像，镜像和上游文档沿用 Mijhar 名称。

## 安装和访问

1. 在局域网使用时，在安装向导中留空访问地址。应用启动后，打开 `http://<NAS 的局域网地址>:8080` 并创建管理员账号。如果飞牛分配了其他端口，请使用实际端口。
2. 通过域名或远程访问时，在安装向导中填写浏览器使用的完整访问地址，例如 `https://bi.example.com`。如使用 HTTPS，请配置反向代理并保留原始 `Host` 请求头。设置地址后，应从该地址登录和修改数据。

账号、配置和加密密钥保存在套件数据目录，并挂载到容器的 `/var/lib/mijhar`。卸载时可以选择保留套件数据。PostgreSQL 连接需要配置容器环境变量，SQLite 还需将数据库文件挂载到容器。 [上游部署指南](https://github.com/XJOC/mijhar/blob/v2.20.2/docs/deploy/install.md)

## 本地构建

```bash
./apps/mijascope/update_mijascope.sh --arch x86 2.20.2
./apps/mijascope/update_mijascope.sh --arch arm 2.20.2
```

[上游项目](https://github.com/XJOC/mijhar) · [上游图标](https://github.com/XJOC/mijhar/blob/v2.20.2/frontend/public/favicon.svg) · [MIT 许可](https://github.com/XJOC/mijhar/blob/v2.20.2/LICENSE)
