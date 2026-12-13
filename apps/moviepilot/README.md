# MoviePilot for fnOS

每日自动同步 [MoviePilot 官方](https://github.com/jxxghp/MoviePilot) 最新版本并构建 `.fpk` 安装包。

## 下载

从 [Releases](https://github.com/conversun/fnos-apps/releases?q=moviepilot) 下载最新的 `.fpk` 文件。

## 安装

1. 根据设备架构下载对应的 `.fpk` 文件
2. fnOS 应用管理 → 手动安装 → 上传

**访问地址**: `http://<NAS-IP>:3000`

## 说明

- 电影/电视剧自动化管理工具
- 支持自动订阅、下载、整理和通知
- 需 fnOS Python 3.12 运行时支持
- 内置豆瓣、TMDB 等数据源对接
- 基于 Docker 部署，首次启动需要拉取镜像

### 目录设置

在 fnOS 应用管理中打开 MoviePilot 的应用设置，填写媒体库和下载目录的 NAS 绝对路径。下载目录应与下载工具实际使用的目录一致。若曾在 Docker 界面修改挂载路径，请在首次使用应用设置时填入原来的 NAS 路径并保存，后续升级会沿用保存的设置。两个目录都可留空，各自使用应用私有数据目录下的 `media` 或 `downloads` 子目录。

## 本地构建

```bash
cd apps/moviepilot && bash ../../scripts/build-fpk.sh . app.tgz
```

## Credits

- [MoviePilot](https://github.com/jxxghp/MoviePilot)
