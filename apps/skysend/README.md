# SkySend

SkySend 可发送加密文件和笔记，限制有效期和下载次数，并生成链接让对方回传资料。飞牛版使用 Docker Hub 上的上游镜像，支持 x86 和 ARM。

## 配置 HTTPS 并安装

1. 为 SkySend 配置独立域名和受浏览器信任的 HTTPS 证书。反向代理转发到 `http://<NAS 地址>:13004`，保留目标域名并支持 WebSocket。HTTP 后端端口只应向代理和受信任的管理设备开放。
2. 在安装向导填写浏览器使用的 HTTPS 根地址，例如 `https://send.example.com`。域名和端口须与代理入口一致。该地址会作为 `BASE_URL`，用于生成链接和处理跨域请求。
3. 从填写的 HTTPS 地址打开 SkySend。浏览器的加密功能需要安全上下文。应用中心桌面入口用于检查 HTTP 后端的 `/api/health`。

在同一台 NAS 上直接运行 Caddy 时，配置示例为：

```caddy
send.example.com {
    reverse_proxy 127.0.0.1:13004
}
```

Caddy 运行在独立容器或另一台机器时，把代理目标改为该代理可以访问的 NAS 地址。若使用 Nginx，按上游文档转发 WebSocket 请求、关闭请求体缓冲，并让代理限额与 SkySend 默认的单次上传上限 2 GB 匹配。包采用上游默认的代理标头信任设置，反代后限流可能按代理地址合计。需要按客户端地址限流时，只向受信代理开放后端，再按上游说明配置 `TRUST_PROXY` 和 `TRUSTED_PROXIES`。

## 应用数据

- 数据库和配置位于 `/var/apps/skysend/var/data`，加密上传文件位于 `/var/apps/skysend/var/uploads`。两者需要成对备份。上传目录应由这一实例独占。
- 机密分享链接应仅发送给预期收件人。升级、迁移或卸载前先停止应用并备份两个目录。卸载向导默认保留数据。

## 本地构建

```bash
./apps/skysend/update_skysend.sh --arch x86 3.8.0
./apps/skysend/update_skysend.sh --arch arm 3.8.0
```

飞牛所用 PNG 图标来自上游 `docs/public/logo.svg`，仅调整输出尺寸。原件和许可证随包附于 `ui/licenses`。 [上游项目](https://github.com/Skyfay/SkySend) · [官方图标](https://github.com/Skyfay/SkySend/blob/v3.8.0/docs/public/logo.svg) · [AGPL-3.0 许可](https://github.com/Skyfay/SkySend/blob/v3.8.0/LICENSE) · [反向代理文档](https://docs.skysend.app/user-guide/self-hosting/reverse-proxy)
