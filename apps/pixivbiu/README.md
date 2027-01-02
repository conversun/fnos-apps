# PixivBiu

[PixivBiu](https://github.com/txperl/PixivBiu) 是开源的 Pixiv 浏览与下载工具，可以搜索、筛选、批量下载原图，也能按计划自动下载关注画师的新作。飞牛版使用官方 GHCR 镜像，支持 x86 和 ARM。

## 使用

1. 从飞牛桌面打开，或访问 `http://<NAS 地址>:4002`，按页面提示登录 Pixiv。
2. 如果网络无法直接访问 Pixiv，在 PixivBiu 的设置中填写代理。代理运行在 NAS 上时可填 `http://host.docker.internal:<端口>`，并确认代理允许局域网连接。

作品保存在飞牛「文件管理 → 应用文件 → PixivBiu」。登录信息、设置、下载记录和定时任务保存在 `/var/apps/pixivbiu/var`，升级会保留。

## 安全说明

PixivBiu 没有访问密码，所有能打开页面的设备共用同一个 Pixiv 登录状态。请只在可信局域网中使用，勿将端口直接暴露到公网。

容器端口为 4001。因 4001 已被本仓库的 Docsify 使用，飞牛版默认改用 4002。新版本通过飞牛应用中心更新，已关闭应用内的更新检查。

## 本地构建

```bash
./apps/pixivbiu/update_pixivbiu.sh --arch x86 3.3.0
./apps/pixivbiu/update_pixivbiu.sh --arch arm 3.3.0
```

图标来自上游桌面版，随包附带 [MIT 许可](https://github.com/txperl/PixivBiu/blob/master/LICENSE)。
