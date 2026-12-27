# Sing-Box（官方 fpk 直通）

[Sing-Box](https://github.com/baozhididi/Sing-Box) — 飞牛 fnOS 原生应用，Sing-Box 代理服务端 + 配置/订阅管理页 + 官方 Web 控制面板。

- **收录方式**: 官方 fpk 直通（字节一致，x86 + arm）
- **端口**: `52333`（SOCKS5）/ `52334`（混合代理）/ `52778`（面板与内置 API，仅本机）
- **安装向导**: 三个端口均可自定义
- **配置文件**: 共享目录 `sing-box` 下的 `config.json`，管理页可编辑、校验、备份与重载
- **订阅导入**: 支持 sing-box 配置、Clash/Mihomo、base64 节点列表与 ss/vmess/vless/trojan/hysteria2/tuic 链接
- **面板访问**: 原生控制面板仅浏览器访问；手机端中继模式不转发面板端口，需用 Cloudflare Tunnel 反代
