# Backrest

Backrest 是 restic 的网页管理工具，可安排文件快照、检查存储库、管理保留周期并按需恢复文件。飞牛版使用上游 GHCR 镜像，支持 x86 和 ARM。安装时需让飞牛 Docker 能访问 GHCR。

## 安装与首次登录

1. 在应用中心安装并启动 Backrest，从飞牛桌面打开，或在可信局域网访问 `http://<NAS 地址>:19898`。如果应用中心分配了其他端口，使用实际端口。
2. 在首次设置页面创建管理员，设置独立强密码并保持认证开启。请先完成初始化，再向其他设备开放访问。远程访问时使用 HTTPS 并限制访问来源。
3. 在添加仓库时，为 restic 仓库设置并单独保存密码。远端存储请使用限定在目标仓库的凭据，在 Backrest 网页中填写。

## 备份源、仓库和恢复目录

在飞牛「文件管理 → 应用文件」中使用以下三个专用共享。容器以 Backrest 的飞牛应用用户运行。

| 飞牛共享 | 容器路径 | 用途 |
|---|---|---|
| `BackrestSource` | `/source` | 放入要备份的文件。应用只读挂载此共享。 |
| `BackrestRepos` | `/repos` | 本地 restic 仓库。新建仓库可使用 `/repos/nas`。 |
| `BackrestRestore` | `/restore` | 恢复输出。建议为每次恢复选择单独的子目录。 |

先用小文件试做一次快照，将文件恢复到 `/restore` 并核对内容，再启用定时任务。可将正式仓库放在远端存储，以免仓库与源共享同时受 NAS 故障影响。

仓库密码及远端存储凭据可能保存在应用配置中。请限制 `/var/apps/backrest/var` 的访问，将配置、仓库密码和恢复所需凭据私密保存，并在升级或卸载前备份应用数据和存储库。卸载向导默认保留应用数据，请在卸载前另存三个共享中的所需文件。

## 本地构建

```bash
./apps/backrest/update_backrest.sh --arch x86 1.15.1
./apps/backrest/update_backrest.sh --arch arm 1.15.1
```

省略版本时，脚本查询上游最新正式发行版本。生成的安装包位于 `dist/`。

[上游项目](https://github.com/garethgeorge/backrest) · [官方入门文档](https://github.com/garethgeorge/backrest/blob/v1.15.1/docs/src/introduction/getting-started.md) · [官方图标](https://github.com/garethgeorge/backrest/blob/v1.15.1/webui/assets/favicon.svg) · [GPL-3.0 许可](https://github.com/garethgeorge/backrest/blob/v1.15.1/LICENSE)
