# SakuraMedia for fnOS

面向 NAS 与 115 / 光鸭网盘用户的成人影片（JAV / NSFW）私人影库后端服务（Docker + PostgreSQL 16）。

- **上游客户端与文档**: https://github.com/tinypinglite/sakuramedia
- **上游后端**: https://github.com/tinypinglite/sakuramediabe
- **在线体验 Demo**: https://tinypinglite.github.io/sakuramedia/demo/?lang=zh
- **Wiki 快速开始**: https://tinypinglite.github.io/sakuramedia/zh-CN/guide/quick-start
- **默认端口**: `38000`（容器内 `8000`）
- **登录账号**: `account`，初始密码在安装向导中设置
- **媒体目录**: 默认使用「应用文件 → SakuraMedia」，应用内路径为 `/mnt`；使用其他目录时需先为 `sakuramedia` 用户授权
- **匿名遥测**: 默认关闭，可在安装向导中开启
- **健康检查**: `GET /healthz`
