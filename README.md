# fnOS Apps

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
![Apps](https://img.shields.io/badge/apps-208-2ea44f)
![Platform](https://img.shields.io/badge/fnOS-third--party-orange)

面向飞牛 fnOS 的第三方应用打包仓库。自动跟踪上游版本，构建可直接安装的 `.fpk` 包。

> ⭐️ 如果觉得本项目对你有帮助，请右上角点个 Star！

## 应用一览

> 💡 安装 [fnOS Apps 应用中心](https://github.com/conversun/fnos-apps/releases?q=fnos-apps-store) 后，可查看适合当前 NAS 架构的应用并管理安装与更新。另有 [发现页应用](#发现页应用) 可从原作者处下载。

### 📦 应用中心

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/fnos-apps-store/fnos/ICON.PNG" width="28"> | **fnOS Apps** | 飞牛网关 | 第三方应用中心，一键安装与更新，支持中英文和原生 / Docker 类型标记 | [GitHub](https://github.com/conversun/fnos-store) | [Release][r-store] |

### 🤖 AI

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/copaw/fnos/ICON.PNG" width="28"> | **CoPaw** | `8088` | 基于 AgentScope 的个人 AI 助手工作站，支持多渠道聊天、本地大模型和定时任务 | [GitHub](https://github.com/agentscope-ai/CoPaw) | [Release][r-copaw] |
| <img src="apps/arcreel/fnos/ICON.PNG" width="28"> | **ArcReel** | `1241` | Agent 驱动的 AI 视频创作工作台，安装时设置管理员密码 | [GitHub](https://github.com/ArcReel/ArcReel) | [Release][r-arcreel] |
| <img src="apps/agent-canvas/fnos/ICON.PNG" width="28"> | **[OpenHands Agent Canvas](apps/agent-canvas/README.md)** | `8830` | 在网页中并行运行 OpenHands、Claude Code、Codex 等编程智能体，支持定时自动化 | [GitHub](https://github.com/OpenHands/OpenHands) | [Release](https://github.com/conversun/fnos-apps/releases?q=agent-canvas) |
| <img src="apps/hermes-agent/fnos/ICON.PNG" width="28"> | **Hermes Agent** | `9119` | 支持工具、记忆和多渠道接入的 AI Agent，提供带密码登录的仪表板 | [GitHub](https://github.com/NousResearch/hermes-agent) | [Release][r-hermes-agent] |
| <img src="apps/deepseek-harness/fnos/ICON.PNG" width="28"> | **DeepSeek Harness** | `28000` | 官方双架构 iframe FPK，保留 `dsh` 标识；依赖 Node.js 24 与 Bun，管理面板 `28001` | [GitHub](https://github.com/techysy/deepseek-harness-fnos) | [Release][r-deepseek-harness] |
| <img src="apps/cowagent/fnos/ICON.PNG" width="28"> | **CowAgent** | `9899` | AI 超级助手，支持微信/飞书/钉钉/QQ/Web 等多平台接入，基于大语言模型的智能对话 | [GitHub](https://github.com/zhayujie/CowAgent) | [Release][r-cowagent] |
| <img src="apps/zeroclaw/fnos/ICON.PNG" width="28"> | **ZeroClaw** | `42617` | 轻量级 AI 智能体运行时，Rust 编写，<5MB 内存占用 | [GitHub](https://github.com/zeroclaw-labs/zeroclaw) | [Release][r-zeroclaw] |
| <img src="apps/picoclaw/fnos/ICON.PNG" width="28"> | **PicoClaw** | `18800` | 超轻量 AI 智能体框架，Go 编写，10MB 内存占用，WebUI 端口 18800（网关 18790） | [GitHub](https://github.com/sipeed/picoclaw) | [Release][r-picoclaw] |
| <img src="apps/nanobot/fnos/ICON.PNG" width="28"> | **Nanobot** | `18780` | 超轻量 AI 智能体，Web 管理面板，默认账号 `admin/nanobot` | [GitHub](https://github.com/HKUDS/nanobot) | [Release][r-nanobot] |
| <img src="apps/localai/fnos/ICON.PNG" width="28"> | **LocalAI** | `8185` | 本地 AI 推理，兼容 OpenAI API | [官网](https://localai.io) | [Release][r-localai] |
| <img src="apps/librechat/fnos/ICON.PNG" width="28"> | **LibreChat** | `3085` | AI 聊天界面，支持多模型 | [官网](https://librechat.ai) | [Release][r-librechat] |
| <img src="apps/open-webui/fnos/ICON.PNG" width="28"> | **Open WebUI** | `8080` | AI 聊天界面，支持多模型对话 | [GitHub](https://github.com/open-webui/open-webui) | [Release][r-openwebui] |
| <img src="apps/ollama/fnos/ICON.PNG" width="28"> | **Ollama** | `11434` | 本地大语言模型运行引擎 | [官网](https://ollama.com) | [Release][r-ollama] |
| <img src="apps/maxkb/fnos/ICON.PNG" width="28"> | **MaxKB** | `8083` | AI 知识库问答系统，支持 RAG 和多模型对接 | [GitHub](https://github.com/1Panel-dev/MaxKB) | [Release][r-maxkb] |
| <img src="apps/qwenpaw/fnos/ICON.PNG" width="28"> | **QwenPaw** | `8088` | AgentScope 团队出品的自托管个人 AI 助手，多通道接入、定时任务与本地模型 | [GitHub](https://github.com/agentscope-ai/QwenPaw) | [Release][r-qwenpaw] |
| <img src="apps/astrbot/fnos/ICON.PNG" width="28"> | **[AstrBot](apps/astrbot/README.md)** | `6185` | 多平台聊天机器人，支持大语言模型和插件扩展 | [GitHub](https://github.com/AstrBotDevs/AstrBot) | [Release](https://github.com/conversun/fnos-apps/releases?q=astrbot) |
| <img src="apps/next-ai-draw-io/fnos/ICON.PNG" width="28"> | **[Next AI Draw.io](apps/next-ai-draw-io/README.md)** | `3007` | 通过自然语言生成和编辑 draw.io 图表 | [GitHub](https://github.com/chadkunsman/next-ai-draw-io) | [Release](https://github.com/conversun/fnos-apps/releases?q=next-ai-draw-io) |

### 🎬 媒体服务

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/plex/fnos/ICON.PNG" width="28"> | **Plex** | `32400` | 媒体服务器，支持硬件转码 | [官网](https://www.plex.tv) | [Release][r-plex] |
| <img src="apps/emby/fnos/ICON.PNG" width="28"> | **Emby** | `8096` | 媒体管理与流式传输 | [官网](https://emby.media) | [Release][r-emby] |
| <img src="apps/jellyfin/fnos/ICON.PNG" width="28"> | **Jellyfin** | `8097` | 开源媒体系统，内置 FFmpeg | [官网](https://jellyfin.org) | [Release][r-jellyfin] |
| <img src="apps/amane/fnos/ICON.PNG" width="28"> | **[Amane](apps/amane/README.md)** | `18008` | 私人影库，多源刮削影片信息，为 Emby 和 Jellyfin 生成 NFO 与海报 | [GitHub](https://github.com/sqzw-x/amane) | [Release](https://github.com/conversun/fnos-apps/releases?q=amane) |
| <img src="apps/m3u-studio/fnos/ICON.PNG" width="28"> | **M3U Studio** | `8324` | IPTV 频道列表、台标和 EPG 编辑器，持久保存频道与账号数据 | [GitHub](https://github.com/cachemiao/m3u-studio) | [Release][r-m3u-studio] |
| <img src="apps/gaps-2/fnos/ICON.PNG" width="28"> | **GAPS-2** | `4277` | 媒体库缺失影片扫描，保留加密配置与密钥；上游镜像仅支持 x86 | [GitHub](https://github.com/primetime43/GAPS-2) | [Release][r-gaps-2] |
| <img src="apps/fnysfd/fnos/ICON.PNG" width="28"> | **fnysfd** | `28006` | 飞牛影视原生反代服务，代理端口 `28005`；仅支持 x86，ARM 上游程序尚不兼容 | [GitHub](https://github.com/544849412/fnysfd) | [Release][r-fnysfd] |
| <img src="apps/faststrm/fnos/ICON.PNG" width="28"> | **FastStrm** | `8090` | 115 STRM 管理与直链代理，官方双架构 FPK；首次使用创建管理员，可选 Emby 反代默认关闭 | [GitHub](https://github.com/wabisabi926/faststrm) | [Release][r-faststrm] |
| <img src="apps/navidrome/fnos/ICON.PNG" width="28"> | **Navidrome** | `4533` | 音乐流媒体服务器 | [官网](https://www.navidrome.org) | [Release][r-navidrome] |
| <img src="apps/koel/fnos/ICON.PNG" width="28"> | **Koel** | `8060` | 个人音乐流媒体，默认账号 `admin@koel.dev/KoelIsCool` | [GitHub](https://github.com/koel/koel) | [Release][r-koel] |
| <img src="apps/immich/fnos/ICON.PNG" width="28"> | **Immich** | `2283` | 自托管照片/视频备份，支持人脸识别 | [GitHub](https://github.com/immich-app/immich) | [Release][r-immich] |
| <img src="apps/kavita/fnos/ICON.PNG" width="28"> | **Kavita** | `5000` | 漫画/电子书阅读 | [GitHub](https://github.com/Kareadita/Kavita) | [Release][r-kavita] |
| <img src="apps/tinymediamanager/fnos/ICON.PNG" width="28"> | **tinyMediaManager** | `5800` | 影视元数据管理 | [官网](https://www.tinymediamanager.org) | [Release][r-tmm] |
| <img src="apps/metatube/fnos/ICON.PNG" width="28"> | **MetaTube** | `8091` | JAV 元数据刮削服务器，搭配 Emby/Jellyfin 使用，内置 20+ 数据源 | [GitHub](https://github.com/metatube-community/metatube-sdk-go) | [Release][r-metatube] |
| <img src="apps/photoprism/fnos/ICON.PNG" width="28"> | **PhotoPrism** | `2342` | AI 驱动的照片管理 | [官网](https://photoprism.app) | [Release][r-photoprism] |
| <img src="apps/jellyseerr/fnos/ICON.PNG" width="28"> | **Jellyseerr** | `5055` | Jellyfin/Plex 媒体请求管理 | [GitHub](https://github.com/Fallenbagel/jellyseerr) | [Release][r-jellyseerr] |
| <img src="apps/tautulli/fnos/ICON.PNG" width="28"> | **Tautulli** | `8181` | Plex 使用统计与监控 | [官网](https://tautulli.com) | [Release][r-tautulli] |
| <img src="apps/seerr/fnos/ICON.PNG" width="28"> | **Seerr** | `5055` | Overseerr 社区分支，媒体请求管理 | [GitHub](https://github.com/seerr-team/seerr) | [Release][r-seerr] |
| <img src="apps/ente/fnos/ICON.PNG" width="28"> | **Ente** | `8510` | 端到端加密照片备份 | [官网](https://ente.io) | [Release][r-ente] |
| <img src="apps/sunshine/fnos/ICON.PNG" width="28"> | **Sunshine** | `47990` | 游戏串流服务器，配合 Moonlight 使用 | [GitHub](https://github.com/LizardByte/Sunshine) | [Release][r-sunshine] |
| <img src="apps/frigate/fnos/ICON.PNG" width="28"> | **Frigate** | `8971` | AI 视频监控，支持实时物体检测 | [官网](https://frigate.video) | [Release][r-frigate] |
| <img src="apps/komga/fnos/ICON.PNG" width="28"> | **Komga** | `25600` | 漫画/电子书媒体服务器，支持 OPDS | [GitHub](https://github.com/gotson/komga) | [Release][r-komga] |
| <img src="apps/koodo-reader/fnos/ICON.PNG" width="28"> | **Koodo Reader** | `8930` | 现代电子书管理器与阅读器 | [GitHub](https://github.com/koodo-reader/koodo-reader) | [Release][r-koodo] |
| <img src="apps/jellystat/fnos/ICON.PNG" width="28"> | **Jellystat** | `3004` | Jellyfin 使用统计与分析 | [GitHub](https://github.com/CyferShepard/Jellystat) | [Release][r-jellystat] |
| <img src="apps/ombi/fnos/ICON.PNG" width="28"> | **Ombi** | `3579` | 媒体请求与用户管理 | [GitHub](https://github.com/Ombi-app/Ombi) | [Release][r-ombi] |
| <img src="apps/wizarr/fnos/ICON.PNG" width="28"> | **Wizarr** | `5690` | Plex/Jellyfin 用户邀请管理 | [GitHub](https://github.com/wizarrrr/wizarr) | [Release][r-wizarr] |
| <img src="apps/medusa/fnos/ICON.PNG" width="28"> | **Medusa** | `8081` | 电视剧自动下载管理 | [GitHub](https://github.com/pymedusa/Medusa) | [Release][r-medusa] |
| <img src="apps/bililive-go/fnos/ICON.PNG" width="28"> | **Bililive-go** | `8680` | 多平台直播录制工具，支持 Bilibili、斗鱼、虎牙等 | [GitHub](https://github.com/hr3lxphr6j/bililive-go) | [Release](https://github.com/conversun/fnos-apps/releases?q=bililive-go) |
| <img src="apps/handbrake/fnos/ICON.PNG" width="28"> | **HandBrake** | `5800` | 开源视频转码工具，支持 GPU 硬件加速 | [GitHub](https://github.com/jlesage/docker-handbrake) | [Release][r-handbrake] |
| <img src="apps/suwayomi/fnos/ICON.PNG" width="28"> | **Suwayomi** | `4567` | 免费开源漫画阅读服务器，支持多来源扩展 | [GitHub](https://github.com/Suwayomi/Suwayomi-Server) | [Release][r-suwayomi] |
| <img src="apps/lyranest/fnos/ICON.PNG" width="28"> | **LyraNest** | `8080` | 律巢音乐：自托管多端音乐服务，共享曲库/歌单/播放队列，支持歌词偏移与离线下载 | [GitHub](https://github.com/WHWgogogo/LyraNest) | [Release][r-lyranest] |
| <img src="apps/miair-next/fnos/ICON.PNG" width="28"> | **MiAir Next** | `8300` | 将小米小爱音箱转换为 DLNA 渲染器与 AirPlay 接收器，含 Web 管理后台 | [GitHub](https://github.com/deerwan/miair-next) | [Release][r-miair-next] |
| <img src="apps/fntv-plus/fnos/ICON.PNG" width="28"> | **Fntv-Plus** | `22350` | 飞牛影视网页端增强（官方 fpk 直通）：海报墙/B站弹幕/豆瓣·Trakt 同步/跳片头，反代注入、卸载还原 | [GitHub](https://github.com/YDMY007/Fntv-Plus-fpk) | [Release][r-fntv-plus] |
| <img src="apps/foldergram/fnos/ICON.PNG" width="28"> | **[Foldergram](apps/foldergram/README.md)** | `4141` | 使用只读照片目录浏览本地相册和视频，支持接入 Immich | [GitHub](https://github.com/foldergram/foldergram) | [Release](https://github.com/conversun/fnos-apps/releases?q=foldergram) |
| <img src="apps/pixivbiu/fnos/ICON.PNG" width="28"> | **[PixivBiu](apps/pixivbiu/README.md)** | `4002` | Pixiv 浏览与下载工具，支持搜索筛选、原图批量下载和定时下载 | [GitHub](https://github.com/txperl/PixivBiu) | [Release](https://github.com/conversun/fnos-apps/releases?q=pixivbiu) |
| <img src="apps/melody-hub/fnos/ICON.PNG" width="28"> | **[MelodyHub](apps/melody-hub/README.md)** | `3006` | 聚合音乐搜索、下载与歌曲管理（仅 x86） | [GitHub](https://github.com/gefl24/melody-hub) | [Release](https://github.com/conversun/fnos-apps/releases?q=melody-hub) |
| <img src="apps/songloft/fnos/ICON.PNG" width="28"> | **[Songloft](apps/songloft/README.md)** | `58091` | 管理本地音乐并通过浏览器播放 | [GitHub](https://github.com/songloft-org/songloft) | [Release](https://github.com/conversun/fnos-apps/releases?q=songloft) |
| <img src="apps/vibenvr/fnos/ICON.PNG" width="28"> | **[VibeNVR](apps/vibenvr/README.md)** | `8087` | 管理网络摄像头与录像，支持硬件加速转码（仅 x86） | [GitHub](https://github.com/spupuz/VibeNVR) | [Release](https://github.com/conversun/fnos-apps/releases?q=vibenvr) |
| <img src="apps/sakuramedia/fnos/ICON.PNG" width="28"> | **[SakuraMedia](apps/sakuramedia/README.md)** | `38000` | 成人影片（JAV / NSFW）私人影库，支持本地与 115 / 光鸭网盘、元数据刮削和 STRM 导出 | [GitHub](https://github.com/tinypinglite/sakuramedia) | [Release](https://github.com/conversun/fnos-apps/releases?q=sakuramedia) |
| <img src="apps/mediary-scout/fnos/ICON.PNG" width="28"> | **[巡影 Mediary](apps/mediary-scout/README.md)** | `3300` | 把多个网盘中的影视整理成私人片库，支持按季追更、AI 助手和 Emby 兼容播放器 | [GitHub](https://github.com/fancydirty/mediary-scout) | [Release](https://github.com/conversun/fnos-apps/releases?q=mediary-scout) |
| <img src="apps/streamvault/fnos/ICON.PNG" width="28"> | **[星舷录播](apps/streamvault/README.md)** | `8765` | 直播监控与自动录制，支持压制、弹幕字幕和 OpenList 云归档，安装时设置管理员密码 | [GitHub](https://github.com/sadsaio/StreamVault) | [Release](https://github.com/conversun/fnos-apps/releases?q=streamvault) |

### ⬇️ 下载工具

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/qbittorrent/fnos/ICON.PNG" width="28"> | **qBittorrent** | `8085` | BitTorrent 客户端，默认账号 `admin/adminadmin` | [官网](https://www.qbittorrent.org) | [Release][r-qb] |
| <img src="apps/transmission/fnos/ICON.PNG" width="28"> | **Transmission** | `9091` | 轻量级 BitTorrent 客户端 | [官网](https://transmissionbt.com) | [Release][r-transmission] |
| <img src="apps/aria2-next/fnos/ICON.PNG" width="28"> | **Aria2 Next** | `6800` | 活跃维护的 aria2 分支下载引擎（RPC，无内置网页，配 AriaNg 使用） | [GitHub](https://github.com/AnInsomniacy/aria2-next) | [Release][r-aria2-next] |
| <img src="apps/gopeed/fnos/ICON.PNG" width="28"> | **Gopeed** | `9999` | 高速下载器，支持 HTTP/BT/Magnet | [官网](https://gopeed.com) | [Release][r-gopeed] |
| <img src="apps/metube/fnos/ICON.PNG" width="28"> | **MeTube** | `8281` | 网页版 yt-dlp：粘链接即下，支持上千站点 | [GitHub](https://github.com/alexta69/metube) | [Release][r-metube] |
| <img src="apps/syncthing/fnos/ICON.PNG" width="28"> | **Syncthing** | `8384` | 文件同步工具，P2P 架构 | [官网](https://syncthing.net) | [Release][r-syncthing] |
| <img src="apps/alist/fnos/ICON.PNG" width="28"> | **Alist** | `5246` | 网盘聚合工具，挂载阿里云盘/百度盘等 | [GitHub](https://github.com/AlistGo/alist) | [Release][r-alist] |
| <img src="apps/rclone/fnos/ICON.PNG" width="28"> | **Rclone** | `5572` | 云存储同步工具，支持 50+ 存储后端 | [官网](https://rclone.org) | [Release][r-rclone] |
| <img src="apps/cloudreve/fnos/ICON.PNG" width="28"> | **Cloudreve** | `5212` | 国产云盘系统 | [官网](https://cloudreve.org) | [Release][r-cloudreve] |
| <img src="apps/cloudreve-v4/fnos/ICON.PNG" width="28"> | **Cloudreve V4** | `5213` | 原生 V4 云盘，使用独立数据目录，可与 V3 并存；不自动转换 V3 数据 | [官网](https://cloudreve.org) | [Release][r-cloudreve-v4] |
| <img src="apps/motrix/fnos/ICON.PNG" width="28"> | **Motrix** | `16800` | Motrix Server 下载管理器，提供网页界面及 MDXP 接口 `16801` | [GitHub](https://github.com/agalwood/Motrix) | [Release][r-motrix] |
| <img src="apps/fnmedia-dl/fnos/ICON.PNG" width="28"> | **批量下载助手** | 飞牛网关 | fnmedia-dl 官方通用 FPK，派发任务至迅雷或 aria2；仅供个人非商业使用 | [GitHub](https://github.com/maglcal/fnmedia-dl) | [Release][r-fnmedia-dl] |
| <img src="apps/peerbanhelper/fnos/ICON.PNG" width="28"> | **PeerBanHelper** | `9898` | BT 客户端异常连接识别与封禁，双架构 Docker，使用宿主网络 | [GitHub](https://github.com/PBH-BTN/PeerBanHelper) | [Release][r-peerbanhelper] |
| <img src="apps/sabnzbd/fnos/ICON.PNG" width="28"> | **SABnzbd** | `8780` | Usenet 下载客户端 | [官网](https://sabnzbd.org) | [Release][r-sabnzbd] |
| <img src="apps/copyparty/fnos/ICON.PNG" width="28"> | **CopyParty** | `3923` | 便携文件共享服务器 | [GitHub](https://github.com/9001/copyparty) | [Release][r-copyparty] |
| <img src="apps/verysync/fnos/ICON.PNG" width="28"> | **[Verysync](apps/verysync/README.md)** | `8666` | 微力同步，支持多设备文件同步 | [官网](https://www.verysync.com/) | [Release](https://github.com/conversun/fnos-apps/releases?q=verysync) |

### 📚 内容管理

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/siyuan/fnos/ICON.PNG" width="28"> | **SiYuan 思源笔记** | `6806` | 块级编辑与双向链接知识库，内核服务器模式，网页端访问 | [官网](https://b3log.org/siyuan) | [Release][r-siyuan] |
| <img src="apps/vikunja/fnos/ICON.PNG" width="28"> | **Vikunja** | `3456` | 待办清单与看板（列表/甘特/日历），配手机 App | [官网](https://vikunja.io) | [Release][r-vikunja] |
| <img src="apps/fncal/fnos/ICON.PNG" width="28"> | **FnCal** | `5280` | 官方通用 FPK，日历、CalDAV 与 MCP；需 fnOS 1.2.0401+，ARM 的 MCP 年度摘要 PNG 回退 SVG | [GitHub](https://github.com/PaulCAI1593/FnCal) | [Release][r-fncal] |
| <img src="apps/ani-rss/fnos/ICON.PNG" width="28"> | **ANI-RSS** | `7789` | 动漫 RSS 自动追番，默认账号 `admin/admin` | [GitHub](https://github.com/wushuo894/ani-rss) | [Release][r-ani] |
| <img src="apps/danmu-api/fnos/ICON.PNG" width="28"> | **Danmu API** | `9321` | 弹幕 API 服务器，兼容弹弹play 接口规范 | [GitHub](https://github.com/huangxd-/danmu_api) | [Release][r-danmu-api] |
| <img src="apps/auto-bangumi/fnos/ICON.PNG" width="28"> | **AutoBangumi** | `7892` | RSS 自动追番下载整理，默认账号 `admin/adminadmin` | [GitHub](https://github.com/EstrellaXD/Auto_Bangumi) | [Release][r-ab] |
| <img src="apps/audiobookshelf/fnos/ICON.PNG" width="28"> | **Audiobookshelf** | `13378` | 有声书和播客服务器 | [官网](https://www.audiobookshelf.org) | [Release][r-abs] |
| <img src="apps/moviepilot/fnos/ICON.PNG" width="28"> | **MoviePilot** | `3000` | 影视自动化管理 | [GitHub](https://github.com/jxxghp/MoviePilot) | [Release][r-mp] |
| <img src="apps/openlist/fnos/ICON.PNG" width="28"> | **OpenList** | `5244` | 文件列表/WebDAV | [GitHub](https://github.com/OpenListTeam/OpenList) | [Release][r-openlist] |
| <img src="apps/kodbox/fnos/ICON.PNG" width="28"> | **KodBox** | `8500` | 私有云存储/在线文档协作 | [官网](https://kodcloud.com) | [Release][r-kodbox] |
| <img src="apps/chinesesubfinder/fnos/ICON.PNG" width="28"> | **ChineseSubFinder** | `19035` | 中文字幕自动下载 | [GitHub](https://github.com/ChineseSubFinder/ChineseSubFinder) | [Release][r-csf] |
| <img src="apps/freshrss/fnos/ICON.PNG" width="28"> | **FreshRSS** | `8180` | 自托管 RSS 阅读器 | [官网](https://freshrss.org) | [Release][r-freshrss] |
| <img src="apps/miniflux/fnos/ICON.PNG" width="28"> | **Miniflux** | `8190` | 极简 RSS 阅读器 | [官网](https://miniflux.app) | [Release][r-miniflux] |
| <img src="apps/linkwarden/fnos/ICON.PNG" width="28"> | **Linkwarden** | `3050` | 协作式书签管理 | [官网](https://linkwarden.app) | [Release][r-linkwarden] |
| <img src="apps/wikijs/fnos/ICON.PNG" width="28"> | **Wiki.js** | `3110` | 现代化 Wiki 引擎 | [官网](https://js.wiki) | [Release][r-wikijs] |
| <img src="apps/mealie/fnos/ICON.PNG" width="28"> | **Mealie** | `9925` | 食谱管理与膳食计划 | [官网](https://mealie.io) | [Release][r-mealie] |
| <img src="apps/paperless-ngx/fnos/ICON.PNG" width="28"> | **Paperless-ngx** | `8000` | 文档数字化管理，OCR 支持 | [官网](https://docs.paperless-ngx.com) | [Release][r-paperless] |
| <img src="apps/appflowy/fnos/ICON.PNG" width="28"> | **AppFlowy** | `8501` | Notion 开源替代品，协作文档平台 | [官网](https://appflowy.io) | [Release][r-appflowy] |
| <img src="apps/reactive-resume/fnos/ICON.PNG" width="28"> | **Reactive Resume** | `3200` | 在线简历制作工具 | [GitHub](https://github.com/AmruthPillworking/Reactive-Resume) | [Release][r-reactive-resume] |
| <img src="apps/lanraragi/fnos/ICON.PNG" width="28"> | **LANraragi** | `3000` | 自托管漫画/存档管理服务器，自动元数据刮削 | [GitHub](https://github.com/Difegue/LANraragi) | [Release][r-lanraragi] |
| <img src="apps/blinko/fnos/ICON.PNG" width="28"> | **Blinko** | `1111` | 自托管笔记与速记，Markdown/双链/标签/全文搜索/AI 整理 | [GitHub](https://github.com/blinko-space/blinko) | [Release][r-blinko] |
| <img src="apps/menote/fnos/ICON.PNG" width="28"> | **MeNote** | `3107` | 轻量笔记知识库（官方 fpk 直通）：Markdown/双链/知识图谱，P2P 隧道供手机直连 | [GitHub](https://github.com/yafoo/menote) | [Release][r-menote] |
| <img src="apps/litepan/fnos/ICON.PNG" width="28"> | **LitePan** | `桌面` | 多网盘聚合挂载与浏览（官方 fpk 直通） | [GitHub](https://github.com/qilin-zhu/LitePan-fpk) | [Release][r-litepan] |
| <img src="apps/niupic/fnos/ICON.PNG" width="28"> | **NiuPic 牛图** | `桌面` | 图片素材检索浏览（官方 fpk 直通）：数十万级图库、RAW/HEIC 支持；仅 x86 | [GitHub](https://github.com/LiuFudi/NiuPic) | [Release][r-niupic] |
| <img src="apps/openfamily/fnos/ICON.PNG" width="28"> | **[OpenFamily](apps/openfamily/README.md)** | `13001` | 家庭共享日历、购物清单与家务看板，支持中文和 Home Assistant | [GitHub](https://github.com/NexaFlowFrance/OpenFamily) | [Release](https://github.com/conversun/fnos-apps/releases?q=openfamily) |
| <img src="apps/gancook/fnos/ICON.PNG" width="28"> | **[GanCook](apps/gancook/README.md)** | `13002` | 家人一起点菜、认领做饭和餐后评分，首次注册者成为管理员 | [GitHub](https://github.com/Gloridust/GanCook) | [Release](https://github.com/conversun/fnos-apps/releases?q=gancook) |
| <img src="apps/screencast/fnos/ICON.PNG" width="28"> | **[ScreenCast](apps/screencast/README.md)** | `3700` | 远程大屏与数字标牌播控，管理后台设密码，播放页免登录 | [GitHub](https://github.com/hopekayo/ScreenCast) | [Release](https://github.com/conversun/fnos-apps/releases?q=screencast) |
| <img src="apps/trek/fnos/ICON.PNG" width="28"> | **[TREK](apps/trek/README.md)** | `13003` | 共同规划旅行路线，管理预订、行李清单和费用分摊 | [GitHub](https://github.com/liketrek/TREK) | [Release](https://github.com/conversun/fnos-apps/releases?q=trek) |
| <img src="apps/skysend/fnos/ICON.PNG" width="28"> | **[SkySend](apps/skysend/README.md)** | `13004` | 加密分享文件与便笺，支持回传链接和到期清理，需配置 HTTPS | [GitHub](https://github.com/Skyfay/SkySend) | [Release](https://github.com/conversun/fnos-apps/releases?q=skysend) |
| <img src="apps/transmute/fnos/ICON.PNG" width="28"> | **[Transmute](apps/transmute/README.md)** | `3313` | 在局域网转换和压缩图片、音视频、文档与字幕 | [GitHub](https://github.com/transmute-app/transmute) | [Release](https://github.com/conversun/fnos-apps/releases?q=transmute) |
| <img src="apps/calibre-web/fnos/ICON.PNG" width="28"> | **[Calibre-Web](apps/calibre-web/README.md)** | `8083` | 浏览和管理 Calibre 电子书库，支持在线阅读 | [GitHub](https://github.com/janeczku/calibre-web) | [Release](https://github.com/conversun/fnos-apps/releases?q=calibre-web) |
| <img src="apps/docsify/fnos/ICON.PNG" width="28"> | **[Docsify](apps/docsify/README.md)** | `4001` | 从 Markdown 文件生成文档网站 | [GitHub](https://github.com/docsifyjs/docsify) | [Release](https://github.com/conversun/fnos-apps/releases?q=docsify) |
| <img src="apps/feigram/fnos/ICON.PNG" width="28"> | **[Feigram](apps/feigram/README.md)** | `3088` | 非官方 Telegram 网页客户端，支持多账号与媒体预览 | [GitHub](https://github.com/g-star1024/Feigram-Public) | [Release](https://github.com/conversun/fnos-apps/releases?q=feigram) |
| <img src="apps/fileview/fnos/ICON.PNG" width="28"> | **[Fileview](apps/fileview/README.md)** | `9000` | 在线预览 Office、PDF、OFD、CAD 和代码文件 | [GitHub](https://github.com/basemetas/fileview) | [Release](https://github.com/conversun/fnos-apps/releases?q=fileview) |
| <img src="apps/mail-archiver/fnos/ICON.PNG" width="28"> | **[Mail Archiver](apps/mail-archiver/README.md)** | `5008` | 归档、搜索和导出 IMAP 与 Microsoft 365 邮件 | [GitHub](https://github.com/s1t5/mail-archiver) | [Release](https://github.com/conversun/fnos-apps/releases?q=mail-archiver) |
| <img src="apps/memos/fnos/ICON.PNG" width="28"> | **[Memos](apps/memos/README.md)** | `5230` | 支持 Markdown 的轻量笔记服务 | [官网](https://www.usememos.com) | [Release](https://github.com/conversun/fnos-apps/releases?q=memos) |
| <img src="apps/nextcloud/fnos/ICON.PNG" width="28"> | **[Nextcloud](apps/nextcloud/README.md)** | `8082` | 私有云文件同步、文档协作、日历与联系人管理 | [官网](https://nextcloud.com) | [Release](https://github.com/conversun/fnos-apps/releases?q=nextcloud) |
| <img src="apps/obsidian/fnos/ICON.PNG" width="28"> | **[Obsidian](apps/obsidian/README.md)** | `8080` | 在浏览器使用 Obsidian 管理个人知识库 | [官网](https://obsidian.md) | [Release](https://github.com/conversun/fnos-apps/releases?q=obsidian) |
| <img src="apps/puter/fnos/ICON.PNG" width="28"> | **[Puter](apps/puter/README.md)** | `4100` | 浏览器中的云桌面，支持文件管理与应用运行 | [官网](https://puter.com) | [Release](https://github.com/conversun/fnos-apps/releases?q=puter) |
| <img src="apps/seafile/fnos/ICON.PNG" width="28"> | **[Seafile](apps/seafile/README.md)** | `8002` | 多设备文件同步与共享 | [GitHub](https://github.com/haiwen/seafile-docker) | [Release](https://github.com/conversun/fnos-apps/releases?q=seafile) |

### 🎵 媒体自动化

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/twitchdropsminer/fnos/ICON.PNG" width="28"> | **TwitchDropsMiner** | `8080` | Twitch Drops 自动领取工具，提供 Web 仪表板和内嵌登录浏览器 | [GitHub](https://github.com/rangermix/TwitchDropsMiner) | [Release][r-twitchdropsminer] |
| <img src="apps/sonarr/fnos/ICON.PNG" width="28"> | **Sonarr** | `8989` | 电视剧自动下载管理 | [官网](https://sonarr.tv) | [Release][r-sonarr] |
| <img src="apps/radarr/fnos/ICON.PNG" width="28"> | **Radarr** | `7878` | 电影自动下载管理 | [官网](https://radarr.video) | [Release][r-radarr] |
| <img src="apps/lidarr/fnos/ICON.PNG" width="28"> | **Lidarr** | `8686` | 音乐自动下载管理 | [官网](https://lidarr.audio) | [Release][r-lidarr] |
| <img src="apps/readarr/fnos/ICON.PNG" width="28"> | **Readarr** | `8787` | 电子书自动下载管理 | [官网](https://readarr.com) | [Release][r-readarr] |
| <img src="apps/prowlarr/fnos/ICON.PNG" width="28"> | **Prowlarr** | `9696` | 索引器管理，整合 Sonarr/Radarr 等 | [官网](https://prowlarr.com) | [Release][r-prowlarr] |
| <img src="apps/bazarr/fnos/ICON.PNG" width="28"> | **Bazarr** | `6767` | 字幕自动下载管理 | [官网](https://www.bazarr.media) | [Release][r-bazarr] |
| <img src="apps/jackett/fnos/ICON.PNG" width="28"> | **Jackett** | `9117` | Torrent 索引器代理，Prowlarr 替代 | [GitHub](https://github.com/Jackett/Jackett) | [Release][r-jackett] |
| <img src="apps/suggestarr/fnos/ICON.PNG" width="28"> | **[SuggestArr](apps/suggestarr/README.md)** | `5007` | 根据观看记录向 Seerr 或 Jellyseerr 请求相似影片 | [GitHub](https://github.com/giuseppe99barchetta/SuggestArr) | [Release](https://github.com/conversun/fnos-apps/releases?q=suggestarr) |

### 🔧 系统工具

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/ofterm/fnos/ICON.PNG" width="28"> | **OFTerm** | 飞牛网关 | 飞牛原生终端，官方双架构 FPK 直通，支持标签页、分屏与配色 | [GitHub](https://github.com/melchior-voidwolf/ofterm) | [Release][r-ofterm] |
| <img src="apps/fnvista/fnos/ICON.PNG" width="28"> | **飞牛视野 FnVista** | 飞牛桌面 | 保留官方通用载荷，适配卸载还原；Bing 与照片壁纸、轮播和屏保，标识 `fnos-bing-wallpaper` | [GitHub](https://github.com/mclhm8182/FnVista) | [Release][r-fnvista] |
| <img src="apps/cangzhou/fnos/ICON.PNG" width="28"> | **藏舟** | 飞牛网关 | Kopia 加密备份，支持本地 / WebDAV / SFTP 仓库与快照恢复，官方双架构 FPK 直通 | [GitHub](https://github.com/KnotDing/cangzhou) | [Release][r-cangzhou] |
| <img src="apps/sun-panel/fnos/ICON.PNG" width="28"> | **Sun-Panel** | `3002` | 服务器/NAS 导航面板 | [官网](https://doc.sun-panel.top/zh_cn) | [Release][r-sunpanel] |
| <img src="apps/homepage/fnos/ICON.PNG" width="28"> | **Homepage** | `3003` | 高度可定制的应用仪表盘 | [官网](https://gethomepage.dev) | [Release][r-homepage] |
| <img src="apps/homarr/fnos/ICON.PNG" width="28"> | **Homarr** | `7575` | 服务器仪表盘与应用管理 | [官网](https://homarr.dev) | [Release][r-homarr] |
| <img src="apps/glance/fnos/ICON.PNG" width="28"> | **Glance** | `9678` | 高颜值聚合仪表盘：RSS/书签/监控/市场几十种小组件 | [GitHub](https://github.com/glanceapp/glance) | [Release][r-glance] |
| <img src="apps/certimate/fnos/ICON.PNG" width="28"> | **Certimate** | `8090` | SSL 证书管理 | [GitHub](https://github.com/certimate-go/certimate) | [Release][r-certimate] |
| <img src="apps/vaultwarden/fnos/ICON.PNG" width="28"> | **Vaultwarden** | `8880` | 密码管理（Bitwarden 兼容） | [GitHub](https://github.com/dani-garcia/vaultwarden) | [Release][r-vw] |
| <img src="apps/nginx/fnos/ICON.PNG" width="28"> | **Nginx** | `8888` | HTTP 服务与反向代理 | [官网](https://nginx.org) | [Release][r-nginx] |
| <img src="apps/nginx-ui/fnos/ICON.PNG" width="28"> | **Nginx UI** | `8889` | Nginx 可视化管理面板，内置 Nginx 引擎 | [GitHub](https://github.com/0xJacky/nginx-ui) | [Release][r-nginx-ui] |
| <img src="apps/gotify/fnos/ICON.PNG" width="28"> | **Gotify** | `8070` | 自托管推送通知服务 | [官网](https://gotify.net) | [Release][r-gotify] |
| <img src="apps/pocket-id/fnos/ICON.PNG" width="28"> | **Pocket ID** | `1411` | 轻量 OIDC/Passkey 单点登录，为自托管应用统一免密登录 | [GitHub](https://github.com/pocket-id/pocket-id) | [Release][r-pocket-id] |
| <img src="apps/ddns-go/fnos/ICON.PNG" width="28"> | **DDNS-GO** | `9876` | 动态 DNS 解析客户端 | [GitHub](https://github.com/jeessy2/ddns-go) | [Release][r-ddnsgo] |
| <img src="apps/wolgoweb/fnos/ICON.PNG" width="28"> | **WolGoWeb** | `9095` | 网络唤醒 (Wake-on-LAN) 管理 | [GitHub](https://github.com/xiaoxinpro/WolGoWeb) | [Release][r-wolgoweb] |
| <img src="apps/adguardhome/fnos/ICON.PNG" width="28"> | **AdGuardHome** | `3080` | 全网广告拦截与 DNS 管理 | [官网](https://adguard.com/adguard-home/overview.html) | [Release][r-adguardhome] |
| <img src="apps/uptime-kuma/fnos/ICON.PNG" width="28"> | **Uptime Kuma** | `3001` | 自托管服务监控 | [GitHub](https://github.com/louislam/uptime-kuma) | [Release][r-uptimekuma] |
| <img src="apps/beszel/fnos/ICON.PNG" width="28"> | **Beszel** | `18090` | 轻量级服务器监控 | [GitHub](https://github.com/henrygd/beszel) | [Release][r-beszel] |
| <img src="apps/filebrowser/fnos/ICON.PNG" width="28"> | **FileBrowser** | `8082` | Web 文件管理器 | [官网](https://filebrowser.org) | [Release][r-filebrowser] |
| <img src="apps/stirling-pdf/fnos/ICON.PNG" width="28"> | **Stirling-PDF** | `18080` | 自托管 PDF 工具箱 | [官网](https://stirlingpdf.io) | [Release][r-stirlingpdf] |
| <img src="apps/actual-budget/fnos/ICON.PNG" width="28"> | **Actual Budget** | `5006` | 自托管个人财务管理 | [官网](https://actualbudget.org) | [Release][r-actual] |
| <img src="apps/homebox/fnos/ICON.PNG" width="28"> | **Homebox** | `7745` | 家庭物品资产管理与库存：位置/标签/保修归档 | [GitHub](https://github.com/sysadminsmedia/homebox) | [Release][r-homebox] |
| <img src="apps/lucky/fnos/ICON.PNG" width="28"> | **Lucky** | `16601` | DDNS/反向代理/端口转发多功能工具 | [官网](https://lucky666.cn) | [Release][r-lucky] |
| <img src="apps/frps/fnos/ICON.PNG" width="28"> | **FRP Server** | `7000` | 高性能内网穿透服务端 frps，Web 面板 7500 | [GitHub](https://github.com/fatedier/frp) | [Release][r-frps] |
| <img src="apps/rustdesk-server/fnos/ICON.PNG" width="28"> | **RustDesk Server** | `21116` | 远程桌面自建服务端（hbbs+hbbr），流量不经第三方 | [官网](https://rustdesk.com) | [Release][r-rustdesk-server] |
| <img src="apps/1panel/fnos/ICON.PNG" width="28"> | **1Panel** | `10086` | 开源服务器管理面板 | [官网](https://1panel.cn) | [Release][r-1panel] |
| <img src="apps/grafana/fnos/ICON.PNG" width="28"> | **Grafana** | `3010` | 可视化监控仪表盘 | [官网](https://grafana.com) | [Release][r-grafana] |
| <img src="apps/prometheus/fnos/ICON.PNG" width="28"> | **Prometheus** | `9090` | 时序数据库与监控系统 | [官网](https://prometheus.io) | [Release][r-prometheus] |
| <img src="apps/loki/fnos/ICON.PNG" width="28"> | **Loki** | `3100` | 日志聚合系统，Grafana 生态 | [GitHub](https://github.com/grafana/loki) | [Release][r-loki] |
| <img src="apps/glances/fnos/ICON.PNG" width="28"> | **Glances** | `61208` | 系统监控，Web UI 版 htop | [GitHub](https://github.com/nicolargo/glances) | [Release][r-glances] |
| <img src="apps/n8n/fnos/ICON.PNG" width="28"> | **n8n** | `5678` | 工作流自动化工具 | [官网](https://n8n.io) | [Release][r-n8n] |
| <img src="apps/ntfy/fnos/ICON.PNG" width="28"> | **Ntfy** | `2586` | 自托管推送通知服务 | [官网](https://ntfy.sh) | [Release][r-ntfy] |
| <img src="apps/gitea/fnos/ICON.PNG" width="28"> | **Gitea** | `3033` | 轻量级 Git 代码托管 | [官网](https://gitea.com) | [Release][r-gitea] |
| <img src="apps/duplicati/fnos/ICON.PNG" width="28"> | **Duplicati** | `8200` | 加密备份工具 | [官网](https://duplicati.com) | [Release][r-duplicati] |
| <img src="apps/it-tools/fnos/ICON.PNG" width="28"> | **IT-Tools** | `8280` | 开发者工具箱 | [官网](https://it-tools.tech) | [Release][r-it-tools] |
| <img src="apps/mattermost/fnos/ICON.PNG" width="28"> | **Mattermost** | `8065` | 企业即时通讯，Slack 替代 | [官网](https://mattermost.com) | [Release][r-mattermost] |
| <img src="apps/homeassistant/fnos/ICON.PNG" width="28"> | **Home Assistant** | `8123` | 智能家居中枢平台 | [官网](https://www.home-assistant.io) | [Release][r-homeassistant] |
| <img src="apps/oh-my-sage/fnos/ICON.PNG" width="28"> | **[Oh My Sage](apps/oh-my-sage/README.md)** | `3790` | 米家极客版自动化 MCP 服务，需配合桌面客户端和支持极客版的米家中枢 | [GitHub](https://github.com/allocnode/oh-my-sage) | [Release](https://github.com/conversun/fnos-apps/releases?q=oh-my-sage) |
| <img src="apps/nginx-proxy-manager/fnos/ICON.PNG" width="28"> | **Nginx Proxy Manager** | `81` | 反向代理可视化管理 | [GitHub](https://github.com/NginxProxyManager/nginx-proxy-manager) | [Release][r-npm] |
| <img src="apps/dpanel/fnos/ICON.PNG" width="28"> | **DPanel** | `8807` | 轻量级 Docker 管理面板 | [GitHub](https://github.com/donknap/dpanel) | [Release][r-dpanel] |
| <img src="apps/netdata/fnos/ICON.PNG" width="28"> | **Netdata** | `19999` | 实时系统性能监控 | [官网](https://www.netdata.cloud) | [Release][r-netdata] |
| <img src="apps/node-red/fnos/ICON.PNG" width="28"> | **Node-RED** | `1880` | 可视化流程自动化工具 | [官网](https://nodered.org) | [Release][r-nodered] |
| <img src="apps/forgejo/fnos/ICON.PNG" width="28"> | **Forgejo** | `3005` | 社区驱动的 Git 代码托管 | [官网](https://forgejo.org) | [Release][r-forgejo] |
| <img src="apps/clamav/fnos/ICON.PNG" width="28"> | **ClamAV** | `3310` | 开源杀毒引擎 | [官网](https://www.clamav.net) | [Release][r-clamav] |
| <img src="apps/ezbookkeeping/fnos/ICON.PNG" width="28"> | **EZBookkeeping** | `8580` | 轻量级个人记账应用，支持多币种、多账户和预算管理 | [GitHub](https://github.com/mayswind/ezbookkeeping) | [Release](https://github.com/conversun/fnos-apps/releases?q=ezbookkeeping) |
| <img src="apps/penpot/fnos/ICON.PNG" width="28"> | **Penpot** | `9001` | 开源设计和原型工具，Figma 的自托管替代方案 | [官网](https://penpot.app) | [Release](https://github.com/conversun/fnos-apps/releases?q=penpot) |
| <img src="apps/surveyking/fnos/ICON.PNG" width="28"> | **SurveyKing** | `1991` | 开源问卷调查和在线考试系统，支持多种题型、逻辑跳转和数据导出 | [官网](https://github.com/anji-plus/survey) | [Release](https://github.com/conversun/fnos-apps/releases?q=surveyking) |
| <img src="apps/nvidia-driver/fnos/ICON.PNG" width="28"> | **NVIDIA Driver** | — | NVIDIA GPU 驱动（R580 LTS）+ nvidia-container-toolkit，仅 x86 | [官网](https://www.nvidia.com/drivers) | [Release][r-nvidia-driver] |
| <img src="apps/arcane/fnos/ICON.PNG" width="28"> | **Arcane** | `3552` | 现代化 Docker 管理界面，可视化管理容器、镜像、Compose 项目与存储卷 | [GitHub](https://github.com/getarcaneapp/arcane) | [Release][r-arcane] |
| <img src="apps/surface-battery/fnos/ICON.PNG" width="28"> | **Surface 电池驱动** | — | Microsoft Surface 电池驱动（Surface Aggregator），应用内按需编译安装，仅 x86 | [GitHub](https://github.com/xiowo/fnos_surface_battery_driver) | [Release][r-surface-battery] |
| <img src="apps/fnmonitor/fnos/ICON.PNG" width="28"> | **fnmonitor 飞牛监控** | `8777` | 系统监控面板（官方 fpk 直通）：CPU/内存/磁盘/温度/风扇/Docker，流量功耗统计与硬盘休眠保护 | [GitHub](https://github.com/MisiteQ/fnmonitor) | [Release][r-fnmonitor] |
| <img src="apps/fnos-oidc-bridge/fnos/ICON.PNG" width="28"> | **OIDC SSO Bridge** | `4223` | 飞牛 OIDC 单点登录桥接（官方 fpk 直通），为第三方应用提供统一认证 | [GitHub](https://github.com/BeFortune/fnos-oidc-bridge) | [Release][r-fnos-oidc-bridge] |
| <img src="apps/pushme-server/fnos/ICON.PNG" width="28"> | **PushMe Server** | `3010` | 自托管消息推送服务端（官方 fpk 直通），Web 面板/API 3010、MQTT/WebSocket 3100 | [GitHub](https://github.com/yafoo/pushme-server) | [Release][r-pushme-server] |
| <img src="apps/scmax-relay/fnos/ICON.PNG" width="28"> | **Server酱中转** | `8787` | 把飞牛系统通知转发到 Server酱 Max（官方 fpk 直通），仅飞牛管理员可管理 | [GitHub](https://github.com/xtc6688/scmax-relay) | [Release](https://github.com/conversun/fnos-apps/releases?q=scmax-relay) |
| <img src="apps/backrest/fnos/ICON.PNG" width="28"> | **[Backrest](apps/backrest/README.md)** | `19898` | 通过网页管理 restic 备份计划、浏览快照和恢复文件 | [GitHub](https://github.com/garethgeorge/backrest) | [Release](https://github.com/conversun/fnos-apps/releases?q=backrest) |
| <img src="apps/databasement/fnos/ICON.PNG" width="28"> | **[Databasement](apps/databasement/README.md)** | `2226` | 为多种数据库安排定时备份、保留策略和跨服务器恢复 | [GitHub](https://github.com/David-Crty/databasement) | [Release](https://github.com/conversun/fnos-apps/releases?q=databasement) |
| <img src="apps/iosbackup/fnos/ICON.PNG" width="28"> | **[iOS Backup](apps/iosbackup/README.md)** | `19000` | 通过 USB 配对后在局域网备份 iPhone 和 iPad，需特权容器和主机网络，实验性恢复默认关闭 | [GitHub](https://github.com/razeencheng/iosbackup) | [Release](https://github.com/conversun/fnos-apps/releases?q=iosbackup) |
| <img src="apps/clouddrive2/fnos/ICON.PNG" width="28"> | **[CloudDrive2](apps/clouddrive2/README.md)** | `19798` | 挂载并管理多个网盘 | [官网](https://www.clouddrive2.com/) | [Release](https://github.com/conversun/fnos-apps/releases?q=clouddrive2) |
| <img src="apps/coolercontrol/fnos/ICON.PNG" width="28"> | **[CoolerControl](apps/coolercontrol/README.md)** | `11987` | 监控风扇与散热设备，调整散热策略 | [GitHub](https://github.com/codifryed/coolercontrol) | [Release](https://github.com/conversun/fnos-apps/releases?q=coolercontrol) |
| <img src="apps/daidai-panel/fnos/ICON.PNG" width="28"> | **[Daidai Panel](apps/daidai-panel/README.md)** | `5701` | 管理定时任务和脚本 | [GitHub](https://github.com/linzixuanzz/daidai-panel) | [Release](https://github.com/conversun/fnos-apps/releases?q=daidai-panel) |
| <img src="apps/komari/fnos/ICON.PNG" width="28"> | **[Komari](apps/komari/README.md)** | `25774` | 通过采集端汇总多台服务器的运行状态 | [GitHub](https://github.com/komari-monitor/komari) | [Release](https://github.com/conversun/fnos-apps/releases?q=komari) |
| <img src="apps/qinglong/fnos/ICON.PNG" width="28"> | **[QingLong](apps/qinglong/README.md)** | `5700` | 管理 Python、JavaScript、Shell 和 TypeScript 定时任务 | [GitHub](https://github.com/whyour/qinglong) | [Release](https://github.com/conversun/fnos-apps/releases?q=qinglong) |
| <img src="apps/rocketchat/fnos/ICON.PNG" width="28"> | **[Rocket.Chat](apps/rocketchat/README.md)** | `3003` | 团队即时通信、音视频通话与文件共享 | [官网](https://rocket.chat) | [Release](https://github.com/conversun/fnos-apps/releases?q=rocketchat) |
| <img src="apps/suiyan-ledger/fnos/ICON.PNG" width="28"> | **[随言记账](apps/suiyan-ledger/README.md)** | 飞牛网关 | 对话记账，支持多账本和账单图表（仅 x86） | [GitHub](https://github.com/yanghy949/suiyan-ledger) | [Release](https://github.com/conversun/fnos-apps/releases?q=suiyan-ledger) |
| <img src="apps/visor/fnos/ICON.PNG" width="28"> | **[Visor](apps/visor/README.md)** | `1081` | 堡垒机与运维平台，支持 SSH、RDP、VNC 和文件管理 | [GitHub](https://github.com/dromara/orion-visor) | [Release](https://github.com/conversun/fnos-apps/releases?q=visor) |
| <img src="apps/zonefoundry-bridge/fnos/ICON.PNG" width="28"> | **[ZoneFoundry Bridge](apps/zonefoundry-bridge/README.md)** | `18790` | 将家中 Sonos 设备连接到 ZoneFoundry 云端中继 | [官网](https://zonefoundry.dev) | [Release](https://github.com/conversun/fnos-apps/releases?q=zonefoundry-bridge) |

### 🌐 网络工具

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/sitewatcher/fnos/ICON.PNG" width="28"> | **SiteWatcher** | `8080` | 监控网站可用性、响应时间及证书和域名到期时间 | [GitHub](https://github.com/NikKurkov/sitewatcher) | [Release](https://github.com/conversun/fnos-apps/releases?q=sitewatcher) |
| <img src="apps/mijascope/fnos/ICON.PNG" width="28"> | **MijaScope** | `8080` | 只读数据库看板与 SQL 查询工具，首次访问创建管理员 | [GitHub](https://github.com/XJOC/mijhar) | [Release](https://github.com/conversun/fnos-apps/releases?q=mijascope) |
| <img src="apps/aellus/fnos/ICON.PNG" width="28"> | **Aellus** | `5115` | 局域网文件互传：浏览器访问即传即取，按设备归档、免配置 | [GitHub](https://github.com/YGQ8988/Aellus) | [Release][r-aellus] |
| <img src="apps/flaresolverr/fnos/ICON.PNG" width="28"> | **FlareSolverr** | `8191` | 浏览器会话与网页请求 API，双架构 Docker，内置 Chromium | [GitHub](https://github.com/FlareSolverr/FlareSolverr) | [Release][r-flaresolverr] |
| <img src="apps/dynv6/fnos/ICON.PNG" width="28"> | **Dynv6 管家** | `8092` | 动态域名与 ACME 证书管理，官方双架构 FPK；首次使用创建本地管理员 | [GitHub](https://github.com/wabisabi926/dynv6) | [Release][r-dynv6] |
| <img src="apps/smartdns/fnos/ICON.PNG" width="28"> | **SmartDNS** | `6580` | 本地 DNS 加速与优选 | [GitHub](https://github.com/pymumu/smartdns) | [Release][r-smartdns] |
| <img src="apps/mosdns/fnos/ICON.PNG" width="28"> | **MosDNS** | `5354` | DNS 转发与分流 | [GitHub](https://github.com/IrineSistiana/mosdns) | [Release][r-mosdns] |
| <img src="apps/pihole/fnos/ICON.PNG" width="28"> | **Pi-hole** | `8053` | 全网广告拦截 (DNS) | [官网](https://pi-hole.net) | [Release][r-pihole] |
| <img src="apps/wg-easy/fnos/ICON.PNG" width="28"> | **WG-Easy** | `51821` | WireGuard VPN 管理界面 | [GitHub](https://github.com/wg-easy/wg-easy) | [Release][r-wg-easy] |
| <img src="apps/headscale/fnos/ICON.PNG" width="28"> | **Headscale** | `8480` | Tailscale 自托管控制服务器 | [GitHub](https://github.com/juanfont/headscale) | [Release][r-headscale] |
| <img src="apps/netbird/fnos/ICON.PNG" width="28"> | **NetBird** | `8820` | Zero Trust VPN 平台 | [官网](https://netbird.io) | [Release][r-netbird] |
| <img src="apps/tailscale/fnos/ICON.PNG" width="28"> | **Tailscale** | 飞牛网关 | Mesh VPN 客户端 | [官网](https://tailscale.com) | [Release][r-tailscale] |
| <img src="apps/cloudflared/fnos/ICON.PNG" width="28"> | **Cloudflare Tunnel** | `14333` | Cloudflare 内网穿透隧道，通过 Web 界面管理 Tunnel Token 配置 | [GitHub](https://github.com/WisdomSky/Cloudflared-web) | [Release](https://github.com/conversun/fnos-apps/releases?q=cloudflared) |
| <img src="apps/easytier/fnos/ICON.PNG" width="28"> | **EasyTier** | `11210` | 简单安全的去中心化异地组网方案，支持 Web 管理和子网代理 | [GitHub](https://github.com/EasyTier/EasyTier) | [Release](https://github.com/conversun/fnos-apps/releases?q=easytier) |
| <img src="apps/mihomo/fnos/ICON.PNG" width="28"> | **Mihomo** | `9097` | Clash.Meta 内核 + MetaCubeXD dashboard，含开箱即用配置模板、TUN 模式与 LAN 混合代理 | [GitHub](https://github.com/MetaCubeX/mihomo) | [Release][r-mihomo] |
| <img src="apps/opensurge/fnos/ICON.PNG" width="28"> | **OpenSurge** | `61767` | 旁路由透明代理网关（mihomo + dnsmasq + nftables），TUN 模式与按设备分流（另用 7890/53） | [GitHub](https://github.com/funchs/opensurge-fnos) | [Release][r-opensurge] |
| <img src="apps/clash-for-fnos/fnos/ICON.PNG" width="28"> | **Clash for fnos** | `桌面` | fnOS 桌面原生 Clash/Mihomo 管理器（官方 fpk 直通），节点/订阅/规则/连接/TUN 一站管理 | [GitHub](https://github.com/chenpingonline/Clash-for-fnos) | [Release][r-clash-for-fnos] |
| <img src="apps/nginx-web/fnos/ICON.PNG" width="28"> | **nginx-web** | `桌面` | fnOS 桌面版 Nginx 管理器（官方 fpk 直通），反代/转发/SSL 证书/访问统计 | [GitHub](https://github.com/chenpingonline/nginx-web-fnos) | [Release][r-nginx-web] |
| <img src="apps/msf/fnos/ICON.PNG" width="28"> | **[MSF](apps/msf/README.md)** | `7777` | 管理 MosDNS 与 Mihomo 的 DNS 分流和透明代理 | [GitHub](https://github.com/scoltzero/msf) | [Release](https://github.com/conversun/fnos-apps/releases?q=msf) |
| <img src="apps/sakurafrp/fnos/ICON.PNG" width="28"> | **[SakuraFrp](apps/sakurafrp/README.md)** | `7102` | 樱花内网穿透客户端，支持端口映射 | [官网](https://www.natfrp.com) | [Release](https://github.com/conversun/fnos-apps/releases?q=sakurafrp) |
| <img src="apps/sub-store/fnos/ICON.PNG" width="28"> | **[Sub-Store](apps/sub-store/README.md)** | `3001` | 管理和转换不同客户端的订阅链接 | [GitHub](https://github.com/sub-store-org/Sub-Store) | [Release](https://github.com/conversun/fnos-apps/releases?q=sub-store) |
| <img src="apps/zerotier/fnos/ICON.PNG" width="28"> | **[ZeroTier](apps/zerotier/README.md)** | `3008` | 通过 ZTNET 网页管理自托管 ZeroTier 控制器和虚拟局域网 | [GitHub](https://github.com/sinamics/ztnet) | [Release](https://github.com/conversun/fnos-apps/releases?q=zerotier) |

### 🌐 浏览器

| | App | 端口 | 说明 | 来源 | 下载 |
|:---:|---|---:|---|:---:|:---:|
| <img src="apps/firefox/fnos/ICON.PNG" width="28"> | **Firefox** | `5801` | 远程浏览器，支持中文 | [GitHub](https://github.com/jlesage/docker-firefox) | [Release][r-firefox] |
| <img src="apps/chromium/fnos/ICON.PNG" width="28"> | **Chromium** | `5802` | 远程浏览器，支持中文 | [GitHub](https://github.com/jlesage/docker-chromium) | [Release][r-chromium] |

## 发现页应用

第三方作者发布的应用会出现在商店对应的分类中，「发现」只列出这些应用。商店直接从原作者的 GitHub Release 下载，自动选择 NAS 架构并核对 SHA-256，不转存、不修改安装包。这类安装包大多没有签名，安装前需要确认。包含多个应用、只有预发布版或仍需实机验证的来源仅提供「查看来源」。完整列表见 [recommended.json](recommended.json)，不计入上方的应用总数。

收录新应用时，在 `recommended.json` 填写 `category` 和 `assets`（各架构安装包文件名的正则），再运行 `scripts/ci/resolve-recommended.sh <name>`。脚本从安装包读取真实应用名、版本和端口，每天自动更新。

| 应用 | 用途 | 安装前须知 |
|---|---|---|
| [Fast Note Sync](https://github.com/haierkeys/fast-note-sync-service/releases/latest) | Obsidian 笔记与附件同步 | 同步需要直连 WebSocket，FN Connect 网页中转不适用 |
| [MiBee NVR](https://github.com/Mi-Bee-Studio/MiBeeNvr/releases/latest) | 摄像头录像与回放 | 原生版请选择 `mibee-nvr-native` 开头的安装包 |
| [Terma](https://github.com/zmide/Terma/releases/latest) | 网页终端与远程桌面 | 依赖 Node.js 22，同一实例内的连接凭据不按飞牛账号隔离 |
| [Rental](https://github.com/TechFunWay/rental/releases/latest) | 租约、抄表与账单管理 | 支持飞牛登录，请限制租户资料与备份的访问权限 |

## 反馈与请求

- 新应用请求：[Open App Request](https://github.com/conversun/fnos-apps/issues/new?template=new-app-request.yml)
- 问题反馈：[Open Bug Report](https://github.com/conversun/fnos-apps/issues/new?template=bug-report.yml)

## 快速开始

### 安装

1. 下载对应 App 的 [Release](https://github.com/conversun/fnos-apps/releases) 页面中的 `.fpk` 文件
2. 在 fnOS 应用中心选择「手动安装」
3. 上传 `.fpk` 并完成安装

### 本地构建

```bash
# 构建单个应用（以 plex 为例）
cd apps/plex && ./update_plex.sh

# 通用格式
cd apps/<app> && ./update_<app>.sh
```

构建产物统一输出到仓库根目录 `dist/`。

## 项目结构

```text
fnos-apps/
├── apps/                    # 各应用的 fnOS 包定义与构建脚本
├── shared/                  # 通用生命周期脚本与向导模板
├── scripts/
│   ├── build-fpk.sh         # 通用 fpk 打包器
│   ├── new-app.sh           # 新应用脚手架
│   ├── apps/<app>/          # 每个应用的构建合约
│   └── ci/resolve-release-tag.sh
└── .github/workflows/       # 入口 workflow + 可复用构建 workflow
```

## 新增应用（维护者）

```bash
./scripts/new-app.sh <app-slug> "<display-name>" <port>
# example
./scripts/new-app.sh jellyfin "Jellyfin" 8097
```

推荐流程：

1. 在 `apps/<app>/` 完成 fnOS 清单和启动脚本
2. 在 `scripts/apps/<app>/` 完成版本探测与 `app.tgz` 组装
3. CI 自动发现新应用，无需手动创建 workflow 文件

## CI/CD 设计

- 单一入口 `build-apps.yml` 自动发现 `apps/` 下所有应用，动态矩阵构建
- 统一使用 `scripts/build-fpk.sh` 打包，减少各应用行为漂移
- 统一使用 `reusable-build-app.yml` 实现版本检查、矩阵构建、发布
- 标签策略由 `scripts/ci/resolve-release-tag.sh` 管理，支持 `-r2/-r3` 修订版自动递增
- 日常构建由定时任务和手动触发驱动，push 触发仅构建变更的应用

## 变更记录

项目变更记录请查看 [CHANGELOG.md](CHANGELOG.md)。

## 致谢

- 应用图标来自 [Dashboard Icons](https://dashboardicons.com)（MIT License）

## 安全与透明

- 本仓库仅下载并重打包官方发布内容，不修改上游业务逻辑
- 构建脚本、CI 流程与发布记录均公开可审计

<!-- Release Links -->
[r-store]: https://github.com/conversun/fnos-apps/releases?q=fnos-apps-store
[r-plex]: https://github.com/conversun/fnos-apps/releases?q=plex
[r-emby]: https://github.com/conversun/fnos-apps/releases?q=emby
[r-jellyfin]: https://github.com/conversun/fnos-apps/releases?q=jellyfin
[r-navidrome]: https://github.com/conversun/fnos-apps/releases?q=navidrome
[r-metatube]: https://github.com/conversun/fnos-apps/releases?q=metatube
[r-kavita]: https://github.com/conversun/fnos-apps/releases?q=kavita
[r-tmm]: https://github.com/conversun/fnos-apps/releases?q=tinymediamanager
[r-qb]: https://github.com/conversun/fnos-apps/releases?q=qbittorrent
[r-transmission]: https://github.com/conversun/fnos-apps/releases?q=transmission
[r-gopeed]: https://github.com/conversun/fnos-apps/releases?q=gopeed
[r-syncthing]: https://github.com/conversun/fnos-apps/releases?q=syncthing
[r-ani]: https://github.com/conversun/fnos-apps/releases?q=ani-rss
[r-abs]: https://github.com/conversun/fnos-apps/releases?q=audiobookshelf
[r-mp]: https://github.com/conversun/fnos-apps/releases?q=moviepilot
[r-openlist]: https://github.com/conversun/fnos-apps/releases?q=openlist
[r-kodbox]: https://github.com/conversun/fnos-apps/releases?q=kodbox
[r-sunpanel]: https://github.com/conversun/fnos-apps/releases?q=sun-panel
[r-certimate]: https://github.com/conversun/fnos-apps/releases?q=certimate
[r-vw]: https://github.com/conversun/fnos-apps/releases?q=vaultwarden
[r-nginx]: https://github.com/conversun/fnos-apps/releases?q=nginx
[r-nginx-ui]: https://github.com/conversun/fnos-apps/releases?q=nginx-ui
[r-gotify]: https://github.com/conversun/fnos-apps/releases?q=gotify
[r-ddnsgo]: https://github.com/conversun/fnos-apps/releases?q=ddns-go
[r-wolgoweb]: https://github.com/conversun/fnos-apps/releases?q=wolgoweb
[r-adguardhome]: https://github.com/conversun/fnos-apps/releases?q=adguardhome
[r-firefox]: https://github.com/conversun/fnos-apps/releases?q=firefox
[r-chromium]: https://github.com/conversun/fnos-apps/releases?q=chromium
[r-ab]: https://github.com/conversun/fnos-apps/releases?q=auto-bangumi
[r-immich]: https://github.com/conversun/fnos-apps/releases?q=immich
[r-koel]: https://github.com/conversun/fnos-apps/releases?q=koel
[r-photoprism]: https://github.com/conversun/fnos-apps/releases?q=photoprism
[r-jellyseerr]: https://github.com/conversun/fnos-apps/releases?q=jellyseerr
[r-csf]: https://github.com/conversun/fnos-apps/releases?q=chinesesubfinder
[r-freshrss]: https://github.com/conversun/fnos-apps/releases?q=freshrss
[r-miniflux]: https://github.com/conversun/fnos-apps/releases?q=miniflux
[r-linkwarden]: https://github.com/conversun/fnos-apps/releases?q=linkwarden
[r-wikijs]: https://github.com/conversun/fnos-apps/releases?q=wikijs
[r-mealie]: https://github.com/conversun/fnos-apps/releases?q=mealie
[r-paperless]: https://github.com/conversun/fnos-apps/releases?q=paperless-ngx
[r-sonarr]: https://github.com/conversun/fnos-apps/releases?q=sonarr
[r-radarr]: https://github.com/conversun/fnos-apps/releases?q=radarr
[r-lidarr]: https://github.com/conversun/fnos-apps/releases?q=lidarr
[r-readarr]: https://github.com/conversun/fnos-apps/releases?q=readarr
[r-prowlarr]: https://github.com/conversun/fnos-apps/releases?q=prowlarr
[r-bazarr]: https://github.com/conversun/fnos-apps/releases?q=bazarr
[r-blinko]: https://github.com/conversun/fnos-apps/releases?q=blinko
[r-homepage]: https://github.com/conversun/fnos-apps/releases?q=homepage
[r-homarr]: https://github.com/conversun/fnos-apps/releases?q=homarr
[r-uptimekuma]: https://github.com/conversun/fnos-apps/releases?q=uptime-kuma
[r-beszel]: https://github.com/conversun/fnos-apps/releases?q=beszel
[r-filebrowser]: https://github.com/conversun/fnos-apps/releases?q=filebrowser
[r-stirlingpdf]: https://github.com/conversun/fnos-apps/releases?q=stirling-pdf
[r-actual]: https://github.com/conversun/fnos-apps/releases?q=actual-budget
[r-lucky]: https://github.com/conversun/fnos-apps/releases?q=lucky
[r-aellus]: https://github.com/conversun/fnos-apps/releases?q=aellus
[r-siyuan]: https://github.com/conversun/fnos-apps/releases?q=siyuan
[r-vikunja]: https://github.com/conversun/fnos-apps/releases?q=vikunja
[r-glance]: https://github.com/conversun/fnos-apps/releases?q=glance
[r-frps]: https://github.com/conversun/fnos-apps/releases?q=frps
[r-rustdesk-server]: https://github.com/conversun/fnos-apps/releases?q=rustdesk-server
[r-pocket-id]: https://github.com/conversun/fnos-apps/releases?q=pocket-id
[r-homebox]: https://github.com/conversun/fnos-apps/releases?q=homebox
[r-metube]: https://github.com/conversun/fnos-apps/releases?q=metube
[r-smartdns]: https://github.com/conversun/fnos-apps/releases?q=smartdns
[r-mihomo]: https://github.com/conversun/fnos-apps/releases?q=mihomo
[r-mosdns]: https://github.com/conversun/fnos-apps/releases?q=mosdns
[r-tautulli]: https://github.com/conversun/fnos-apps/releases?q=tautulli
[r-seerr]: https://github.com/conversun/fnos-apps/releases?q=seerr
[r-ente]: https://github.com/conversun/fnos-apps/releases?q=ente
[r-sunshine]: https://github.com/conversun/fnos-apps/releases?q=sunshine
[r-frigate]: https://github.com/conversun/fnos-apps/releases?q=frigate
[r-alist]: https://github.com/conversun/fnos-apps/releases?q=alist
[r-rclone]: https://github.com/conversun/fnos-apps/releases?q=rclone
[r-cloudreve]: https://github.com/conversun/fnos-apps/releases?q=cloudreve
[r-appflowy]: https://github.com/conversun/fnos-apps/releases?q=appflowy
[r-jackett]: https://github.com/conversun/fnos-apps/releases?q=jackett
[r-1panel]: https://github.com/conversun/fnos-apps/releases?q=1panel
[r-grafana]: https://github.com/conversun/fnos-apps/releases?q=grafana
[r-prometheus]: https://github.com/conversun/fnos-apps/releases?q=prometheus
[r-loki]: https://github.com/conversun/fnos-apps/releases?q=loki
[r-glances]: https://github.com/conversun/fnos-apps/releases?q=glances
[r-n8n]: https://github.com/conversun/fnos-apps/releases?q=n8n
[r-ntfy]: https://github.com/conversun/fnos-apps/releases?q=ntfy
[r-gitea]: https://github.com/conversun/fnos-apps/releases?q=gitea
[r-duplicati]: https://github.com/conversun/fnos-apps/releases?q=duplicati
[r-it-tools]: https://github.com/conversun/fnos-apps/releases?q=it-tools
[r-mattermost]: https://github.com/conversun/fnos-apps/releases?q=mattermost
[r-homeassistant]: https://github.com/conversun/fnos-apps/releases?q=homeassistant
[r-localai]: https://github.com/conversun/fnos-apps/releases?q=localai
[r-librechat]: https://github.com/conversun/fnos-apps/releases?q=librechat
[r-pihole]: https://github.com/conversun/fnos-apps/releases?q=pihole
[r-wg-easy]: https://github.com/conversun/fnos-apps/releases?q=wg-easy
[r-headscale]: https://github.com/conversun/fnos-apps/releases?q=headscale
[r-netbird]: https://github.com/conversun/fnos-apps/releases?q=netbird
[r-komga]: https://github.com/conversun/fnos-apps/releases?q=komga
[r-koodo]: https://github.com/conversun/fnos-apps/releases?q=koodo-reader
[r-handbrake]: https://github.com/conversun/fnos-apps/releases?q=handbrake
[r-suwayomi]: https://github.com/conversun/fnos-apps/releases?q=suwayomi
[r-lanraragi]: https://github.com/conversun/fnos-apps/releases?q=lanraragi
[r-jellystat]: https://github.com/conversun/fnos-apps/releases?q=jellystat
[r-ombi]: https://github.com/conversun/fnos-apps/releases?q=ombi
[r-wizarr]: https://github.com/conversun/fnos-apps/releases?q=wizarr
[r-medusa]: https://github.com/conversun/fnos-apps/releases?q=medusa
[r-sabnzbd]: https://github.com/conversun/fnos-apps/releases?q=sabnzbd
[r-copyparty]: https://github.com/conversun/fnos-apps/releases?q=copyparty
[r-reactive-resume]: https://github.com/conversun/fnos-apps/releases?q=reactive-resume
[r-npm]: https://github.com/conversun/fnos-apps/releases?q=nginx-proxy-manager
[r-dpanel]: https://github.com/conversun/fnos-apps/releases?q=dpanel
[r-netdata]: https://github.com/conversun/fnos-apps/releases?q=netdata
[r-nodered]: https://github.com/conversun/fnos-apps/releases?q=node-red
[r-forgejo]: https://github.com/conversun/fnos-apps/releases?q=forgejo
[r-clamav]: https://github.com/conversun/fnos-apps/releases?q=clamav
[r-openwebui]: https://github.com/conversun/fnos-apps/releases?q=open-webui
[r-ollama]: https://github.com/conversun/fnos-apps/releases?q=ollama
[r-maxkb]: https://github.com/conversun/fnos-apps/releases?q=maxkb
[r-tailscale]: https://github.com/conversun/fnos-apps/releases?q=tailscale
[r-nvidia-driver]: https://github.com/conversun/fnos-apps/releases?q=nvidia-driver
[r-zeroclaw]: https://github.com/conversun/fnos-apps/releases?q=zeroclaw
[r-picoclaw]: https://github.com/conversun/fnos-apps/releases?q=picoclaw
[r-nanobot]: https://github.com/conversun/fnos-apps/releases?q=nanobot
[r-copaw]: https://github.com/conversun/fnos-apps/releases?q=copaw
[r-cowagent]: https://github.com/conversun/fnos-apps/releases?q=cowagent
[r-qwenpaw]: https://github.com/conversun/fnos-apps/releases?q=qwenpaw
[r-lyranest]: https://github.com/conversun/fnos-apps/releases?q=lyranest
[r-arcane]: https://github.com/conversun/fnos-apps/releases?q=arcane
[r-miair-next]: https://github.com/conversun/fnos-apps/releases?q=miair-next
[r-surface-battery]: https://github.com/conversun/fnos-apps/releases?q=surface-battery
[r-danmu-api]: https://github.com/conversun/fnos-apps/releases?q=danmu-api
[r-aria2-next]: https://github.com/conversun/fnos-apps/releases?q=aria2-next
[r-opensurge]: https://github.com/conversun/fnos-apps/releases?q=opensurge
[r-clash-for-fnos]: https://github.com/conversun/fnos-apps/releases?q=clash-for-fnos
[r-nginx-web]: https://github.com/conversun/fnos-apps/releases?q=nginx-web
[r-fnmonitor]: https://github.com/conversun/fnos-apps/releases?q=fnmonitor
[r-fnos-oidc-bridge]: https://github.com/conversun/fnos-apps/releases?q=fnos-oidc-bridge
[r-pushme-server]: https://github.com/conversun/fnos-apps/releases?q=pushme-server
[r-menote]: https://github.com/conversun/fnos-apps/releases?q=menote
[r-fntv-plus]: https://github.com/conversun/fnos-apps/releases?q=fntv-plus
[r-litepan]: https://github.com/conversun/fnos-apps/releases?q=litepan
[r-niupic]: https://github.com/conversun/fnos-apps/releases?q=niupic
[r-arcreel]: https://github.com/conversun/fnos-apps/releases?q=arcreel
[r-cloudreve-v4]: https://github.com/conversun/fnos-apps/releases?q=cloudreve-v4
[r-hermes-agent]: https://github.com/conversun/fnos-apps/releases?q=hermes-agent
[r-fnysfd]: https://github.com/conversun/fnos-apps/releases?q=fnysfd
[r-m3u-studio]: https://github.com/conversun/fnos-apps/releases?q=m3u-studio
[r-motrix]: https://github.com/conversun/fnos-apps/releases?q=motrix
[r-ofterm]: https://github.com/conversun/fnos-apps/releases?q=ofterm
[r-twitchdropsminer]: https://github.com/conversun/fnos-apps/releases?q=twitchdropsminer
[r-faststrm]: https://github.com/conversun/fnos-apps/releases?q=faststrm
[r-dynv6]: https://github.com/conversun/fnos-apps/releases?q=dynv6
[r-deepseek-harness]: https://github.com/conversun/fnos-apps/releases?q=deepseek-harness
[r-cangzhou]: https://github.com/conversun/fnos-apps/releases?q=cangzhou
[r-fncal]: https://github.com/conversun/fnos-apps/releases?q=fncal
[r-flaresolverr]: https://github.com/conversun/fnos-apps/releases?q=flaresolverr
[r-peerbanhelper]: https://github.com/conversun/fnos-apps/releases?q=peerbanhelper
[r-fnmedia-dl]: https://github.com/conversun/fnos-apps/releases?q=fnmedia-dl
[r-fnvista]: https://github.com/conversun/fnos-apps/releases?q=fnvista
[r-gaps-2]: https://github.com/conversun/fnos-apps/releases?q=gaps-2
