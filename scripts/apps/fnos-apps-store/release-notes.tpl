自动构建的 fnOS 安装包

- 基于 [fnOS Apps Store v${VERSION}](https://github.com/conversun/fnos-store/releases/tag/v${VERSION})
- 平台: fnOS
- 默认端口: ${DEFAULT_PORT}${REVISION_NOTE}

### fnOS 1.2.1202 上的安装与升级

- 当飞牛要求确认 FPK 签名风险时，商店会提供下载入口，由系统应用中心完成确认。
- 如果旧版商店内的自更新无法完成，请下载对应架构的 FPK，在飞牛系统应用中心覆盖升级并保留应用数据。
- 应用目录兼容多个服务端口和向导端口变量。

${CHANGELOG}
**国内镜像**:
- [${FILE_PREFIX}_${FPK_VERSION}_x86.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
- [${FILE_PREFIX}_${FPK_VERSION}_arm.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_arm.fpk)
