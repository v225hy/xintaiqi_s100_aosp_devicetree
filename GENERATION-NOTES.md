# S100 基础设备树生成记录

此目录是 aospdtgen 1.2.1 从原厂镜像生成的基础树，尚未编译或刷机验证。用户要求本次只生成，不编译。

## 固件信息

- 输入：S100_260319_main.zip；实际 build.prop 中系统构建日期为 2026-01-19。
- 品牌：XinTaiQi；型号：XTQ_Watch / S100。
- 厂商字段：sprd；设备代号：uws6152_1h10_go；平台：ums312。
- 原厂 Android 9 / API 28；安全补丁：2020-11-05。
- arm64 主架构，arm 次架构；system-as-root；Treble。
- 在 LineageOS 源码中的预期目录：device/sprd/uws6152_1h10_go。

## 生成过程与修正

从压缩包提取 system、vendor、product、boot、recovery、dtbo、dtb 镜像。使用 debugfs 只读导出三个 ext 文件系统；原始 ZIP 未修改。

运行命令：

```sh
.venv/bin/python -m aospdtgen stock-dump -o generated-device-tree
```

生成器完成 dump_to_folder 后，在 AIK cleanup.sh --nosudo 清理临时目录时返回 1。此错误发生在文件输出之后；交付前另行检查输出文件、脚本语法、XML 及引用路径。没有为了清理错误重新运行或覆盖整个生成目录。

生成器误选 vendor/etc/fstab.enableswap 作为 recovery fstab。已保留 swap 配置，并加入原厂 fstab.uws6152_1h10_go，将 TARGET_RECOVERY_FSTAB 改为设备 fstab，补上相应 Soong 模块及产品引用。

原厂独立 dtb 镜像是 SPRD 容器，保存在 prebuilts/dtb-stock.img 供后续分析；尚未将其接入打包参数。内核及 dtbo 保留生成器的预编译配置。

## 后续适配事项

- 尚未指定目标 LineageOS 分支。模板的 health HAL、extract-utils 和构建变量须按所选分支核对。
- proprietary-files.txt 是自动分类的初始清单，未固定 blob 哈希；尚未生成独立 vendor 仓库或验证依赖完整性。
- 原厂 fstab 没有列出 system/vendor/product 挂载项；后续需结合 boot/recovery、DT 和实际分区表核对 recovery 所需条目及分区容量。
- 独立 SPRD DTB 的打包方式、内核偏移、recovery DTBO 配置仍需按原厂镜像核对。
- AVB、签名和回滚参数为生成器模板输出，尚未验证与设备启动链的兼容性；不应直接据此刷机。
- SELinux 策略、显示/触摸、音频、相机、基带及手表专用功能尚未适配或实机验证。

GitHub SSH 已使用本机现有密钥认证成功，账号 v225hy；未上传任何设备文件、固件或密钥。
