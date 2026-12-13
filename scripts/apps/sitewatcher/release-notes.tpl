自动构建的 fnOS 安装包

- 基于 SiteWatcher ${VERSION} 官方 GHCR 镜像
- 默认端口 ${DEFAULT_PORT}${REVISION_NOTE}
- 安装时填写浏览器访问 NAS 所用的主机名或 IP
- 首次启动后在飞牛 Docker 的 `sitewatcher` 容器交互终端运行 `sitewatcher setup` 创建账号
${CHANGELOG}
**国内镜像**
- [${FILE_PREFIX}_${FPK_VERSION}_x86.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
- [${FILE_PREFIX}_${FPK_VERSION}_arm.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_arm.fpk)
