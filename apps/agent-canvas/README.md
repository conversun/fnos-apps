# OpenHands Agent Canvas

[Agent Canvas](https://github.com/OpenHands/OpenHands) 是 OpenHands 的网页工作台，可以同时运行多个 AI 编程会话，并通过 ACP 使用 Claude Code、Codex、OpenCode 等智能体。飞牛版使用官方 GHCR 镜像，支持 x86 和 ARM。

## 安装与首次使用

1. 安装前确认 Docker 所在存储空间至少有 12 GB 可用。镜像下载约 1.7 GB，解压后约 5 GB。
2. 在安装向导设置 16–128 位访问密钥。
3. 从飞牛桌面打开，或访问 `http://<NAS 地址>:8830/canvas`。首次启动约需 1 分钟。
4. 在密钥提示中输入安装时设置的访问密钥。它与模型服务商的 API Key 不同，后者在「Settings → LLM」中配置。

## 项目和数据

- 项目放在飞牛「文件管理 → 应用文件 → AgentCanvas」，容器内路径为 `/projects`。智能体对该目录有读写权限。
- 会话、设置、加密密钥和自动化任务保存在 `/var/apps/agent-canvas/var/openhands`，智能体的登录信息和命令行配置保存在 `/var/apps/agent-canvas/var/home`。升级会保留，备份时请一并备份。

## 安全说明

- 智能体能在容器内执行任意命令。应用没有使用特权模式，也没有挂载 Docker 接口，只能访问上面列出的目录和容器能到达的网络（包括局域网）。
- 所有知道访问密钥的人共用同一个实例。请勿将端口直接暴露到公网。
- 访问密钥通过容器环境传入，具有飞牛 Docker 管理权限的用户可以查看。
- 安装包默认关闭上游的使用统计。

## 本地构建

```bash
./apps/agent-canvas/update_agent-canvas.sh --arch x86 1.60.0
./apps/agent-canvas/update_agent-canvas.sh --arch arm 1.60.0
```

图标来自上游桌面版，随包附带 [MIT 许可](https://github.com/OpenHands/OpenHands/blob/main/LICENSE)。[官方 Docker 说明](https://docs.openhands.dev/openhands/usage/agent-canvas/backend-setup/docker)
