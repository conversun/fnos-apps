# Transmute

Transmute 在 NAS 上转换和压缩图片、音视频、文档、表格、字幕等文件，支持批量任务、多用户和 API。飞牛版使用官方 GHCR 镜像，支持 x86 和 ARM，默认使用 CPU 处理任务。

## 安装与首次登录

安装前请检查飞牛 Docker 数据盘的可用空间。2.5.0 的 x86 镜像压缩后约 1.5 GiB，解压镜像层还需要额外空间。测试机的 Docker 数据盘剩余 7.4 GiB 时曾在解压阶段报空间不足。即使把应用安装到其他卷，镜像仍写入 Docker 数据盘。

1. 安装并启动后，从飞牛桌面打开 Transmute，或在可信局域网访问 `http://<NAS 地址>:3313`。如更改过服务端口，请使用实际端口。
2. 在首次出现的「Create Admin Account」页面设置用户名和至少 8 个字符的密码。第一个账号会成为管理员，请及时完成设置，再向其他用户开放访问。
3. 登录后上传文件，选择目标格式或压缩选项，完成后下载结果。可以通过管理界面添加其他用户。

## 应用数据

Transmute 以飞牛分配的应用身份运行。账号、设置、任务记录、上传文件和转换结果保存在容器 `/app/data`，对应飞牛 `/var/apps/transmute/var`。批量转换时，请为上传、输出和任务临时文件预留空间。升级、迁移或卸载前，请停止应用并备份数据目录。卸载向导默认保留应用数据。

## 本地构建

```bash
./apps/transmute/update_transmute.sh --arch x86 2.5.0
./apps/transmute/update_transmute.sh --arch arm 2.5.0
```

安装包图标由 Chase Roohms 项目的官方图标缩放得来，原图和 MIT 许可随包附带。 [上游项目](https://github.com/transmute-app/transmute) · [使用入门](https://transmute.sh/docs/getting-started/) · [官方图标](https://github.com/transmute-app/transmute/blob/v2.5.0/assets/brand/beaker-red-bg.png) · [MIT 许可](https://github.com/transmute-app/transmute/blob/v2.5.0/LICENSE)
