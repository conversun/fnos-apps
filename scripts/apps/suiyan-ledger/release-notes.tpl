随言记账 ${VERSION} — 上游原生 FPK 直通发布

- [上游项目](https://github.com/yanghy949/suiyan-ledger) · [上游 Release](https://github.com/yanghy949/suiyan-ledger/releases/tag/v${VERSION})
- 自然语言与手动记账、多账本、微信 Claw / QQ Bot、账单图表及 Excel 导入导出。
- 支持 x86，需 fnOS 0.9.0 或更新版本及官方 Python 3.12 / Node.js v22 运行时。
- 飞牛桌面入口 `/app/com-suiyan-ledger/`，Unix Socket 网关模式，无独立 TCP 端口。
- 直接分发开发者发布的 FPK，保留包内程序、生命周期、权限和数据目录。签名状态及校验清单见上游 Release。
- 首次打开设置管理员密码与模型服务。数据保存在本机；必要对话内容会发送到用户配置的模型及渠道服务。

${REVISION_NOTE}

${CHANGELOG}

**下载**：
- [${FILE_PREFIX}_${FPK_VERSION}_x86.fpk](https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
- [国内镜像](https://ghfast.top/https://github.com/conversun/fnos-apps/releases/download/${RELEASE_TAG}/${FILE_PREFIX}_${FPK_VERSION}_x86.fpk)
