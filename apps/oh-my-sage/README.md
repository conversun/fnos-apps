# Oh My Sage for fnOS

Oh My Sage 是米家极客版自动化工具。此套件运行官方 NAS 服务，使用官方 Windows、macOS 或 Linux 桌面客户端操作。服务端口为 `3790/TCP`。

## 首次安装与配对

1. 从与服务版本匹配的上游 Release 下载桌面客户端，并按 `SHA256SUMS` 校验安装包。[v0.8.1 安装包](https://github.com/allocnode/oh-my-sage/releases/tag/v0.8.1)
2. 在桌面客户端选择「安装到 NAS」→「导入 Compose 文件」。填写客户端能访问的 NAS 私有 IPv4 地址，将「新服务端口」设为 `3790`，保存 Compose 文件并展开「查看一次性配对码」。保留当前客户端页面。
3. 在飞牛应用中心安装 FPK，在安装向导中输入同一 IPv4 和桌面端生成的配对码。IP 必须属于 `10.0.0.0/8`、`172.16.0.0/12` 或 `192.168.0.0/16`，格式为单独的 IPv4 地址。配对码为每次安装新生成的 36 字符小写随机 UUID v4，含连字符。保存好的 Compose 文件仅用于生成这一配对计划。启动服务由 FPK 完成。
4. 等待套件启动，回到桌面客户端选择「服务已启动，设置访问密码」。密码须有 8 到 128 个字符，首尾不能有空格。首装配对码在服务启动后限时使用，完成配对后作废。请妥善保管访问密码，并在完成后删除临时保存的 Compose 文件。
5. 在客户端登录中国大陆米家账号，确认家庭与已开启极客版的主中枢。其他电脑可通过「已经安装过，手动连接」输入 `NAS_IP:3790` 和访问密码，也可从已连接的桌面客户端发出一次性邀请。

如果已经单独生成了随机 UUID v4，可在桌面客户端选择「已经安装过，手动连接」→「高级选项」→「使用一次性配对码」，并填入服务地址与该码。该流程使用连接令牌，可以在桌面客户端勾选「记住连接」。如需从首装时设置长期访问密码，请按上面的桌面客户端配对流程操作。

NAS 提供 MCP 服务与客户端配对接口。端口仅绑定安装时选择的 NAS IPv4。连接使用明文 HTTP，请只在可信的局域网使用，禁止向公网转发。请通过桌面客户端操作，浏览器打开 `3790` 端口没有管理页面。

## 数据与重装

在 fnOS 1.2.1202 上，卸载套件后 Docker 仍保留两个项目卷。`oh-my-sage_oh-my-sage-state` 保存配对状态和历史记录，`oh-my-sage_oh-my-sage-account` 保存米家授权。升级或迁移前请备份两个卷并妥善保管。

重装时如果沿用已配对的卷，请在桌面客户端使用原访问密码连接。若要彻底清除数据，请在卸载后核对卷名和备份，再从 Docker 中删除这两个卷。删除会丢失授权、配对和历史记录。

如果 NAS 无法拉取 GHCR 镜像，可从同版本 Release 下载并校验对应架构的离线镜像，在 NAS Docker 管理器导入后安装 FPK。[上游桌面和 NAS 文档](https://github.com/allocnode/oh-my-sage/blob/v0.8.1/docs/desktop.md)

## 本地打包

```bash
cd apps/oh-my-sage
bash update_oh-my-sage.sh --arch x86 0.8.1
bash update_oh-my-sage.sh --arch arm 0.8.1
```

省略版本时查询上游最新稳定发布。设置 `OUTPUT_DIR` 可指定 FPK 的输出目录。CI 随上游稳定版本构建两种架构的 FPK。

图标来自 [Oh My Sage 桌面客户端](https://github.com/allocnode/oh-my-sage/tree/v0.8.1/apps/desktop/src-tauri/icons)，随包附带 [MIT 许可](fnos/ui/licenses/MIT.txt)。
