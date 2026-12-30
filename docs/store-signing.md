# 商店 FPK 签名

仅对自有的 `fnos-apps-store` 使用开发者证书。上游直通包保留原作者的签名和文件。未签名包的风险确认不代表通过了签名校验。

1. 按[官方说明](https://developer.fnnas.com/docs/quick-started/app-signing/)在仓库外准备私钥和 CSR，仅向飞牛开发者中心上传 `developer.csr`。将平台签发的 `developer.crt` 放到配对的 `developer.key` 旁。私钥权限应为 `0600`。私钥不进入 Git、构建日志、GitHub 附件或 CI。
2. 在发布下一版商店前，将 `fnos-apps` 的 Actions 仓库变量 `FNOS_STORE_LOCAL_SIGNING` 设为 `true`。这会停止 CI 自动打包该商店，保留其他应用的原有发布流程。`fnos-store` 仍会发布两个架构的程序。
3. 在持有证书的机器上安装 [fnpack 1.3.4](https://developer.fnnas.com/docs/cli/fnpack/) 或兼容版本，准备好 `gh`、`jq`、OpenSSL 和 `shasum`，发布时还需要 `sha256sum` 和 `envsubst`。先核对当前提交中的商店打包文件，再从仓库根目录运行以下命令。选择支持统一网关的已发布版本（1.9.11 起），已有同名发行时追加未使用的修订号，例如 `r1`。

```bash
export FNOS_SIGNING_DIR="$HOME/.config/fnos-signing/实际目录"
export FNPACK="/绝对路径/fnpack"
bash scripts/sign-store.sh 1.9.16 r1
```

脚本核对程序与 GitHub 发行附件的 SHA-256，调用官方工具签名，核对内嵌证书和包结构。任一架构失败都会停止，不会改用未签名包。成功后两份文件位于 `dist/fnos-apps-store_1.9.16-r1/`。

4. 在目标系统确认应用中心返回 `verified` 且无需确认，验证首次安装和保留数据升级。只有平台能确认账号归属和证书吊销状态。验证完成后使用仓库发布脚本发布，核对附件及线上目录。

```bash
set -e
export VERSION=1.9.16 FPK_VERSION=1.9.16-r1 FILE_PREFIX=fnos-apps-store
export RELEASE_TAG="$FILE_PREFIX/v$FPK_VERSION" REVISION_NOTE="" CHANGELOG="商店签名修订版。"
notes=$(envsubst < scripts/apps/fnos-apps-store/release-notes.tpl)
bash scripts/ci/publish-fpks.sh "$RELEASE_TAG" "fnOS Apps $FPK_VERSION" "$notes" \
  "dist/${FILE_PREFIX}_${FPK_VERSION}/"*.fpk
gh workflow run update-apps-json.yml --ref main
```
