自动构建的 fnOS 安装包

- 基于 [fnOS Apps Store v${VERSION}](https://github.com/conversun/fnos-store/releases/tag/v${VERSION})
- 平台: fnOS
- 入口为飞牛桌面统一网关${REVISION_NOTE}

### fnOS 1.2.1202 上的安装与升级

- 1.9.16 起，飞牛报告未签名且提供有效指纹时，可在商店核对应用、版本和指纹，明确接受风险后继续本次安装或升级。确认不会为安装包补签。
- 指纹缺失、签名校验异常或系统拒绝时，请通过系统应用中心核查。
- 如果旧版商店内的自更新无法完成，请下载对应架构的 FPK，在飞牛系统应用中心覆盖升级并保留应用数据。
- 应用目录兼容多个服务端口和向导端口变量。

${CHANGELOG}
**国内镜像**:
- [${FILE_PREFIX}_${FPK_VERSION}_x86.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
- [${FILE_PREFIX}_${FPK_VERSION}_arm.fpk](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_arm.fpk)
