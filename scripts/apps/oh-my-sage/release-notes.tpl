自动构建的 fnOS 安装包

- 基于官方 [Oh My Sage v${VERSION}](https://github.com/allocnode/oh-my-sage/releases/tag/v${VERSION}) NAS 镜像，支持 fnOS x86 与 ARM。
- 使用同版本 Oh My Sage 桌面客户端连接，默认端口为 `${DEFAULT_PORT}/TCP`。在桌面端选择「安装到 NAS」→「导入 Compose 文件」生成一次性配对码，将同一私有 IPv4 和配对码填入 FPK 安装向导。应用启动后回到桌面客户端设置访问密码。
- 请只在可信的局域网使用明文 HTTP 服务。[完整安装步骤](https://github.com/conversun/fnos-apps/blob/main/apps/oh-my-sage/README.md)${REVISION_NOTE}
${CHANGELOG}
**国内镜像**

- [${FILE_PREFIX}_${FPK_VERSION}_x86.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
- [${FILE_PREFIX}_${FPK_VERSION}_arm.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_arm.fpk)
