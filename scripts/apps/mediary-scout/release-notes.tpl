自动构建的 fnOS 安装包

- 基于 [巡影 Mediary ${VERSION}](https://github.com/fancydirty/mediary-scout/releases/tag/v${VERSION}) 官方镜像。
- 默认端口为 ${DEFAULT_PORT}${REVISION_NOTE}。
- 包含 PostgreSQL 16，升级由飞牛应用中心管理。升级和保留数据重装都沿用已保存的数据库凭据。
${CHANGELOG}
**国内镜像**

- [${FILE_PREFIX}_${FPK_VERSION}_x86.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
- [${FILE_PREFIX}_${FPK_VERSION}_arm.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_arm.fpk)
