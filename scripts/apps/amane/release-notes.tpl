自动构建的 fnOS 安装包

- 基于 [Amane ${VERSION}](https://github.com/sqzw-x/amane/releases/tag/v${VERSION}) 官方 GHCR 镜像。
- 飞牛 x86 和 ARM 默认端口为 ${DEFAULT_PORT}${REVISION_NOTE}。
- 首次启动后，从飞牛 Docker 的 `amane` 容器日志取得 API Token 并登录。请妥善保管 Token，远程访问使用 HTTPS。
- 如需扫描和整理媒体，将影片放到飞牛「应用文件 → Amane」，然后在网页中添加 `/media` 或其子目录。
${CHANGELOG}
**国内镜像**

- [${FILE_PREFIX}_${FPK_VERSION}_x86.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
- [${FILE_PREFIX}_${FPK_VERSION}_arm.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_arm.fpk)
