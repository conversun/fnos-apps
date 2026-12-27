Sing-Box 官方 fnOS 安装包直通发布

- 直接采用 [Sing-Box](https://github.com/baozhididi/Sing-Box) 上游官方 FPK，未修改二进制或安装脚本
- Sing-Box 代理服务端 + 配置/订阅管理页 + 官方 Web 控制面板；默认端口 52333 / 52334 / 52778，安装时可改
- 配置文件在共享目录 `sing-box` 的 `config.json`；管理页支持编辑、校验、备份、重载与订阅导入
- 面板（原生 Web 控制面板）仅浏览器访问；手机端中继模式不转发面板端口，需用 Cloudflare Tunnel 反代

${CHANGELOG}

**国内镜像**:
- [${FILE_PREFIX}_${FPK_VERSION}_x86.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
- [${FILE_PREFIX}_${FPK_VERSION}_arm.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_arm.fpk)
